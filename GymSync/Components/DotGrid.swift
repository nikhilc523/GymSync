import SwiftUI

// Dot grid pattern — Slava's alarm/timer screens.
// Tiny dense dots filling a region. Must be clipped by parent.

struct DotGrid: View {
    var dotSize: CGFloat = 3
    var spacing: CGFloat = 5.5
    var color: Color = Color(red: 0.2, green: 0.2, blue: 0.2)

    var body: some View {
        Canvas { context, size in
            let step = dotSize + spacing
            let cols = Int(size.width / step) + 1
            let rows = Int(size.height / step) + 1

            for row in 0..<rows {
                for col in 0..<cols {
                    let x = CGFloat(col) * step + step / 2
                    let y = CGFloat(row) * step + step / 2
                    let rect = CGRect(
                        x: x - dotSize / 2,
                        y: y - dotSize / 2,
                        width: dotSize,
                        height: dotSize
                    )
                    context.fill(Path(ellipseIn: rect), with: .color(color))
                }
            }
        }
    }
}

// Pre-styled dot grid panel — rounded, dark background, properly clipped.
// Drop this in instead of raw DotGrid to avoid clipping issues.
struct DotGridPanel: View {
    var height: CGFloat = 180

    var body: some View {
        DotGrid()
            .frame(height: height)
            .background(Color(red: 0.13, green: 0.13, blue: 0.14))
            .clipShape(RoundedRectangle(cornerRadius: 28))
            .padding(.horizontal, 16)
    }
}

#Preview {
    VStack {
        Spacer()
        DotGridPanel()
    }
    .background(Color.white)
}
