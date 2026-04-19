import SwiftUI

@main
struct GymSyncApp: App {
    // @StateObject = creates the AppState once and keeps it alive
    // for the entire lifetime of the app.
    @StateObject private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            ContentView()
                // .environmentObject makes appState available to ALL child views.
                // Any view can access it with @EnvironmentObject var appState: AppState
                .environmentObject(appState)
        }
    }
}
