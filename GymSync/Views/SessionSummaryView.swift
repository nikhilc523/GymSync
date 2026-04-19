import SwiftUI

// Session summary — Slava style.
// Clean white, big dot-matrix stats, progress bar, spheres, bottom actions.
// Like the "Board" screen: card with number, colored bar, decorative spheres.

struct SessionSummaryView: View {
    @EnvironmentObject var appState: AppState
    @State private var appeared = false

    private var session: Session? { appState.activeSession }

    private var durationString: String {
        guard let session = session else { return "0:00" }
        let total = Int(session.duration)
        return String(format: "%d:%02d", total / 60, total % 60)
    }

    private var totalSets: Int {
        session?.users.reduce(0) { $0 + $1.completedSets } ?? 0
    }

    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()

            VStack(spacing: 0) {
                ScreenHeader(
                    title: "Session",
                    subtitle: "Complete",
                    subtitleColor: Color(red: 0.0, green: 0.78, blue: 0.45),
                    showChevron: false
                )

                Spacer()

                // Main stat card — like Slava's "Board" screen
                VStack(spacing: 24) {
                    // Machine name + bookmark icon
                    HStack {
                        VStack(alignment: .leading, spacing: 2) {
                            Text(session?.machineName ?? "Workout")
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(Color(red: 0.07, green: 0.07, blue: 0.07))
                            Text("Completed")
                                .font(.system(size: 18, weight: .medium))
                                .foregroundColor(Color(red: 0.0, green: 0.78, blue: 0.45))
                        }
                        Spacer()
                        Image(systemName: "bookmark")
                            .font(.system(size: 18))
                            .foregroundColor(Color(red: 0.3, green: 0.3, blue: 0.3))
                    }

                    // Big total sets number
                    HStack {
                        Text("Total Sets")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(red: 0.0, green: 0.78, blue: 0.45))
                        Spacer()
                        DotMatrixText(text: "\(totalSets)", size: 56)
                    }

                    // Duration bar — like Slava's pink progress bar
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Duration")
                            .font(.system(size: 13, weight: .regular))
                            .foregroundColor(Color(red: 0.65, green: 0.65, blue: 0.65))

                        ZStack(alignment: .leading) {
                            RoundedRectangle(cornerRadius: 4)
                                .fill(Color(red: 0.95, green: 0.93, blue: 0.93))
                                .frame(height: 20)

                            RoundedRectangle(cornerRadius: 4)
                                .fill(
                                    LinearGradient(
                                        colors: [
                                            Color(red: 1.0, green: 0.55, blue: 0.55),
                                            Color(red: 1.0, green: 0.75, blue: 0.75)
                                        ],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .frame(width: appeared ? 180 : 0, height: 20)
                                .animation(.spring(response: 0.8).delay(0.3), value: appeared)
                        }

                        Text(durationString)
                            .font(.system(size: 13, weight: .medium, design: .monospaced))
                            .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.5))
                    }

                    // Per-user breakdown
                    if let session = session {
                        ForEach(session.users) { user in
                            HStack {
                                Text(user.displayName)
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(Color(red: 0.3, green: 0.3, blue: 0.3))
                                Spacer()
                                Text("\(user.completedSets) sets")
                                    .font(.system(size: 14, weight: .regular))
                                    .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                            }
                        }
                    }
                }
                .padding(24)
                .background(
                    RoundedRectangle(cornerRadius: 24)
                        .fill(Color.white)
                        .shadow(color: .black.opacity(0.05), radius: 24, x: 0, y: 4)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(Color(red: 0.93, green: 0.93, blue: 0.93), lineWidth: 0.8)
                )
                .padding(.horizontal, 20)

                Spacer()

                // Decorative spheres — exactly like Slava's "Board" bottom
                HStack(spacing: 6) {
                    SphereView(size: 34, style: .green)
                    SphereView(size: 42, style: .silver)
                    SphereView(size: 38, style: .gold)
                }
                .padding(.bottom, 16)

                // "Analytics" label like Slava
                Text(session?.machineName ?? "Analytics")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(Color(red: 0.5, green: 0.5, blue: 0.5))
                Text("2025")
                    .font(.system(size: 11, weight: .regular))
                    .foregroundColor(Color(red: 0.7, green: 0.7, blue: 0.7))

                // Bottom actions
                BottomActions(
                    onDismiss: { appState.disconnect() },
                    onConfirm: { appState.disconnect() },
                    confirmColor: Color(red: 0.0, green: 0.78, blue: 0.45)
                )
                .padding(.top, 16)
            }
        }
        .onAppear {
            appeared = true
            let n = UINotificationFeedbackGenerator()
            n.notificationOccurred(.success)
        }
    }
}

#Preview {
    SessionSummaryView()
        .environmentObject(AppState())
}
