import AVFoundation
import Foundation
import WatchConnectivity

final class WatchSessionReceiver: NSObject, WCSessionDelegate {
    static let shared = WatchSessionReceiver()

    private let watchLiveSpeechRecognizer = LiveSpeechRecognizer()
    private var watchRecognitionTask: Task<Void, Never>?
    private var watchRecognitionIsActive = false
    private var watchRecordingIsPaused = false
    private var pendingWatchAudioChunks: [(sampleRate: Double, channels: Int, pcm: Data)] = []

    func activate() {
        guard WCSession.isSupported() else { return }
        WCSession.default.delegate = self
        WCSession.default.activate()
    }

    /// Sends the current iPhone-side live transcription to the paired Watch.
    /// The Watch keeps its text view passive because watchOS does not expose
    /// the iOS Speech framework in this target.
    func sendLiveText(_ text: String) {
        guard WCSession.default.isReachable else { return }
        WCSession.default.sendMessage(
            ["liveText": text],
            replyHandler: nil,
            errorHandler: nil
        )
    }

    func session(_ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState, error: Error?) { }

    func sessionDidBecomeInactive(_ session: WCSession) { }

    func sessionDidDeactivate(_ session: WCSession) {
        session.activate()
    }

    func session(_ session: WCSession, didReceiveMessage message: [String: Any]) {
        if let type = message["type"] as? String, type == "watchAudioChunk" {
            receiveWatchAudioChunk(message)
            return
        }

        if let type = message["type"] as? String, type == "watchRecording",
           let state = message["state"] as? String {
            handleWatchRecordingState(state)
        }
        NotificationCenter.default.post(name: .watchRecordingStateDidChange, object: message)
    }

    func session(_ session: WCSession, didReceive file: WCSessionFile) {
        let extensionName = file.fileURL.pathExtension.isEmpty ? "caf" : file.fileURL.pathExtension
        let temporaryURL = FileManager.default.temporaryDirectory
            .appendingPathComponent("watch-transfer-\(UUID().uuidString)")
            .appendingPathExtension(extensionName)

        do {
            // WCSession owns the incoming URL and can remove it after this
            // delegate callback returns, so copy it before hopping to the
            // main actor for location lookup and metadata work.
            try FileManager.default.copyItem(at: file.fileURL, to: temporaryURL)
            let metadata = file.metadata ?? [:]
            Task { @MainActor [weak self] in
                await self?.importWatchRecording(
                    fileURL: temporaryURL,
                    metadata: metadata
                )
            }
        } catch {
            NotificationCenter.default.post(name: .watchRecordingTransferFailed, object: error)
        }
    }

    @MainActor
    private func importWatchRecording(fileURL: URL, metadata: [String: Any]) async {
        defer { try? FileManager.default.removeItem(at: fileURL) }

        do {
            let recordedAt = metadata["recordedAt"] as? Date ?? Date()
            let locationSnapshot = await RecordingLocationProvider.shared.locationSnapshotForRecording()
            let baseTitle = RecordingStore.defaultRecordingTitle(
                locationName: locationSnapshot?.address,
                date: recordedAt
            )
            let title = "Watch-\(baseTitle)"
            let destination = try RecordingStore.makeRecordingURL(
                filename: title,
                fileExtension: fileURL.pathExtension.isEmpty ? "caf" : fileURL.pathExtension
            )
            try FileManager.default.copyItem(at: fileURL, to: destination)

            let sampleRate = (metadata["sampleRate"] as? NSNumber)?.doubleValue
                ?? (metadata["sampleRate"] as? Double)
            let channelCount = (metadata["channels"] as? NSNumber)?.intValue
                ?? (metadata["channels"] as? Int)
            let recordingMetadata = RecordingMetadata(
                languageIdentifier: nil,
                recordedAt: metadata["recordedAt"] as? Date ?? Date(),
                location: locationSnapshot,
                fileFormat: destination.pathExtension.uppercased(),
                sampleRate: sampleRate,
                channelCount: channelCount,
                inputName: "Apple Watch Microphone",
                inputPortType: "watch",
                encoding: "Linear PCM"
            )
            try RecordingStore.saveRecordingMetadata(recordingMetadata, for: destination)

            if let transcript = metadata["transcript"] as? String,
               transcript.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false {
                try RecordingStore.writeTranscript(transcript, for: destination)
            }

            NotificationCenter.default.post(
                name: .watchRecordingFileReceived,
                object: destination,
                userInfo: metadata
            )
        } catch {
            NotificationCenter.default.post(name: .watchRecordingTransferFailed, object: error)
        }
    }

    private func handleWatchRecordingState(_ state: String) {
        switch state {
        case "started":
            watchRecordingIsPaused = false
            startWatchLiveTranscription()
        case "paused":
            watchRecordingIsPaused = true
        case "resumed":
            watchRecordingIsPaused = false
        case "stopped":
            watchRecordingIsPaused = true
            watchRecognitionTask?.cancel()
            watchRecognitionTask = nil
            watchLiveSpeechRecognizer.stop()
            watchRecognitionIsActive = false
            pendingWatchAudioChunks.removeAll()
        default:
            break
        }
    }

    private func startWatchLiveTranscription() {
        watchRecognitionTask?.cancel()
        watchRecognitionTask = Task { [weak self] in
            guard let self else { return }

            do {
                let options = SpeechLanguageOption.supportedOptions()
                let localeIdentifier = SpeechLanguageOption.systemDefaultIdentifier(in: options)
                try await self.watchLiveSpeechRecognizer.start(
                    localeIdentifier: localeIdentifier,
                    onResult: { [weak self] transcript in
                        guard let self else { return }
                        self.sendLiveText(transcript)
                        NotificationCenter.default.post(
                            name: .watchLiveTextDidUpdate,
                            object: transcript
                        )
                    },
                    onError: { _ in }
                )

                self.watchRecognitionIsActive = true
                let pendingChunks = self.pendingWatchAudioChunks
                self.pendingWatchAudioChunks.removeAll()
                for chunk in pendingChunks {
                    self.appendWatchAudioChunk(
                        sampleRate: chunk.sampleRate,
                        channels: chunk.channels,
                        pcm: chunk.pcm
                    )
                }
            } catch {
                self.watchRecognitionIsActive = false
            }
        }
    }

    private func receiveWatchAudioChunk(_ message: [String: Any]) {
        guard let pcm = message["pcm"] as? Data else { return }
        let sampleRate = message["sampleRate"] as? Double ?? 44_100
        let channels = message["channels"] as? Int ?? 1

        guard watchRecordingIsPaused == false else { return }
        guard watchRecognitionIsActive else {
            if pendingWatchAudioChunks.count < 20 {
                pendingWatchAudioChunks.append((sampleRate, channels, pcm))
            }
            return
        }

        appendWatchAudioChunk(sampleRate: sampleRate, channels: channels, pcm: pcm)
    }

    private func appendWatchAudioChunk(sampleRate: Double, channels: Int, pcm: Data) {
        guard channels > 0 else { return }
        let sampleCount = pcm.count / MemoryLayout<Float>.size
        guard sampleCount > 0,
              let format = AVAudioFormat(
                standardFormatWithSampleRate: sampleRate,
                channels: AVAudioChannelCount(channels)
              ),
              let buffer = AVAudioPCMBuffer(
                pcmFormat: format,
                frameCapacity: AVAudioFrameCount(sampleCount)
              ),
              let channelData = buffer.floatChannelData?[0] else { return }

        buffer.frameLength = AVAudioFrameCount(sampleCount)
        pcm.withUnsafeBytes { rawBuffer in
            guard let baseAddress = rawBuffer.baseAddress else { return }
            channelData.update(
                from: baseAddress.assumingMemoryBound(to: Float.self),
                count: sampleCount
            )
        }
        watchLiveSpeechRecognizer.append(buffer)
    }
}

extension Notification.Name {
    static let watchRecordingStateDidChange = Notification.Name("RetroRecorder.watchRecordingStateDidChange")
    static let watchRecordingFileReceived = Notification.Name("RetroRecorder.watchRecordingFileReceived")
    static let watchRecordingTransferFailed = Notification.Name("RetroRecorder.watchRecordingTransferFailed")
    static let watchLiveTextDidUpdate = Notification.Name("RetroRecorder.watchLiveTextDidUpdate")
}
