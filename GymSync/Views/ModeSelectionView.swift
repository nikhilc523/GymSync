import SwiftUI

// Mode selection — Slava style.
// Clean white, header, two selection cards (like Slava's "Product Analytics" list),
// machine name input, bottom X/checkmark actions.

struct ModeSelectionView: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedMode: SessionMode? = nil
    @State private var machineText: String = ""

    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()

            VStack(spacing: 0) {
                ScreenHeader(
                    title: "Choose",
                    subtitle: "Mode",
                    subtitleColor: Color(red: 0.0, green: 0.48, blue: 1.0)
                )

                // Machine name input
                HStack(spacing: 10) {
                    Image(systemName: "dumbbell.fill")
                        .font(.system(size: 14))
                        .foregroundColor(Color(red: 0.65, green: 0.65, blue: 0.65))

                    TextField("Machine name", text: $machineText)
                        .font(.system(size: 16, weight: .regular))
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color(red: 0.96, green: 0.96, blue: 0.96))
                )
                .padding(.horizontal, 24)
                .padding(.top, 16)

                Spacer()

                // Mode cards — Slava's list style with dot-matrix numbers
                VStack(spacing: 1) {
                    modeRow(
                        mode: .queue,
                        title: "Queue",
                        subtitle: "Wait & Notify",
                        description: "Get notified when done",
                        number: "01"
                    )

                    Divider().padding(.horizontal, 24)

                    modeRow(
                        mode: .share,
                        title: "Share",
                        subtitle: "Alternate Sets",
                        description: "Take turns together",
                        number: "02"
                    )
                }
                .padding(.vertical, 8)

                Spacer()

                // Decorative spheres
                HStack(spacing: 8) {
                    SphereView(size: 32, style: .silver)
                    SphereView(size: 40, style: .green)
                    SphereView(size: 36, style: .gold)
                }
                .padding(.bottom, 20)

                // Bottom actions
                BottomActions(
                    onDismiss: { appState.disconnect() },
                    onConfirm: {
                        guard let mode = selectedMode else { return }
                        appState.machineName = machineText
                        appState.selectMode(mode)
                    },
                    confirmColor: selectedMode != nil
                        ? Color(red: 0.0, green: 0.78, blue: 0.45)
                        : Color(red: 0.85, green: 0.85, blue: 0.85)
                )
            }
        }
    }

    // MARK: - Mode Row (Slava's list-item style)
    private func modeRow(
        mode: SessionMode,
        title: String,
        subtitle: String,
        description: String,
        number: String
    ) -> some View {
        Button(action: {
            let impact = UIImpactFeedbackGenerator(style: .light)
            impact.impactOccurred()
            selectedMode = mode
        }) {
            HStack(spacing: 0) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(Color(red: 0.07, green: 0.07, blue: 0.07))

                    Text(subtitle)
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(
                            selectedMode == mode
                                ? Color(red: 0.0, green: 0.78, blue: 0.45)
                                : Color(red: 0.55, green: 0.55, blue: 0.55)
                        )

                    Text(description)
                        .font(.system(size: 12, weight: .regular))
                        .foregroundColor(Color(red: 0.7, green: 0.7, blue: 0.7))
                        .padding(.top, 2)
                }

                Spacer()

                DotMatrixText(
                    text: number,
                    size: 48,
                    color: selectedMode == mode
                        ? Color(red: 0.07, green: 0.07, blue: 0.07)
                        : Color(red: 0.07, green: 0.07, blue: 0.07)
                )
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 20)
            .background(
                selectedMode == mode
                    ? Color(red: 0.97, green: 0.99, blue: 0.97)
                    : Color.clear
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ModeSelectionView()
        .environmentObject(AppState())
}
