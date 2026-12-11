import SwiftUI

@main
struct RetroRecorderWatchApp: App {
    @StateObject private var recorder = WatchRecorderModel()

    var body: some Scene {
        WindowGroup {
            WatchRecorderView(recorder: recorder)
        }
    }
}
