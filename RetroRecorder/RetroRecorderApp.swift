import SwiftUI

@main
struct RetroRecorderApp: App {
    init() {
        WatchSessionReceiver.shared.activate()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
