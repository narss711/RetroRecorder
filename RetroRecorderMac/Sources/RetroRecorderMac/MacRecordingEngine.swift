import AVFoundation
import Foundation
import Speech

struct MacRecording: Codable, Identifiable, Hashable {
    let id: UUID
    var title: String
    var date: Date
    var duration: TimeInterval
    var language: String
    var transcript: String
    var filePath: String

    var durationText: String {
        let total = max(0, Int(duration.rounded()))
        return String(format: "%02d:%02d", total / 60, total % 60)
    }

    var dateText: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM dd · HH:mm"
        return formatter.string(from: date).uppercased()
    }
}

@MainActor
final class MacRecordingEngine: NSObject, ObservableObject {
    @Published private(set) var isRecording = false
    @Published private(set) var isPaused = false
    @Published private(set) var elapsedTime: TimeInterval = 0
    @Published private(set) var inputLevel: CGFloat = 0.18
    @Published private(set) var liveText = ""
    @Published private(set) var recordings: [MacRecording] = []
    @Published private(set) var playingRecordingID: UUID?
    @Published var errorMessage: String?

    private let recordingsKey = "RetroRecorderMac.recordings"
    private var audioEngine: AVAudioEngine?
    private var audioFile: AVAudioFile?
    private var recognitionRequest: SFSpeechAudioBufferRecognitionRequest?
    private var recognitionTask: SFSpeechRecognitionTask?
    private var speechRecognizer: SFSpeechRecognizer?
    private var timer: Timer?
    private var startedAt: Date?
    private var accumulatedTime: TimeInterval = 0
    private var selectedLanguage = "en-US"
    private var player: AVAudioPlayer?

    override init() {
        super.init()
        recordings = loadRecordings()
    }

    func start(inputName: String, noiseReduction: String, format: String) {
        guard !isRecording else { return }
        errorMessage = nil
        liveText = ""
        elapsedTime = 0
        accumulatedTime = 0

        SFSpeechRecognizer.requestAuthorization { [weak self] status in
            Task { @MainActor in
                guard let self else { return }
                guard status == .authorized else {
                    self.errorMessage = "Speech recognition permission is required for Live Text."
                    self.startAudioCapture(inputName: inputName, noiseReduction: noiseReduction, format: format, enableSpeech: false)
                    return
                }
                self.startAudioCapture(inputName: inputName, noiseReduction: noiseReduction, format: format, enableSpeech: true)
            }
        }
    }

    func togglePause() {
        guard isRecording else { return }
        if isPaused {
            do {
                try audioEngine?.start()
                startedAt = Date()
                isPaused = false
            } catch {
                errorMessage = error.localizedDescription
            }
        } else {
            if let startedAt {
                accumulatedTime += Date().timeIntervalSince(startedAt)
            }
            audioEngine?.pause()
            isPaused = true
        }
    }

    func stop() {
        guard isRecording else { return }
        if let startedAt, !isPaused {
            accumulatedTime += Date().timeIntervalSince(startedAt)
        }
        elapsedTime = accumulatedTime
        timer?.invalidate()
        timer = nil
        audioEngine?.inputNode.removeTap(onBus: 0)
        audioEngine?.stop()
        recognitionRequest?.endAudio()
        recognitionTask?.cancel()
        recognitionTask = nil
        recognitionRequest = nil
        audioEngine = nil
        audioFile = nil

        let recording = MacRecording(
            id: UUID(),
            title: "Recording \(Self.recordingTimestamp())",
            date: Date(),
            duration: elapsedTime,
            language: selectedLanguage == "zh-CN" ? "中文" : "English",
            transcript: liveText,
            filePath: currentFilePath ?? ""
        )
        recordings.insert(recording, at: 0)
        saveRecordings()
        currentFilePath = nil
        isRecording = false
        isPaused = false
        inputLevel = 0.12
    }

    func delete(_ recording: MacRecording) {
        if playingRecordingID == recording.id {
            player?.stop()
            player = nil
            playingRecordingID = nil
        }
        if !recording.filePath.isEmpty {
            try? FileManager.default.removeItem(atPath: recording.filePath)
        }
        recordings.removeAll { $0.id == recording.id }
        saveRecordings()
    }

    func togglePlayback(_ recording: MacRecording) {
        guard !recording.filePath.isEmpty else {
            errorMessage = "This recording has no local audio file."
            return
        }
        if playingRecordingID == recording.id {
            player?.pause()
            playingRecordingID = nil
            return
        }
        do {
            player?.stop()
            player = try AVAudioPlayer(contentsOf: URL(fileURLWithPath: recording.filePath))
            player?.prepareToPlay()
            player?.play()
            playingRecordingID = recording.id
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    private var currentFilePath: String?

    private func startAudioCapture(inputName: String, noiseReduction: String, format: String, enableSpeech: Bool) {
        let engine = AVAudioEngine()
        let inputNode = engine.inputNode
        let inputFormat = inputNode.inputFormat(forBus: 0)
        guard inputFormat.channelCount > 0 else {
            errorMessage = "No microphone input is available. Check the selected Mac input device."
            return
        }

        do {
            let fileURL = try recordingURL()
            let settings: [String: Any] = [
                AVFormatIDKey: kAudioFormatLinearPCM,
                AVSampleRateKey: inputFormat.sampleRate,
                AVNumberOfChannelsKey: inputFormat.channelCount,
                AVLinearPCMBitDepthKey: 24,
                AVLinearPCMIsFloatKey: true,
                AVLinearPCMIsBigEndianKey: false
            ]
            let file = try AVAudioFile(forWriting: fileURL, settings: settings)
            currentFilePath = fileURL.path
            audioFile = file
            audioEngine = engine
            selectedLanguage = Locale.current.language.languageCode?.identifier == "zh" ? "zh-CN" : "en-US"

            if enableSpeech {
                speechRecognizer = SFSpeechRecognizer(locale: Locale(identifier: selectedLanguage))
                recognitionRequest = SFSpeechAudioBufferRecognitionRequest()
                recognitionRequest?.shouldReportPartialResults = true
                if let recognizer = speechRecognizer, let request = recognitionRequest {
                    recognitionTask = recognizer.recognitionTask(with: request) { [weak self] result, error in
                        Task { @MainActor in
                            guard let self else { return }
                            if let result {
                                self.liveText = result.bestTranscription.formattedString
                            }
                            if error != nil && self.isRecording && !self.isPaused {
                                self.recognitionTask = nil
                            }
                        }
                    }
                }
            }

            inputNode.installTap(onBus: 0, bufferSize: 1024, format: inputFormat) { [weak self] buffer, _ in
                do {
                    try file.write(from: buffer)
                } catch {
                    Task { @MainActor in self?.errorMessage = error.localizedDescription }
                }
                self?.recognitionRequest?.append(buffer)
                let level = Self.normalizedLevel(buffer)
                Task { @MainActor in self?.inputLevel = level }
            }

            engine.prepare()
            try engine.start()
            isRecording = true
            isPaused = false
            startedAt = Date()
            timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
                Task { @MainActor in
                    guard let self, self.isRecording, !self.isPaused else { return }
                    let current = self.startedAt.map { Date().timeIntervalSince($0) } ?? 0
                    self.elapsedTime = self.accumulatedTime + current
                }
            }
            _ = inputName
            _ = noiseReduction
            _ = format
        } catch {
            errorMessage = error.localizedDescription
            currentFilePath = nil
        }
    }

    private func recordingURL() throws -> URL {
        let directory = try FileManager.default.url(
            for: .applicationSupportDirectory,
            in: .userDomainMask,
            appropriateFor: nil,
            create: true
        ).appendingPathComponent("RetroRecorder", isDirectory: true)
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        return directory.appendingPathComponent("Recording-\(Self.recordingTimestamp()).caf")
    }

    private func loadRecordings() -> [MacRecording] {
        guard let data = UserDefaults.standard.data(forKey: recordingsKey),
              let decoded = try? JSONDecoder().decode([MacRecording].self, from: data) else { return [] }
        return decoded
    }

    private func saveRecordings() {
        guard let data = try? JSONEncoder().encode(recordings) else { return }
        UserDefaults.standard.set(data, forKey: recordingsKey)
    }

    private static func normalizedLevel(_ buffer: AVAudioPCMBuffer) -> CGFloat {
        guard let channelData = buffer.floatChannelData?[0] else { return 0.12 }
        let count = Int(buffer.frameLength)
        guard count > 0 else { return 0.12 }
        var sum: Float = 0
        for index in 0..<count {
            sum += abs(channelData[index])
        }
        return CGFloat(min(1, max(0.08, sum / Float(count) * 4.5)))
    }

    private static func recordingTimestamp() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyyMMdd-HHmmss"
        return formatter.string(from: Date())
    }
}
