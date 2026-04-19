import SwiftUI

// Profile — Slava style.
// Clean sections like "Product Analytics" list: bold title, colored subtitle,
// dot-matrix numbers for rest timer value, minimal toggles.

struct ProfileView: View {
    @EnvironmentObject var appState: AppState
    @State private var name: String = ""
    @State private var restTime: Double = 90
    @State private var isDiscoverable: Bool = true
    @State private var selectedEmoji: String = ""

    private let emojiOptions = ["🏋️", "💪", "🔥", "⚡", "🦾", "🎯", "🏆", "🚀", "🥇", "🏅", "💥", "🐉"]

    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()

            VStack(spacing: 0) {
                ScreenHeader(
                    title: "Profile",
                    subtitle: "Settings",
                    subtitleColor: Color(red: 0.0, green: 0.78, blue: 0.45)
                )

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 2) {
                        // Avatar section
                        sectionRow(title: "Avatar", subtitle: "Choose") {
                            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 6), spacing: 10) {
                                ForEach(emojiOptions, id: \.self) { emoji in
                                    Button(action: { selectedEmoji = emoji }) {
                                        Text(emoji)
                                            .font(.system(size: 26))
                                            .frame(width: 44, height: 44)
                                            .background(
                                                RoundedRectangle(cornerRadius: 12)
                                                    .fill(selectedEmoji == emoji
                                                          ? Color(red: 0.0, green: 0.78, blue: 0.45).opacity(0.12)
                                                          : Color(red: 0.96, green: 0.96, blue: 0.96))
                                            )
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 12)
                                                    .stroke(
                                                        selectedEmoji == emoji
                                                            ? Color(red: 0.0, green: 0.78, blue: 0.45)
                                                            : Color.clear,
                                                        lineWidth: 1.5
                                                    )
                                            )
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                        }

                        Divider().padding(.horizontal, 24)

                        // Name section
                        sectionRow(title: "Name", subtitle: "Display") {
                            TextField("Enter name", text: $name)
                                .font(.system(size: 16, weight: .regular))
                                .padding(.horizontal, 14)
                                .padding(.vertical, 12)
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(Color(red: 0.96, green: 0.96, blue: 0.96))
                                )
                        }

                        Divider().padding(.horizontal, 24)

                        // Rest timer — with dot matrix number
                        HStack(alignment: .top) {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Rest Timer")
                                    .font(.system(size: 18, weight: .bold))
                                    .foregroundColor(Color(red: 0.07, green: 0.07, blue: 0.07))
                                Text("Between Sets")
                                    .font(.system(size: 18, weight: .medium))
                                    .foregroundColor(Color(red: 0.95, green: 0.85, blue: 0.0))
                            }
                            Spacer()
                            DotMatrixText(text: "\(Int(restTime))", size: 40)
                        }
                        .padding(.horizontal, 24)
                        .padding(.vertical, 16)

                        Slider(value: $restTime, in: 30...300, step: 15)
                            .tint(Color(red: 0.95, green: 0.85, blue: 0.0))
                            .padding(.horizontal, 24)

                        HStack {
                            Text("30s")
                                .font(.system(size: 11, weight: .medium))
                                .foregroundColor(Color(red: 0.7, green: 0.7, blue: 0.7))
                            Spacer()
                            Text("5min")
                                .font(.system(size: 11, weight: .medium))
                                .foregroundColor(Color(red: 0.7, green: 0.7, blue: 0.7))
                        }
                        .padding(.horizontal, 24)
                        .padding(.bottom, 16)

                        Divider().padding(.horizontal, 24)

                        // Discoverable
                        HStack {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Discoverable")
                                    .font(.system(size: 18, weight: .bold))
                                    .foregroundColor(Color(red: 0.07, green: 0.07, blue: 0.07))
                                Text("Nearby")
                                    .font(.system(size: 18, weight: .medium))
                                    .foregroundColor(Color(red: 0.0, green: 0.48, blue: 1.0))
                            }
                            Spacer()
                            Toggle("", isOn: $isDiscoverable)
                                .tint(Color(red: 0.0, green: 0.78, blue: 0.45))
                                .labelsHidden()
                        }
                        .padding(.horizontal, 24)
                        .padding(.vertical, 16)
                    }
                }

                // Bottom spheres + actions
                SphereRow()
                    .padding(.bottom, 16)

                BottomActions(
                    onDismiss: {
                        save()
                        appState.currentScreen = .home
                    },
                    onConfirm: {
                        save()
                        appState.currentScreen = .home
                    },
                    confirmColor: Color(red: 0.0, green: 0.78, blue: 0.45)
                )
            }
        }
        .onAppear {
            name = appState.currentUser.displayName
            restTime = Double(appState.currentUser.defaultRestTime)
            isDiscoverable = appState.currentUser.isDiscoverable
            selectedEmoji = appState.currentUser.avatarEmoji
        }
    }

    private func save() {
        if !name.isEmpty { appState.currentUser.displayName = name }
        appState.currentUser.defaultRestTime = Int(restTime)
        appState.currentUser.isDiscoverable = isDiscoverable
        appState.currentUser.avatarEmoji = selectedEmoji
    }

    // Reusable section row — Slava's "Product Analytics" list pattern
    private func sectionRow<Content: View>(
        title: String,
        subtitle: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(Color(red: 0.07, green: 0.07, blue: 0.07))
                    Text(subtitle)
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(Color(red: 0.0, green: 0.78, blue: 0.45))
                }
                Spacer()
            }
            content()
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 16)
    }
}

#Preview {
    ProfileView()
        .environmentObject(AppState())
}
