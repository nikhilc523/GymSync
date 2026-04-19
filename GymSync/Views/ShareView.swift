import SwiftUI

// Share mode — Slava style.
// My turn: large dot-matrix set number, circular dial, dot grid with yellow button.
// Waiting: blur orb, partner status, breathing animation.
// YOUR TURN takeover: full screen with huge text.

struct ShareView: View {
    @EnvironmentObject var appState: AppState
    @State private var showYourTurn = false
    @State private var restRemaining: Int = 0
    @State private var isResting: Bool = false
    @State private var breathe = false

    private var session: Session? { appState.activeSession }
    private var myUser: SessionUser? {
        session?.users.first(where: { $0.id == appState.currentUser.id })
    }
    private var otherUser: SessionUser? {
        session?.users.first(where: { $0.id != appState.currentUser.id })
    }
    private var isMyTurn: Bool { myUser?.isCurrentTurn ?? false }

    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()

            VStack(spacing: 0) {
                ScreenHeader(
                    title: "Share",
                    subtitle: session?.machineName ?? "Machine",
                    subtitleColor: Color(red: 0.0, green: 0.48, blue: 1.0)
                )

                if isMyTurn {
                    myTurnView
                } else {
                    waitingView
                }
            }

            // YOUR TURN overlay
            if showYourTurn {
                yourTurnOverlay
            }
        }
    }

    // MARK: - My Turn
    private var myTurnView: some View {
        VStack(spacing: 0) {
            Spacer()

            // Current set — large dot-matrix
            if let user = myUser {
                VStack(spacing: 4) {
                    Text("YOUR SET")
                        .font(.system(size: 11, weight: .medium))
                        .foregroundColor(Color(red: 0.55, green: 0.55, blue: 0.55))
                        .tracking(3)

                    DotMatrixText(
                        text: "\(user.completedSets + 1)",
                        size: 96
                    )

                    Text("of \(user.plannedSets)")
                        .font(.system(size: 14, weight: .regular))
                        .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                }
            }

            // Rest timer
            if isResting {
                RestTimer(
                    totalSeconds: appState.currentUser.defaultRestTime,
                    remainingSeconds: $restRemaining,
                    isActive: $isResting
                )
                .padding(.top, 20)
            }

            Spacer()

            // Partner remaining
            if let other = otherUser {
                HStack(spacing: 4) {
                    Text(other.displayName)
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(Color(red: 0.55, green: 0.55, blue: 0.55))
                    Text("has \(other.setsRemaining) left")
                        .font(.system(size: 13, weight: .regular))
                        .foregroundColor(Color(red: 0.7, green: 0.7, blue: 0.7))
                }
                .padding(.bottom, 12)
            }

            // Dot grid panel with Set Done yellow button
            ZStack {
                DotGridPanel(height: 140)

                Button(action: {
                    appState.completeSet()
                    if appState.currentScreen != .summary {
                        isResting = true
                    }
                }) {
                    Circle()
                        .fill(Color(red: 0.95, green: 0.85, blue: 0.0))
                        .frame(width: 48, height: 48)
                        .overlay(
                            Image(systemName: "checkmark")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(Color(red: 0.15, green: 0.15, blue: 0.15))
                        )
                        .shadow(color: Color(red: 0.95, green: 0.85, blue: 0.0).opacity(0.5), radius: 12, x: 0, y: 4)
                }
                .buttonStyle(.plain)
            }

            // X = disconnect
            BottomActions(
                onDismiss: { appState.disconnect() },
                onConfirm: {
                    appState.completeSet()
                    if appState.currentScreen != .summary { isResting = true }
                },
                confirmColor: Color(red: 0.0, green: 0.78, blue: 0.45)
            )
            .padding(.top, 8)
        }
    }

    // MARK: - Waiting for turn
    private var waitingView: some View {
        VStack(spacing: 0) {
            Spacer()

            ZStack {
                // Breathing blur orb
                BlurOrb(
                    size: 320,
                    color1: Color(red: 0.7, green: 0.85, blue: 1.0),
                    color2: Color(red: 0.6, green: 0.7, blue: 0.95),
                    blur: 80
                )
                .scaleEffect(breathe ? 1.05 : 0.95)
                .opacity(0.4)
                .animation(
                    .easeInOut(duration: 2.5).repeatForever(autoreverses: true),
                    value: breathe
                )

                VStack(spacing: 16) {
                    // Partner sphere
                    SphereView(size: 50, style: .silver)

                    if let other = otherUser {
                        Text(other.displayName)
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(Color(red: 0.15, green: 0.15, blue: 0.15))

                        Text("Set \(other.completedSets + 1) of \(other.plannedSets)")
                            .font(.system(size: 14, weight: .regular))
                            .foregroundColor(Color(red: 0.55, green: 0.55, blue: 0.55))
                    }

                    Text("waiting for your turn")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(Color(red: 0.7, green: 0.7, blue: 0.7))
                        .tracking(1.5)
                        .textCase(.uppercase)
                        .padding(.top, 8)
                }
            }

            Spacer()

            SphereRow()
                .padding(.bottom, 16)

            BottomBar(
                leftIcon: "bell.fill",
                rightIcon: "xmark",
                centerIcon: "arrow.triangle.2.circlepath",
                onRight: { appState.disconnect() }
            )
        }
        .onAppear { breathe = true }
    }

    // MARK: - YOUR TURN Overlay
    private var yourTurnOverlay: some View {
        ZStack {
            Color.white.opacity(0.97).ignoresSafeArea()

            VStack(spacing: 0) {
                Text("YOUR")
                    .font(.system(size: 64, weight: .bold))
                    .foregroundColor(Color(red: 0.07, green: 0.07, blue: 0.07))
                    .tracking(-2)

                Text("TURN")
                    .font(.system(size: 64, weight: .bold))
                    .foregroundColor(Color(red: 0.0, green: 0.78, blue: 0.45))
                    .tracking(-2)

                Text(session?.machineName ?? "")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(Color(red: 0.55, green: 0.55, blue: 0.55))
                    .padding(.top, 12)
            }
            .scaleEffect(showYourTurn ? 1 : 0.6)
            .animation(.spring(response: 0.5, dampingFraction: 0.65), value: showYourTurn)
        }
        .onTapGesture {
            withAnimation { showYourTurn = false }
        }
    }
}

#Preview {
    ShareView()
        .environmentObject(AppState())
}
