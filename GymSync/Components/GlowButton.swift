import SwiftUI

// Slava's yellow/green circular confirm button style.
// Can also be a full-width pill button for primary actions.

struct GlowButton: View {
    let title: String
    var icon: String? = nil
    var color: Color = Color(red: 0.0, green: 0.78, blue: 0.45)
    var isLarge: Bool = true
    let action: () -> Void

    @State private var isPressed = false

    var body: some View {
        Button(action: {
            let impact = UIImpactFeedbackGenerator(style: .medium)
            impact.impactOccurred()
            action()
        }) {
            HStack(spacing: 8) {
                if let icon = icon {
                    Image(systemName: icon)
                        .font(.system(size: isLarge ? 18 : 15, weight: .semibold))
                }
                Text(title)
                    .font(.system(size: isLarge ? 17 : 15, weight: .semibold))
            }
            .foregroundColor(.white)
            .frame(maxWidth: isLarge ? .infinity : nil)
            .padding(.horizontal, isLarge ? 24 : 20)
            .padding(.vertical, isLarge ? 16 : 12)
            .background(
                Capsule().fill(color)
            )
            .shadow(color: color.opacity(0.35), radius: 16, x: 0, y: 6)
            .scaleEffect(isPressed ? 0.96 : 1.0)
        }
        .buttonStyle(.plain)
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in withAnimation(.spring(response: 0.2)) { isPressed = true } }
                .onEnded { _ in withAnimation(.spring(response: 0.2)) { isPressed = false } }
        )
    }
}

struct OutlineButton: View {
    let title: String
    var icon: String? = nil
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                if let icon = icon {
                    Image(systemName: icon)
                        .font(.system(size: 14, weight: .medium))
                }
                Text(title)
                    .font(.system(size: 15, weight: .medium))
            }
            .foregroundColor(Color(red: 0.45, green: 0.45, blue: 0.45))
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
            .background(
                Capsule()
                    .stroke(Color(red: 0.85, green: 0.85, blue: 0.85), lineWidth: 1.2)
            )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    VStack(spacing: 20) {
        GlowButton(title: "Set Done", icon: "checkmark") {}
        GlowButton(title: "I'm Done", color: Color(red: 1, green: 0.33, blue: 0.33)) {}
        OutlineButton(title: "Cancel", icon: "xmark") {}
    }
    .padding(32)
    .background(Color.white)
}
