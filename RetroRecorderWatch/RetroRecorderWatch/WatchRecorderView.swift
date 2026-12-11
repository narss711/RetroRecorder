import SwiftUI

struct WatchRecorderView: View {
    @ObservedObject var recorder: WatchRecorderModel

    var body: some View {
        GeometryReader { proxy in
            VStack(spacing: 0) {
                header
                if recorder.isRecording {
                    recordingView
                } else {
                    standbyView(size: proxy.size)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(.horizontal, 12)
        }
        .background(Color.black)
        .alert("Retro Recorder", isPresented: Binding(
            get: { recorder.errorMessage != nil },
            set: { if !$0 { recorder.errorMessage = nil } }
        )) {
            Button("OK") { recorder.errorMessage = nil }
        } message: {
            Text(recorder.errorMessage ?? "")
        }
    }

    private var header: some View {
        Group {
            if recorder.isRecording {
                HStack(spacing: 6) {
                    Button { recorder.togglePause() } label: {
                        HStack(spacing: 4) {
                            Image(systemName: recorder.isPaused ? "play.fill" : "pause.fill")
                                .font(.system(size: 13, weight: .black))
                            Text(recorder.isPaused ? "PLAY" : "PAUSE")
                        }
                        .font(.system(size: 10, weight: .black, design: .monospaced))
                        .foregroundStyle(WatchPalette.cream)
                        .frame(width: 63, height: 29)
                        .background(WatchPalette.accent.opacity(0.12))
                        .overlay(
                            RoundedRectangle(cornerRadius: 7)
                                .stroke(WatchPalette.accent, lineWidth: 1.5)
                        )
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(recorder.isPaused ? "Resume recording" : "Pause recording")

                    Button { recorder.stop() } label: {
                        HStack(spacing: 4) {
                            Rectangle()
                                .fill(WatchPalette.record)
                                .frame(width: 12, height: 12)
                            Text("STOP")
                        }
                        .font(.system(size: 10, weight: .black, design: .monospaced))
                        .foregroundStyle(WatchPalette.record)
                        .frame(width: 57, height: 29)
                        .background(WatchPalette.record.opacity(0.12))
                        .overlay(
                            RoundedRectangle(cornerRadius: 7)
                                .stroke(WatchPalette.record, lineWidth: 1.5)
                        )
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel("Stop recording")

                    Spacer(minLength: 0)
                }
                .padding(.top, 3)
                .frame(height: 43)
            } else {
                Color.clear.frame(height: 5)
            }
        }
    }

    private func standbyView(size: CGSize) -> some View {
        VStack(spacing: 0) {
            if let syncNotice = recorder.syncNotice {
                Text(syncNotice)
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                    .foregroundStyle(WatchPalette.cream)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .minimumScaleFactor(0.72)
                    .frame(maxWidth: .infinity)
                    .fixedSize(horizontal: false, vertical: true)
                    .transition(.opacity)
            }

            Spacer(minLength: 0)
            Button { recorder.start() } label: {
                PixelRecordButton()
                    .frame(width: min(94, size.width * 0.48), height: min(94, size.width * 0.48))
            }
            .buttonStyle(.plain)

            Text(Self.timeText(recorder.elapsedTime))
                .font(.system(size: 22, weight: .black, design: .monospaced))
                .foregroundStyle(WatchPalette.cream)
                .padding(.top, 4)

            Spacer(minLength: 0)

            VStack(spacing: 1) {
                HStack(spacing: 5) {
                    Image(systemName: "mic.fill")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundStyle(WatchPalette.accent)
                    Text("Watch Mic")
                        .font(.system(size: 9, weight: .black, design: .monospaced))
                        .foregroundStyle(WatchPalette.accent)
                }
            }
            .padding(.bottom, 2)
            .animation(.easeInOut(duration: 0.12), value: recorder.syncNotice)
        }
        .offset(y: -7)
    }

    private var recordingView: some View {
        VStack(spacing: 0) {
            HStack(spacing: 8) {
                Circle()
                    .fill(WatchPalette.record)
                    .frame(width: 10, height: 10)
                Text(recorder.isPaused ? "PAUSED" : "RECORDING")
                    .font(.system(size: 13, weight: .black, design: .monospaced))
                    .foregroundStyle(WatchPalette.record)
                Spacer(minLength: 0)
            }
            .frame(height: 24)

            Text(Self.timeText(recorder.elapsedTime))
                .font(.system(size: 29, weight: .black, design: .monospaced))
                .foregroundStyle(WatchPalette.cream)
                .padding(.top, 1)

            modePicker.padding(.top, 7)

            if recorder.displayMode == .text {
                liveTextBox
            } else {
                GeometryReader { proxy in
                    let visualHeight = min(max(proxy.size.height * 0.68, 56), 94)

                    WatchVisualizer(level: recorder.inputLevel)
                        .frame(width: proxy.size.width, height: visualHeight)
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }

            Spacer(minLength: 0)
        }
    }

    private var liveTextBox: some View {
        Text(recorder.liveText.isEmpty ? "listening" : recorder.liveText)
            .font(.system(size: 10, weight: .bold, design: .monospaced))
            .foregroundStyle(WatchPalette.accent)
            .lineLimit(1)
            .truncationMode(.tail)
            .frame(maxWidth: .infinity, alignment: .leading)
            .frame(height: 38)
            .padding(.horizontal, 10)
            .padding(.top, 8)
    }

    private var modePicker: some View {
        HStack(spacing: 0) {
            modeButton("TEXT", mode: .text)
            modeButton("VISUAL", mode: .visual)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 27)
        .clipShape(Capsule())
        .overlay(Capsule().stroke(WatchPalette.accent, lineWidth: 1))
    }

    private func modeButton(_ title: String, mode: WatchDisplayMode) -> some View {
        Button { recorder.displayMode = mode } label: {
            Text(title)
                .font(.system(size: 10, weight: .black, design: .monospaced))
                .foregroundStyle(recorder.displayMode == mode ? WatchPalette.ink : WatchPalette.accent)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(recorder.displayMode == mode ? WatchPalette.accent : Color.clear)
        }
        .buttonStyle(.plain)
    }

    private static func timeText(_ time: TimeInterval) -> String {
        let total = max(0, Int(time.rounded()))
        return String(format: "%02d:%02d", total / 60, total % 60)
    }

}

private struct PixelRecordButton: View {
    private let grid = 21

    var body: some View {
        Canvas { context, size in
            let cell = size.width / CGFloat(grid)
            let center = CGFloat(grid - 1) / 2

            for row in 0..<grid {
                for column in 0..<grid {
                    let distance = hypot(CGFloat(column) - center, CGFloat(row) - center)
                    guard distance < 10.2 else { continue }
                    let isEdge = distance > 8.9
                    let rect = CGRect(
                        x: CGFloat(column) * cell,
                        y: CGFloat(row) * cell,
                        width: cell + 0.5,
                        height: cell + 0.5
                    )
                    context.fill(Path(rect), with: .color(isEdge ? WatchPalette.cream : WatchPalette.record))
                }
            }

            let label = Text("REC")
                .font(.system(size: size.width * 0.18, weight: .black, design: .monospaced))
                .foregroundStyle(.white)
            context.draw(label, at: CGPoint(x: size.width / 2, y: size.height / 2))
        }
        .contentShape(Circle())
    }
}

private struct WatchVisualizer: View {
    let level: CGFloat

    var body: some View {
        TimelineView(.animation(minimumInterval: 1.0 / 20.0)) { timeline in
            Canvas { context, size in
                let count = 25
                let cell = min(6.5, max(4, size.width / 31))
                let gap = max(1.5, cell * 0.28)
                let centerX = size.width / 2
                let centerY = size.height / 2
                let phase = timeline.date.timeIntervalSinceReferenceDate * 3.2
                let activity = max(0.10, min(1, level))

                for index in 0..<count {
                    let normalized = CGFloat(index) / CGFloat(count - 1)
                    let x = CGFloat(index) * (size.width - cell) / CGFloat(count - 1)
                    let distance = abs(normalized - 0.5) * 2
                    let envelope = 0.34 + (1 - distance) * 0.66
                    let wave = 0.35 + 0.65 * abs(sin(Double(index) * 0.9 + phase))
                    let baseHeight = size.height * 0.46
                    let activityScale = 0.12 + activity * 0.88
                    let pixelHeight = baseHeight * activityScale * envelope * wave
                    let height = max(1, Int(pixelHeight))

                    for step in stride(from: -height, through: height, by: Int(max(2, cell + gap))) {
                        let y = centerY + CGFloat(step)
                        let rect = CGRect(x: x, y: y, width: cell, height: cell)
                        context.fill(Path(rect), with: .color(WatchPalette.accent))
                    }

                    if index == count / 2 {
                        let marker = CGRect(x: centerX - cell / 2, y: centerY - cell / 2, width: cell, height: cell)
                        context.fill(Path(marker), with: .color(WatchPalette.cream))
                    }
                }
            }
            .frame(maxWidth: .infinity)
        }
    }
}

private enum WatchPalette {
    static let accent = Color(red: 0.70, green: 0.80, blue: 0.28)
    static let cream = Color(red: 0.90, green: 0.88, blue: 0.75)
    static let record = Color(red: 0.93, green: 0.10, blue: 0.12)
    static let ink = Color(red: 0.06, green: 0.07, blue: 0.04)
}
