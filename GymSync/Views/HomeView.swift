import SwiftUI

// Home screen — Slava style.
// Clean white, bold title, large central tap area with blur orb behind it,
// 3D spheres at bottom, minimal bottom bar navigation.

struct HomeView: View {
    @EnvironmentObject var appState: AppState
    @State private var isPulsing = false

    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()

            // Background blur orb — soft green glow behind center
            BlurOrb(
                size: 350,
                color1: Color(red: 0.6, green: 0.92, blue: 0.5),
                color2: Color(red: 0.5, green: 0.85, blue: 0.7),
                blur: 100
            )
            .offset(y: -20)
            .opacity(0.5)

            VStack(spacing: 0) {
                // Header
                ScreenHeader(
                    title: "GymSync",
                    subtitle: "Connect",
                    subtitleColor: Color(red: 0.0, green: 0.78, blue: 0.45),
                    showChevron: true
                )

                Spacer()

                // Central tap area
                tapArea

                Spacer()

                // Decorative spheres
                SphereRow()
                    .padding(.bottom, 24)

                // Bottom navigation
                BottomBar(
                    leftIcon: "qrcode.viewfinder",
                    rightIcon: "person.fill",
                    centerIcon: "iphone.radiowaves.left.and.right",
                    onLeft: { /* QR scanner */ },
                    onCenter: { appState.startPairing() },
                    onRight: { appState.currentScreen = .profile }
                )
            }
        }
        .onAppear { isPulsing = true }
    }

    // MARK: - Central Tap Area
    private var tapArea: some View {
        Button(action: { appState.startPairing() }) {
            ZStack {
                // Outer pulse rings
                ForEach(0..<3, id: \.self) { i in
                    Circle()
                        .stroke(
                            Color(red: 0.0, green: 0.78, blue: 0.45).opacity(0.12 - Double(i) * 0.03),
                            lineWidth: 1.5
                        )
                        .frame(width: 160 + CGFloat(i) * 50)
                        .scaleEffect(isPulsing ? 1.08 : 0.95)
                        .animation(
                            .easeInOut(duration: 2.5)
                                .repeatForever(autoreverses: true)
                                .delay(Double(i) * 0.2),
                            value: isPulsing
                        )
                }

                // Inner circle
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [
                                Color(red: 0.97, green: 0.97, blue: 0.97),
                                Color(red: 0.93, green: 0.93, blue: 0.93)
                            ],
                            center: .init(x: 0.4, y: 0.35),
                            startRadius: 0,
                            endRadius: 80
                        )
                    )
                    .frame(width: 140, height: 140)
                    .shadow(color: .black.opacity(0.06), radius: 20, x: 0, y: 8)

                // Icon
                VStack(spacing: 6) {
                    Image(systemName: "hand.tap.fill")
                        .font(.system(size: 32, weight: .light))
                        .foregroundColor(Color(red: 0.3, green: 0.3, blue: 0.3))

                    Text("Tap")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(Color(red: 0.55, green: 0.55, blue: 0.55))
                        .tracking(1.5)
                        .textCase(.uppercase)
                }
            }
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    HomeView()
        .environmentObject(AppState())
}
