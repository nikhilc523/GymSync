import SwiftUI

// 3D-looking sphere — Slava's signature decorative element.
// Uses radial gradients with highlight/shadow to simulate a lit sphere.
// These sit at the bottom of screens or next to content as visual anchors.

struct SphereView: View {
    var size: CGFloat = 60
    var style: SphereStyle = .silver

    enum SphereStyle {
        case silver
        case gold
        case green
        case dark

        var colors: [Color] {
            switch self {
            case .silver:
                return [
                    Color(red: 0.95, green: 0.95, blue: 0.95),
                    Color(red: 0.75, green: 0.75, blue: 0.78),
                    Color(red: 0.5, green: 0.5, blue: 0.55)
                ]
            case .gold:
                return [
                    Color(red: 0.95, green: 0.88, blue: 0.7),
                    Color(red: 0.8, green: 0.65, blue: 0.4),
                    Color(red: 0.55, green: 0.4, blue: 0.2)
                ]
            case .green:
                return [
                    Color(red: 0.65, green: 0.85, blue: 0.5),
                    Color(red: 0.35, green: 0.65, blue: 0.3),
                    Color(red: 0.15, green: 0.4, blue: 0.15)
                ]
            case .dark:
                return [
                    Color(red: 0.45, green: 0.45, blue: 0.5),
                    Color(red: 0.25, green: 0.25, blue: 0.3),
                    Color(red: 0.1, green: 0.1, blue: 0.12)
                ]
            }
        }
    }

    var body: some View {
        ZStack {
            // Base sphere
            Circle()
                .fill(
                    RadialGradient(
                        colors: style.colors,
                        center: .init(x: 0.35, y: 0.3),
                        startRadius: 0,
                        endRadius: size * 0.6
                    )
                )
                .frame(width: size, height: size)

            // Highlight spot
            Circle()
                .fill(
                    RadialGradient(
                        colors: [Color.white.opacity(0.6), Color.clear],
                        center: .init(x: 0.3, y: 0.25),
                        startRadius: 0,
                        endRadius: size * 0.25
                    )
                )
                .frame(width: size, height: size)
        }
        .shadow(color: .black.opacity(0.15), radius: size * 0.15, x: 0, y: size * 0.1)
    }
}

// Row of decorative spheres — sits at bottom of screens
struct SphereRow: View {
    var body: some View {
        HStack(spacing: 6) {
            SphereView(size: 36, style: .green)
            SphereView(size: 44, style: .silver)
            SphereView(size: 40, style: .gold)
            SphereView(size: 34, style: .dark)
        }
    }
}

#Preview {
    VStack(spacing: 40) {
        HStack(spacing: 12) {
            SphereView(size: 50, style: .silver)
            SphereView(size: 60, style: .gold)
            SphereView(size: 45, style: .green)
            SphereView(size: 55, style: .dark)
        }
        SphereRow()
    }
    .padding(40)
    .background(Color.white)
}
