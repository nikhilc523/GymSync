import SwiftUI

// Pairing animation — Slava style.
// Clean white background, centered circular dial spinning during search,
// then transitions to a connected state with sphere decoration.

struct PairingAnimationView: View {
    @EnvironmentObject var appState: AppState
    @State private var searchRotation: Double = 0
    @State private var connected = false
    @State private var showContent = false

    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()

            if !connected {
                searchingState
            } else {
                connectedState
            }
        }
        .onAppear { startSearch() }
    }

    // MARK: - Searching
    private var searchingState: some View {
        VStack(spacing: 0) {
            ScreenHeader(
                title: "Searching",
                subtitle: "Nearby",
                subtitleColor: Color(red: 0.0, green: 0.48, blue: 1.0),
                showChevron: false
            )

            Spacer()

            // Animated dial
            ZStack {
                // Faint blur orb behind
                BlurOrb(
                    size: 280,
                    color1: Color(red: 0.6, green: 0.8, blue: 1.0),
                    color2: Color(red: 0.7, green: 0.85, blue: 1.0),
                    blur: 70
                )
                .opacity(0.4)

                CircularDial(
                    progress: 0,
                    size: 200,
                    accentColor: Color(red: 0.0, green: 0.48, blue: 1.0)
                )
                .rotationEffect(.degrees(searchRotation))

                // Antenna icon
                Image(systemName: "antenna.radiowaves.left.and.right")
                    .font(.system(size: 28, weight: .light))
                    .foregroundColor(Color(red: 0.3, green: 0.3, blue: 0.3))
            }

            Spacer()

            // Cancel
            BottomActions(
                onDismiss: { appState.disconnect() },
                onConfirm: {},
                confirmColor: Color(red: 0.85, green: 0.85, blue: 0.85)
            )
        }
    }

    // MARK: - Connected
    private var connectedState: some View {
        VStack(spacing: 0) {
            ScreenHeader(
                title: "Connected",
                subtitle: appState.pairedUser?.displayName ?? "Partner",
                subtitleColor: Color(red: 0.0, green: 0.78, blue: 0.45),
                showChevron: false
            )

            Spacer()

            // Success sphere with green orb
            ZStack {
                BlurOrb(
                    size: 300,
                    color1: Color(red: 0.5, green: 0.9, blue: 0.5),
                    color2: Color(red: 0.6, green: 0.85, blue: 0.5),
                    blur: 80
                )
                .opacity(showContent ? 0.5 : 0)

                VStack(spacing: 20) {
                    // Two spheres representing the two users
                    HStack(spacing: 16) {
                        VStack(spacing: 8) {
                            SphereView(size: 56, style: .silver)
                            Text(appState.currentUser.displayName)
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.5))
                        }

                        // Link icon
                        Image(systemName: "link")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(Color(red: 0.0, green: 0.78, blue: 0.45))
                            .padding(.bottom, 20)

                        VStack(spacing: 8) {
                            SphereView(size: 56, style: .green)
                            Text(appState.pairedUser?.displayName ?? "Partner")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.5))
                        }
                    }
                    .scaleEffect(showContent ? 1 : 0.7)
                    .opacity(showContent ? 1 : 0)
                }
            }

            Spacer()

            // Manual continue
            BottomActions(
                onDismiss: { appState.disconnect() },
                onConfirm: {
                    if let partner = appState.pairedUser {
                        appState.completePairing(with: partner)
                    }
                },
                confirmColor: Color(red: 0.0, green: 0.78, blue: 0.45)
            )
        }
        .animation(.spring(response: 0.6, dampingFraction: 0.7), value: showContent)
    }

    // MARK: - Logic
    private func startSearch() {
        // Spin the dial
        withAnimation(.linear(duration: 4).repeatForever(autoreverses: false)) {
            searchRotation = 360
        }

        // Simulate finding partner after 2.5s
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
            let impact = UIImpactFeedbackGenerator(style: .heavy)
            impact.impactOccurred()

            let partner = GymUser(
                id: UUID(),
                displayName: "Alex",
                avatarEmoji: "💪",
                defaultRestTime: 90,
                isDiscoverable: true
            )
            appState.pairedUser = partner

            withAnimation(.spring(response: 0.5)) {
                connected = true
            }

            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                showContent = true
            }
        }
    }
}

#Preview {
    PairingAnimationView()
        .environmentObject(AppState())
}
