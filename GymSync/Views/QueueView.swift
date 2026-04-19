import SwiftUI

// Queue mode — Slava style.
// Owner view: circular dial for rest timer, dot-matrix set count, dot grid at bottom.
// Waiting view: blur orb background, minimal status, bottom bar.

struct QueueView: View {
    @EnvironmentObject var appState: AppState
    @State private var restRemaining: Int = 0
    @State private var isResting: Bool = false

    private var session: Session? { appState.activeSession }
    private var isOwner: Bool {
        session?.users.first(where: { $0.id == appState.currentUser.id })?.role == .owner
    }
    private var myUser: SessionUser? {
        session?.users.first(where: { $0.id == appState.currentUser.id })
    }
    private var otherUser: SessionUser? {
        session?.users.first(where: { $0.id != appState.currentUser.id })
    }

    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()

            VStack(spacing: 0) {
                ScreenHeader(
                    title: "Queue",
                    subtitle: session?.machineName ?? "Machine",
                    subtitleColor: isOwner
                        ? Color(red: 1.0, green: 0.33, blue: 0.33)
                        : Color(red: 0.0, green: 0.48, blue: 1.0)
                )

                if isOwner {
                    ownerView
                } else {
                    waitingView
                }
            }
        }
    }

    // MARK: - Owner View
    private var ownerView: some View {
        VStack(spacing: 0) {
            Spacer()

            // Set count as dot-matrix — like Slava's "Product Analytics" with big numbers
            VStack(spacing: 4) {
                if let user = myUser {
                    Text("Set")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                        .tracking(2)
                        .textCase(.uppercase)

                    DotMatrixText(
                        text: "\(user.completedSets + 1)",
                        size: 80
                    )

                    Text("of \(user.plannedSets)")
                        .font(.system(size: 14, weight: .regular))
                        .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                }
            }

            // Rest timer (only shows when resting)
            if isResting {
                RestTimer(
                    totalSeconds: appState.currentUser.defaultRestTime,
                    remainingSeconds: $restRemaining,
                    isActive: $isResting
                )
                .padding(.top, 24)
            }

            Spacer()

            // Who's waiting — small label
            if let other = otherUser {
                HStack(spacing: 6) {
                    Circle()
                        .fill(Color(red: 0.0, green: 0.48, blue: 1.0))
                        .frame(width: 6, height: 6)
                    Text("\(other.displayName) is waiting")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(Color(red: 0.55, green: 0.55, blue: 0.55))
                }
                .padding(.bottom, 16)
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

            // X = disconnect, Green check = free machine
            BottomActions(
                onDismiss: { appState.disconnect() },
                onConfirm: { appState.markDone() },
                confirmColor: Color(red: 0.0, green: 0.78, blue: 0.45)
            )
            .padding(.top, 8)
        }
    }

    // MARK: - Waiting View
    private var waitingView: some View {
        VStack(spacing: 0) {
            Spacer()

            // Blur orb behind content
            ZStack {
                BlurOrb(
                    size: 300,
                    color1: Color(red: 0.6, green: 0.8, blue: 1.0),
                    color2: Color(red: 0.7, green: 0.75, blue: 0.95),
                    blur: 80
                )
                .opacity(0.4)

                VStack(spacing: 20) {
                    // Dot matrix position number
                    DotMatrixText(text: "#1", size: 64)

                    Text("in queue")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(Color(red: 0.55, green: 0.55, blue: 0.55))
                        .tracking(2)
                        .textCase(.uppercase)

                    // Owner status
                    if let owner = otherUser {
                        VStack(spacing: 4) {
                            Text(owner.displayName)
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(Color(red: 0.2, green: 0.2, blue: 0.2))
                            Text("\(owner.setsRemaining) sets remaining")
                                .font(.system(size: 13, weight: .regular))
                                .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                        }
                        .padding(.top, 8)
                    }
                }
            }

            Spacer()

            // Progress bar — Slava's thin pink/colored bar
            if let owner = otherUser {
                VStack(spacing: 6) {
                    GeometryReader { geo in
                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 3)
                                .fill(Color(red: 0.93, green: 0.93, blue: 0.93))
                                .frame(height: 5)
                            RoundedRectangle(cornerRadius: 3)
                                .fill(Color(red: 0.0, green: 0.48, blue: 1.0))
                                .frame(
                                    width: geo.size.width * CGFloat(owner.completedSets) / max(1, CGFloat(owner.plannedSets)),
                                    height: 5
                                )
                                .animation(.spring(response: 0.5), value: owner.completedSets)
                        }
                    }
                    .frame(height: 5)
                    .padding(.horizontal, 40)

                    Text("We'll notify you when it's free")
                        .font(.system(size: 12, weight: .regular))
                        .foregroundColor(Color(red: 0.65, green: 0.65, blue: 0.65))
                }
                .padding(.bottom, 24)
            }

            // Spheres
            SphereRow()
                .padding(.bottom, 16)

            BottomBar(
                leftIcon: "bell.fill",
                rightIcon: "xmark",
                centerIcon: "clock.fill",
                onRight: { appState.disconnect() }
            )
        }
    }
}

#Preview {
    QueueView()
        .environmentObject(AppState())
}
