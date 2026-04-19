import SwiftUI

// Slava's bottom navigation bar.
// Simple icon buttons on left and right, raised circle button in center.
// Seen in Sales Overview: link icon | grid button (raised) | settings icon

struct BottomBar: View {
    var leftIcon: String = "link"
    var rightIcon: String = "slider.horizontal.3"
    var centerIcon: String = "circle.grid.2x2.fill"
    var onLeft: (() -> Void)? = nil
    var onCenter: (() -> Void)? = nil
    var onRight: (() -> Void)? = nil

    var body: some View {
        HStack {
            // Left button
            Button(action: { onLeft?() }) {
                Image(systemName: leftIcon)
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.4))
                    .frame(width: 44, height: 44)
            }
            .buttonStyle(.plain)

            Spacer()

            // Center raised button
            Button(action: { onCenter?() }) {
                Image(systemName: centerIcon)
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(Color(red: 0.3, green: 0.3, blue: 0.3))
                    .frame(width: 56, height: 56)
                    .background(
                        Circle()
                            .fill(Color(red: 0.94, green: 0.94, blue: 0.94))
                    )
                    .shadow(color: .black.opacity(0.06), radius: 8, x: 0, y: 2)
            }
            .buttonStyle(.plain)
            .offset(y: -8)

            Spacer()

            // Right button
            Button(action: { onRight?() }) {
                Image(systemName: rightIcon)
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.4))
                    .frame(width: 44, height: 44)
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 40)
        .padding(.bottom, 8)
    }
}

// X dismiss + Checkmark confirm — Slava's bottom action pair
struct BottomActions: View {
    var onDismiss: () -> Void
    var onConfirm: () -> Void
    var confirmColor: Color = Color(red: 0.95, green: 0.85, blue: 0.0) // Yellow like Slava

    var body: some View {
        HStack(spacing: 0) {
            // X button
            Button(action: onDismiss) {
                Image(systemName: "xmark")
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(Color(red: 0.4, green: 0.4, blue: 0.4))
                    .frame(width: 48, height: 48)
                    .background(
                        Circle()
                            .fill(Color(red: 0.94, green: 0.94, blue: 0.94))
                    )
            }
            .buttonStyle(.plain)

            Spacer()

            // Checkmark button
            Button(action: {
                let impact = UIImpactFeedbackGenerator(style: .medium)
                impact.impactOccurred()
                onConfirm()
            }) {
                Image(systemName: "checkmark")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(width: 48, height: 48)
                    .background(
                        Circle()
                            .fill(confirmColor)
                    )
                    .shadow(color: confirmColor.opacity(0.4), radius: 12, x: 0, y: 4)
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 40)
        .padding(.bottom, 12)
    }
}

#Preview {
    VStack {
        Spacer()
        BottomBar()
        Divider()
        BottomActions(onDismiss: {}, onConfirm: {})
    }
    .background(Color.white)
}
