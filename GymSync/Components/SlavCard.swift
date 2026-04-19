import SwiftUI

// Slava's floating card — clean white, generous radius, very subtle shadow.
// Much softer than typical iOS cards. Barely-there border.

struct SlavCard<Content: View>: View {
    var padding: CGFloat = 20
    @ViewBuilder let content: () -> Content

    var body: some View {
        content()
            .padding(padding)
            .background(
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color.white)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 24)
                    .stroke(Color(red: 0.93, green: 0.93, blue: 0.93), lineWidth: 0.8)
            )
            .shadow(color: .black.opacity(0.04), radius: 20, x: 0, y: 4)
    }
}

// Gradient card — for accent/status cards
struct GradientCard<Content: View>: View {
    let gradient: LinearGradient
    var padding: CGFloat = 20
    @ViewBuilder let content: () -> Content

    var body: some View {
        content()
            .padding(padding)
            .background(
                RoundedRectangle(cornerRadius: 24)
                    .fill(gradient)
            )
            .shadow(color: .black.opacity(0.06), radius: 16, x: 0, y: 4)
    }
}

#Preview {
    VStack(spacing: 16) {
        SlavCard {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Sold").font(.system(size: 18, weight: .bold))
                    Text("Services").font(.system(size: 18, weight: .medium)).foregroundColor(.green)
                }
                Spacer()
                DotMatrixText(text: "8", size: 48)
            }
        }
    }
    .padding(24)
    .background(Color.white)
}
