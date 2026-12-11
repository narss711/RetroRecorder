import AVFoundation
import Combine
import Foundation
import WatchConnectivity

enum WatchDisplayMode: String {
    case text
    case visual
}

@MainActor
final class WatchRecorderModel: NSObject, ObservableObject {
    @Published private(set) var isRecording = false
    @Published private(set) var isPaused = false
    @Published private(set) var elapsedTime: TimeInterval = 0
    @Published private(set) var inputLevel: CGFloat = 0.12
    @Published private(set) var liveText = ""
    @Published private(set) var syncNotice: String?
    @Published var displayMode: WatchDisplayMode = .text
    @Published var errorMessage: String?

    private var audioEngine: AVAudioEngine?
    private var audioFile: AVAudioFile?
    private var timer: Timer?
    private var recordingURL: URL?
    private var startedAt: Date?
    private var accumulatedTime: TimeInterval = 0
    private var syncNoticeTask: Task<Void, Never>?

    override init() {
        super.init()
        WatchSessionCoordinator.shared.activate()
        NotificationCenter.default.addObserver(forName: .watchLiveTextDidUpdate, object: nil, queue: .main) { [weak self] notification in
            guard let text = notification.object as? String else { return }
            Task { @MainActor in self?.liveText = text }
        }
    }

    func start() {
        guard !isRecording else { return }
        errorMessage = nil
        liveText = ""
        syncNoticeTask?.cancel()
        syncNotice = nil
        elapsedTime = 0
        accumulatedTime = 0
        requestPermissionsAndStart()
    }

    func togglePause() {
        guard isRecording else { return }
        if isPaused {
            do {
                try audioEngine?.start()
                startedAt = Date()
                isPaused = false
                WatchSessionCoordinator.shared.sendState("resumed")
            } catch {
                errorMessage = error.localizedDescription
            }
        } else {
            if let startedAt {
                accumulatedTime += Date().timeIntervalSince(startedAt)
            }
            audioEngine?.pause()
            isPaused = true
            WatchSessionCoordinator.shared.sendState("paused")
        }
    }

    func stop() {
        guard isRecording else { return }
        let recordedAt = startedAt ?? Date()
        if let startedAt, !isPaused {
            accumulatedTime += Date().timeIntervalSince(startedAt)
        }
        elapsedTime = accumulatedTime
        timer?.invalidate()
        timer = nil
        audioEngine?.inputNode.removeTap(onBus: 0)
        audioEngine?.stop()
        let recordedSampleRate = audioFile?.fileFormat.sampleRate
        let recordedChannelCount = audioFile?.fileFormat.channelCount
        audioEngine = nil
        audioFile = nil
        isRecording = false
        isPaused = false
        inputLevel = 0.12
        showSyncNotice()
        WatchSessionCoordinator.shared.flushAudioChunks()
        WatchSessionCoordinator.shared.sendState("stopped")

        if let recordingURL {
            WatchSessionCoordinator.shared.transferRecording(
                recordingURL,
                duration: elapsedTime,
                transcript: liveText,
                sampleRate: recordedSampleRate,
                channelCount: recordedChannelCount,
                recordedAt: recordedAt
            )
        }
        recordingURL = nil
    }

    private func showSyncNotice() {
        syncNoticeTask?.cancel()
        syncNotice = "The recording is being synced to your phone"
        syncNoticeTask = Task { [weak self] in
            try? await Task.sleep(nanoseconds: 500_000_000)
            guard !Task.isCancelled else { return }
            self?.syncNotice = nil
        }
    }

    private func requestPermissionsAndStart() {
        AVAudioApplication.requestRecordPermission { [weak self] granted in
            Task { @MainActor in
                guard let self else { return }
                guard granted else {
                    self.errorMessage = "Microphone permission is required."
                    return
                }
                self.startCapture()
            }
        }
    }

    private func startCapture() {
        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.record, mode: .measurement)
            try session.setActive(true)

            let engine = AVAudioEngine()
            let inputNode = engine.inputNode
            // On watchOS the node input format can briefly report zero channels
            // even after activation, so prefer it when available and fall back
            // to the node's active output format.
            let nodeInputFormat = inputNode.inputFormat(forBus: 0)
            let inputFormat = nodeInputFormat.channelCount > 0
                ? nodeInputFormat
                : inputNode.outputFormat(forBus: 0)
            guard inputFormat.channelCount > 0 else {
                errorMessage = "No Watch microphone input is available."
                return
            }

            let directory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            let url = directory.appendingPathComponent("Watch-Recording-\(Self.timestamp()).caf")
            let file = try AVAudioFile(forWriting: url, settings: [
                AVFormatIDKey: kAudioFormatLinearPCM,
                AVSampleRateKey: inputFormat.sampleRate,
                AVNumberOfChannelsKey: inputFormat.channelCount,
                AVLinearPCMBitDepthKey: 16,
                AVLinearPCMIsFloatKey: true,
                AVLinearPCMIsBigEndianKey: false
            ])

            recordingURL = url
            audioFile = file
            audioEngine = engine

            inputNode.installTap(onBus: 0, bufferSize: 512, format: inputFormat) { [weak self] buffer, _ in
                do { try file.write(from: buffer) }
                catch { Task { @MainActor in self?.errorMessage = error.localizedDescription } }
                let level = Self.level(for: buffer)
                WatchSessionCoordinator.shared.sendAudioChunk(buffer)
                Task { @MainActor in self?.inputLevel = level }
            }

            engine.prepare()
            try engine.start()
            isRecording = true
            startedAt = Date()
            WatchSessionCoordinator.shared.sendState("started")
            timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
                Task { @MainActor in
                    guard let self, self.isRecording, !self.isPaused else { return }
                    self.elapsedTime = self.accumulatedTime + (self.startedAt.map { Date().timeIntervalSince($0) } ?? 0)
                }
            }
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private static func level(for buffer: AVAudioPCMBuffer) -> CGFloat {
        let count = Int(buffer.frameLength)
        guard count > 0 else { return 0.12 }
        var sumSquares: Float = 0
        var peak: Float = 0

        if let data = buffer.floatChannelData?[0] {
            for index in 0..<count {
                let sample = abs(data[index])
                sumSquares += sample * sample
                peak = max(peak, sample)
            }
        } else if let data = buffer.int16ChannelData?[0] {
            for index in 0..<count {
                let sample = abs(Float(data[index])) / Float(Int16.max)
                sumSquares += sample * sample
                peak = max(peak, sample)
            }
        } else {
            return 0.12
        }

        let rms = sqrt(sumSquares / Float(count))
        return CGFloat(min(1, max(0.08, max(rms * 8, peak * 2.2))))
    }

    private static func timestamp() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyyMMdd-HHmmss"
        return formatter.string(from: Date())
    }
}

final class WatchSessionCoordinator: NSObject, WCSessionDelegate {
    static let shared = WatchSessionCoordinator()

    private let audioQueue = DispatchQueue(label: "com.lutan.RetroRecorder.watch-audio")
    private var pendingAudioData = Data()
    private var pendingSampleRate = 44_100.0
    private var pendingChannelCount = 1
    private var lastAudioDispatch = Date.distantPast
    private var pendingTransfers: [(url: URL, metadata: [String: Any])] = []

    func activate() {
        guard WCSession.isSupported() else { return }
        WCSession.default.delegate = self
        WCSession.default.activate()
        audioQueue.async { [weak self] in
            guard let self, WCSession.default.activationState == .activated else { return }
            self.flushPendingTransfersLocked(using: WCSession.default)
        }
    }

    func sendState(_ state: String) {
        guard WCSession.default.isReachable else { return }
        WCSession.default.sendMessage(["type": "watchRecording", "state": state], replyHandler: nil)
    }

    func sendAudioChunk(_ buffer: AVAudioPCMBuffer) {
        guard WCSession.default.isReachable,
              let channelData = buffer.floatChannelData,
              buffer.frameLength > 0 else { return }

        let frameCount = Int(buffer.frameLength)
        let data = Data(bytes: channelData[0], count: frameCount * MemoryLayout<Float>.size)
        audioQueue.async { [weak self] in
            guard let self else { return }
            self.pendingAudioData.append(data)
            self.pendingSampleRate = buffer.format.sampleRate
            self.pendingChannelCount = 1

            let now = Date()
            guard now.timeIntervalSince(self.lastAudioDispatch) >= 0.18,
                  self.pendingAudioData.isEmpty == false else { return }

            self.lastAudioDispatch = now
            self.dispatchPendingAudioLocked()
        }
    }

    func flushAudioChunks() {
        audioQueue.sync { [weak self] in
            self?.dispatchPendingAudioLocked()
        }
    }

    private func dispatchPendingAudioLocked() {
        guard pendingAudioData.isEmpty == false,
              WCSession.default.isReachable else {
            pendingAudioData.removeAll(keepingCapacity: true)
            return
        }

        let data = pendingAudioData
        pendingAudioData.removeAll(keepingCapacity: true)
        WCSession.default.sendMessage([
            "type": "watchAudioChunk",
            "sampleRate": pendingSampleRate,
            "channels": pendingChannelCount,
            "pcm": data
        ], replyHandler: nil)
    }

    func transferRecording(
        _ url: URL,
        duration: TimeInterval,
        transcript: String,
        sampleRate: Double?,
        channelCount: AVAudioChannelCount?,
        recordedAt: Date
    ) {
        var metadata: [String: Any] = [
            "duration": duration,
            "transcript": transcript,
            "source": "apple-watch",
            "recordedAt": recordedAt
        ]
        if let sampleRate { metadata["sampleRate"] = sampleRate }
        if let channelCount { metadata["channels"] = Int(channelCount) }

        audioQueue.async { [weak self] in
            guard let self else { return }
            if WCSession.default.activationState == .activated {
                WCSession.default.transferFile(url, metadata: metadata)
            } else {
                self.pendingTransfers.append((url, metadata))
                WCSession.default.activate()
            }
        }
    }

    func session(_ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState, error: Error?) {
        guard activationState == .activated else { return }
        audioQueue.async { [weak self] in
            guard let self else { return }
            self.flushPendingTransfersLocked(using: session)
        }
    }

    private func flushPendingTransfersLocked(using session: WCSession) {
        let transfers = pendingTransfers
        pendingTransfers.removeAll()
        for transfer in transfers where FileManager.default.fileExists(atPath: transfer.url.path) {
            session.transferFile(transfer.url, metadata: transfer.metadata)
        }
    }

    func session(_ session: WCSession, didReceiveMessage message: [String: Any]) {
        if let text = message["liveText"] as? String {
            DispatchQueue.main.async {
                NotificationCenter.default.post(name: .watchLiveTextDidUpdate, object: text)
            }
        }
    }
}

extension Notification.Name {
    static let watchLiveTextDidUpdate = Notification.Name("RetroRecorderWatch.liveTextDidUpdate")
}
