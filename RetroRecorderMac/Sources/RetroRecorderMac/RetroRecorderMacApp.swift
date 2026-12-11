import SwiftUI

@main
struct RetroRecorderMacApp: App {
    var body: some Scene {
        WindowGroup("Retro Recorder") {
            MacRecorderDashboard()
                .frame(minWidth: 1180, minHeight: 760)
        }
        .windowResizability(.contentSize)
        .commands {
            CommandGroup(replacing: .newItem) {
                Button("New Recording") { NotificationCenter.default.post(name: .startNewMacRecording, object: nil) }
                    .keyboardShortcut("n", modifiers: [.command])
            }
        }
    }
}

extension Notification.Name {
    static let startNewMacRecording = Notification.Name("RetroRecorderMac.startNewRecording")
}
