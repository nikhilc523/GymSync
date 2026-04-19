import SwiftUI

// Large blurred gradient orb — Slava uses these as background decoration.
// Seen in the Sales Overview screen: a huge soft blurred circle behind content.
// Creates depth and warmth without being distracting.

struct BlurOrb: View {
    var size: CGFloat = 300
    var color1: Color = Color(red: 0.85, green: 0.9, blue: 0.8)
    var color2: Color = Color(red: 0.95, green: 0.85, blue: 0.8)
    var blur: CGFloat = 80

    var body: some View {
        Ellipse()
            .fill(
                RadialGradient(
                    colors: [color1.opacity(0.6), color2.opacity(0.3), Color.clear],
                    center: .center,
                    startRadius: 0,
                    endRadius: size * 0.5
                )
            )
            .frame(width: size, height: size)
            .blur(radius: blur)
    }
}

// Preset orb styles matching Slava's palette
extension BlurOrb {
    static var greenOrb: BlurOrb {
        BlurOrb(
            color1: Color(red: 0.6, green: 0.9, blue: 0.5),
            color2: Color(red: 0.4, green: 0.8, blue: 0.6)
        )
    }

    static var warmOrb: BlurOrb {
        BlurOrb(
            color1: Color(red: 0.95, green: 0.8, blue: 0.65),
            color2: Color(red: 0.9, green: 0.7, blue: 0.7)
        )
    }

    static var blueOrb: BlurOrb {
        BlurOrb(
            color1: Color(red: 0.6, green: 0.75, blue: 0.95),
            color2: Color(red: 0.5, green: 0.6, blue: 0.9)
        )
    }
}

#Preview {
    ZStack {
        Color.white.ignoresSafeArea()
        BlurOrb.greenOrb
    }
}
