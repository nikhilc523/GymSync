import SwiftUI

// Slava's signature dot-matrix numbers.
// The numbers look like they're drawn with dashed outlines — a retro digital display feel.
// Achieved by stroking the text with a dashed pattern over a faint fill.

struct DotMatrixText: View {
    let text: String
    var size: CGFloat = 72
    var color: Color = Color(red: 0.07, green: 0.07, blue: 0.07)

    var body: some View {
        ZStack {
            // Faint solid fill underneath
            Text(text)
                .font(.system(size: size, weight: .bold, design: .monospaced))
                .foregroundStyle(color.opacity(0.06))

            // Dashed stroke on top — the signature look
            Text(text)
                .font(.system(size: size, weight: .bold, design: .monospaced))
                .foregroundStyle(.clear)
                .overlay(
                    Text(text)
                        .font(.system(size: size, weight: .bold, design: .monospaced))
                        .foregroundStyle(color.opacity(0.8))
                        .mask(
                            StrokeMask(text: text, size: size)
                        )
                )
        }
    }
}

// Creates the dashed-stroke effect by rendering text as a stroked path
private struct StrokeMask: View {
    let text: String
    let size: CGFloat

    var body: some View {
        Canvas { context, canvasSize in
            // Draw dots in a grid pattern to simulate dashed stroke
            let dotSize: CGFloat = max(1.5, size * 0.025)
            let gap: CGFloat = max(2.5, size * 0.045)

            for x in stride(from: 0.0, to: canvasSize.width, by: dotSize + gap) {
                for y in stride(from: 0.0, to: canvasSize.height, by: dotSize + gap) {
                    let rect = CGRect(x: x, y: y, width: dotSize, height: dotSize)
                    context.fill(Path(ellipseIn: rect), with: .color(.white))
                }
            }
        }
    }
}

#Preview {
    VStack(spacing: 32) {
        DotMatrixText(text: "38", size: 64)
        DotMatrixText(text: "02:45", size: 40)
        DotMatrixText(text: "8", size: 80)
    }
    .padding(40)
    .background(Color.white)
}
