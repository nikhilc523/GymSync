import SwiftUI

struct ContentView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        ZStack {
            // White base so transitions don't show black
            Color.white.ignoresSafeArea()

            switch appState.currentScreen {
            case .home:
                HomeView()
                    .transition(.asymmetric(
                        insertion: .opacity,
                        removal: .opacity
                    ))
            case .pairing:
                PairingAnimationView()
                    .transition(.opacity)
            case .modeSelection:
                ModeSelectionView()
                    .transition(.asymmetric(
                        insertion: .move(edge: .trailing).combined(with: .opacity),
                        removal: .move(edge: .leading).combined(with: .opacity)
                    ))
            case .queue:
                QueueView()
                    .transition(.asymmetric(
                        insertion: .move(edge: .trailing).combined(with: .opacity),
                        removal: .opacity
                    ))
            case .share:
                ShareView()
                    .transition(.asymmetric(
                        insertion: .move(edge: .trailing).combined(with: .opacity),
                        removal: .opacity
                    ))
            case .summary:
                SessionSummaryView()
                    .transition(.asymmetric(
                        insertion: .scale(scale: 0.95).combined(with: .opacity),
                        removal: .opacity
                    ))
            case .profile:
                ProfileView()
                    .transition(.asymmetric(
                        insertion: .move(edge: .bottom),
                        removal: .move(edge: .bottom)
                    ))
            }
        }
        .animation(.spring(response: 0.5, dampingFraction: 0.85), value: appState.currentScreen)
    }
}

#Preview {
    ContentView()
        .environmentObject(AppState())
}
