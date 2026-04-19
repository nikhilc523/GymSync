import SwiftUI

// Simple circular progress ring — used where CircularDial is too heavy.

struct ProgressRing: View {
    let progress: Double
    var size: CGFloat = 120
    var lineWidth: CGFloat = 10
    var color: Color = Color(red: 0.0, green: 0.78, blue: 0.45)

    var body: some View {
        ZStack {
            Circle()
                .stroke(Color(red: 0.94, green: 0.94, blue: 0.94), lineWidth: lineWidth)

            Circle()
                .trim(from: 0, to: progress)
                .stroke(color, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .animation(.spring(response: 0.5), value: progress)
        }
        .frame(width: size, height: size)
    }
}

struct ProgressRingWithLabel: View {
    let completed: Int
    let total: Int
    var size: CGFloat = 140
    var color: Color = Color(red: 0.0, green: 0.78, blue: 0.45)

    private var progress: Double {
        guard total > 0 else { return 0 }
        return Double(completed) / Double(total)
    }

    var body: some View {
        ZStack {
            ProgressRing(progress: progress, size: size, lineWidth: 12, color: color)

            VStack(spacing: 2) {
                DotMatrixText(text: "\(completed)", size: 36, color: color)
                Text("of \(total)")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(Color(red: 0.65, green: 0.65, blue: 0.65))
            }
        }
    }
}

#Preview {
    VStack(spacing: 32) {
        ProgressRing(progress: 0.6)
        ProgressRingWithLabel(completed: 2, total: 4)
    }
    .padding()
    .background(Color.white)
}
