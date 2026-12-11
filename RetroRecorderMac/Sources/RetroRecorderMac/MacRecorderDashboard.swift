import SwiftUI

private enum MacSection: String, CaseIterable, Identifiable {
    case record = "RECORD"
    case history = "HISTORY"
    case settings = "SETTINGS"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .record: return "record.circle"
        case .history: return "clock.arrow.circlepath"
        case .settings: return "slider.horizontal.3"
        }
    }
}

struct MacRecorderDashboard: View {
    @State private var selectedSection: MacSection = .record
    @State private var selectedInput = "MacBook Microphone"
    @State private var selectedNoise = "RNNoise"
    @State private var selectedFormat = "WAV · 48 kHz · 24-bit"
    @State private var showSettings = false
    @StateObject private var engine = MacRecordingEngine()

    var body: some View {
        HStack(spacing: 0) {
            sidebar
            Rectangle().fill(MacPalette.line).frame(width: 1)
            mainContent
        }
        .background(MacPalette.canvas)
        .preferredColorScheme(.dark)
        .onReceive(NotificationCenter.default.publisher(for: .startNewMacRecording)) { _ in
            selectedSection = .record
            startRecording()
        }
        .alert("Retro Recorder", isPresented: Binding(get: { engine.errorMessage != nil }, set: { if !$0 { engine.errorMessage = nil } })) {
            Button("OK") { engine.errorMessage = nil }
        } message: {
            Text(engine.errorMessage ?? "")
        }
    }

    private var sidebar: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 10) {
                PixelMicMark()
                    .frame(width: 34, height: 34)
                VStack(alignment: .leading, spacing: 2) {
                    Text("RETRO")
                        .font(.system(size: 13, weight: .black, design: .monospaced))
                    Text("RECORDER")
                        .font(.system(size: 13, weight: .black, design: .monospaced))
                        .foregroundStyle(MacPalette.accent)
                }
            }
            .padding(.bottom, 34)

            Text("WORKSPACE")
                .font(.system(size: 10, weight: .bold, design: .monospaced))
                .foregroundStyle(MacPalette.muted)
                .tracking(1.6)
                .padding(.bottom, 12)

            ForEach(MacSection.allCases) { section in
                Button {
                    selectedSection = section
                } label: {
                    HStack(spacing: 12) {
                        Image(systemName: section.icon)
                            .frame(width: 18)
                        Text(section.rawValue)
                            .font(.system(size: 12, weight: .bold, design: .monospaced))
                        Spacer()
                        if section == .history {
                            Text(String(format: "%02d", engine.recordings.count))
                                .font(.system(size: 10, weight: .bold, design: .monospaced))
                                .foregroundStyle(MacPalette.muted)
                        }
                    }
                    .foregroundStyle(selectedSection == section ? MacPalette.ink : MacPalette.text)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 11)
                    .background(selectedSection == section ? MacPalette.accent : .clear)
                }
                .buttonStyle(.plain)
            }

            Spacer()

            VStack(alignment: .leading, spacing: 8) {
                Text("SYSTEM STATUS")
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                    .foregroundStyle(MacPalette.muted)
                    .tracking(1.4)
                HStack(spacing: 8) {
                    Circle().fill(engine.isRecording ? MacPalette.record : MacPalette.accent).frame(width: 7, height: 7)
                    Text(engine.isRecording ? (engine.isPaused ? "PAUSED" : "RECORDING") : "READY TO RECORD")
                        .font(.system(size: 10, weight: .bold, design: .monospaced))
                        .foregroundStyle(MacPalette.text)
                }
                Text("PRIVATE CLOUD SYNC ON")
                    .font(.system(size: 9, weight: .medium, design: .monospaced))
                    .foregroundStyle(MacPalette.muted)
            }
            .padding(14)
            .overlay(Rectangle().stroke(MacPalette.line, lineWidth: 1))
        }
        .padding(24)
        .frame(width: 220)
        .background(MacPalette.panel)
    }

    private var mainContent: some View {
        VStack(spacing: 0) {
            topBar
            if selectedSection == .record {
                recordView
            } else if selectedSection == .history {
                historyView
            } else {
                settingsView
            }
        }
    }

    private var topBar: some View {
        HStack {
            VStack(alignment: .leading, spacing: 5) {
                Text(selectedSection.rawValue)
                    .font(.system(size: 24, weight: .black, design: .monospaced))
                    .foregroundStyle(MacPalette.text)
                Text("DESKTOP AUDIO WORKSPACE / 01")
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                    .foregroundStyle(MacPalette.muted)
                    .tracking(1.1)
            }
            Spacer()
            HStack(spacing: 18) {
                Label("MAC AUDIO", systemImage: "waveform")
                Button {
                    showSettings.toggle()
                    selectedSection = .settings
                } label: {
                    Image(systemName: "gearshape")
                        .font(.system(size: 15, weight: .bold))
                }
                .buttonStyle(.plain)
                .foregroundStyle(MacPalette.text)
            }
            .font(.system(size: 10, weight: .bold, design: .monospaced))
            .foregroundStyle(MacPalette.accent)
        }
        .padding(.horizontal, 30)
        .padding(.vertical, 22)
        .background(MacPalette.canvas)
    }

    private var recordView: some View {
        HStack(spacing: 20) {
            VStack(spacing: 18) {
                controlStrip
                waveformPanel
                recordControls
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            transcriptPanel
                .frame(width: 300)
        }
        .padding(.horizontal, 30)
        .padding(.bottom, 30)
    }

    private var controlStrip: some View {
        HStack(spacing: 12) {
            MacPicker(label: "INPUT", value: $selectedInput, options: ["MacBook Microphone", "USB Microphone", "AirPods Microphone"])
            MacPicker(label: "NR", value: $selectedNoise, options: ["RNNoise", "DeepFilterNet V3", "OFF"])
            MacPicker(label: "FORMAT", value: $selectedFormat, options: ["WAV · 48 kHz · 24-bit", "CAF · 44.1 kHz · 16-bit", "M4A · 48 kHz · AAC"])
        }
    }

    private var waveformPanel: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack {
                Text(engine.isRecording ? (engine.isPaused ? "INPUT MONITOR / PAUSED" : "INPUT MONITOR / LIVE") : "INPUT MONITOR / STANDBY")
                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                    .foregroundStyle(engine.isRecording ? MacPalette.accent : MacPalette.muted)
                Spacer()
                Text(Self.timeText(engine.elapsedTime))
                    .font(.system(size: 20, weight: .black, design: .monospaced))
                    .foregroundStyle(MacPalette.text)
            }
            MacWaveform(isActive: engine.isRecording, level: engine.inputLevel)
                .frame(maxWidth: .infinity, minHeight: 250)
            HStack {
                Text("L")
                Spacer()
                Text("STEREO INPUT")
                Spacer()
                Text("R")
            }
            .font(.system(size: 10, weight: .bold, design: .monospaced))
            .foregroundStyle(MacPalette.muted)
        }
        .padding(20)
        .background(MacPalette.panel)
        .overlay(Rectangle().stroke(MacPalette.line, lineWidth: 1))
    }

    private var recordControls: some View {
        HStack(spacing: 16) {
            Button {
                if engine.isRecording {
                    engine.stop()
                } else {
                    startRecording()
                }
            } label: {
                HStack(spacing: 12) {
                    Circle()
                        .fill(engine.isRecording ? MacPalette.text : MacPalette.record)
                        .frame(width: 15, height: 15)
                    Text(engine.isRecording ? "STOP RECORDING" : "START RECORDING")
                }
                .font(.system(size: 13, weight: .black, design: .monospaced))
                .foregroundStyle(engine.isRecording ? MacPalette.ink : .white)
                .padding(.horizontal, 24)
                .padding(.vertical, 16)
                .frame(maxWidth: .infinity)
                .background(engine.isRecording ? MacPalette.accent : MacPalette.record)
            }
            .buttonStyle(.plain)

            Button(engine.isPaused ? "RESUME" : "PAUSE") { engine.togglePause() }
                .disabled(!engine.isRecording)
                .font(.system(size: 11, weight: .bold, design: .monospaced))
                .foregroundStyle(MacPalette.text)
                .padding(.horizontal, 20)
                .padding(.vertical, 16)
                .overlay(Rectangle().stroke(MacPalette.line, lineWidth: 1))
                .buttonStyle(.plain)
        }
    }

    private var transcriptPanel: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Text("LIVE TEXT")
                    .font(.system(size: 12, weight: .black, design: .monospaced))
                Spacer()
                Text("EN-US")
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                    .foregroundStyle(MacPalette.accent)
            }
            .padding(16)
            .background(MacPalette.panelRaised)

            ScrollView {
                Text(engine.liveText.isEmpty ? "Live Text will appear here while you record." : engine.liveText)
                    .font(.system(size: 14, weight: .medium, design: .monospaced))
                    .foregroundStyle(MacPalette.text)
                    .lineSpacing(8)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(16)
            }

            Divider().overlay(MacPalette.line)
            HStack {
                Text("\(engine.liveText.split { $0.isWhitespace }.count) WORDS")
                Spacer()
                Text("TAGS  0")
            }
            .font(.system(size: 10, weight: .bold, design: .monospaced))
            .foregroundStyle(MacPalette.muted)
            .padding(16)
        }
        .background(MacPalette.panel)
        .overlay(Rectangle().stroke(MacPalette.line, lineWidth: 1))
    }

    private var historyView: some View {
        ScrollView {
            LazyVStack(spacing: 1) {
                if engine.recordings.isEmpty {
                    Text("NO RECORDINGS YET")
                        .font(.system(size: 12, weight: .bold, design: .monospaced))
                        .foregroundStyle(MacPalette.muted)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(24)
                }
                ForEach(engine.recordings) { recording in
                    HStack(spacing: 18) {
                        Button { engine.togglePlayback(recording) } label: {
                            Image(systemName: engine.playingRecordingID == recording.id ? "pause.fill" : "play.fill")
                                .frame(width: 38, height: 38)
                                .background(MacPalette.accent)
                                .foregroundStyle(MacPalette.ink)
                        }
                        .buttonStyle(.plain)
                        VStack(alignment: .leading, spacing: 7) {
                            Text(recording.title)
                                .font(.system(size: 15, weight: .black, design: .monospaced))
                                .foregroundStyle(MacPalette.text)
                            Text("\(recording.durationText)  ·  \(recording.dateText)  ·  \(recording.language)")
                                .font(.system(size: 10, weight: .bold, design: .monospaced))
                                .foregroundStyle(MacPalette.muted)
                        }
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundStyle(MacPalette.muted)
                    }
                    .padding(18)
                    .background(MacPalette.panel)
                    .contextMenu {
                        Button("Delete Recording", role: .destructive) { engine.delete(recording) }
                    }
                }
            }
        }
        .padding(.horizontal, 30)
        .padding(.bottom, 30)
    }

    private var settingsView: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text("DESKTOP PREFERENCES")
                    .font(.system(size: 18, weight: .black, design: .monospaced))
                settingRow("Appearance", detail: "Terminal Olive")
                settingRow("Default input", detail: selectedInput)
                settingRow("Speech model", detail: "Whisper · Local")
                settingRow("Cloud sync", detail: "Private Database")
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(24)
        }
        .padding(.horizontal, 30)
        .padding(.bottom, 30)
    }

    private func settingRow(_ title: String, detail: String) -> some View {
        HStack {
            Text(title.uppercased())
                .font(.system(size: 11, weight: .bold, design: .monospaced))
                .foregroundStyle(MacPalette.muted)
            Spacer()
            Text(detail)
                .font(.system(size: 12, weight: .bold, design: .monospaced))
                .foregroundStyle(MacPalette.text)
        }
        .padding(18)
        .background(MacPalette.panel)
        .overlay(Rectangle().stroke(MacPalette.line, lineWidth: 1))
    }

    private func startRecording() {
        selectedSection = .record
        engine.start(inputName: selectedInput, noiseReduction: selectedNoise, format: selectedFormat)
    }

    private static func timeText(_ time: TimeInterval) -> String {
        let total = max(0, Int(time * 100))
        return String(format: "%02d:%02d.%02d", total / 6000, (total / 100) % 60, total % 100)
    }
}

private struct MacPicker: View {
    let label: String
    @Binding var value: String
    let options: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 7) {
            Text(label)
                .font(.system(size: 9, weight: .black, design: .monospaced))
                .foregroundStyle(MacPalette.muted)
            Picker(label, selection: $value) {
                ForEach(options, id: \.self, content: Text.init)
            }
            .pickerStyle(.menu)
            .labelsHidden()
            .tint(MacPalette.text)
        }
        .padding(.horizontal, 13)
        .padding(.vertical, 10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(MacPalette.panel)
        .overlay(Rectangle().stroke(MacPalette.line, lineWidth: 1))
    }
}

private struct MacWaveform: View {
    let isActive: Bool
    let level: CGFloat

    var body: some View {
        GeometryReader { proxy in
            Canvas { context, size in
                let count = max(1, Int(size.width / 9))
                for index in 0..<count {
                    let phase = Double(index) * 0.43
                    let strength = isActive ? (0.10 + level * (0.45 + abs(sin(phase + 0.8)) * 0.55)) : (0.12 + abs(sin(phase)) * 0.25)
                    let height = size.height * 0.72 * strength
                    let x = CGFloat(index) * size.width / CGFloat(count)
                    let rect = CGRect(x: x, y: (size.height - height) / 2, width: 3, height: height)
                    context.fill(Path(rect), with: .color(index.isMultiple(of: 7) ? MacPalette.accent : MacPalette.wave))
                }
                var center = Path()
                center.move(to: CGPoint(x: 0, y: size.height / 2))
                center.addLine(to: CGPoint(x: size.width, y: size.height / 2))
                context.stroke(center, with: .color(MacPalette.line), lineWidth: 1)
            }
        }
    }
}

private struct PixelMicMark: View {
    var body: some View {
        ZStack {
            Rectangle().fill(MacPalette.accent)
            Image(systemName: "mic.fill")
                .font(.system(size: 17, weight: .black))
                .foregroundStyle(MacPalette.ink)
        }
    }
}

private enum MacPalette {
    static let canvas = Color(red: 0.055, green: 0.07, blue: 0.055)
    static let panel = Color(red: 0.09, green: 0.115, blue: 0.09)
    static let panelRaised = Color(red: 0.12, green: 0.15, blue: 0.115)
    static let line = Color(red: 0.22, green: 0.27, blue: 0.20)
    static let text = Color(red: 0.87, green: 0.88, blue: 0.75)
    static let muted = Color(red: 0.52, green: 0.57, blue: 0.48)
    static let accent = Color(red: 0.70, green: 0.80, blue: 0.28)
    static let wave = Color(red: 0.56, green: 0.68, blue: 0.31)
    static let record = Color(red: 0.87, green: 0.20, blue: 0.16)
    static let ink = Color(red: 0.08, green: 0.09, blue: 0.06)
}
