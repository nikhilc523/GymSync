import SwiftUI

struct CircularDial: View {
    var progress: Double
    var size: CGFloat = 200
    var lineWidth: CGFloat = 3
    var tickCount: Int = 60
    var accentColor: Color = Color(red: 0.95, green: 0.85, blue: 0.0)

    var body: some View {
        ZStack {
            // Tick marks
            ForEach(0..<tickCount, id: \.self) { tick in
                let angle = Double(tick) / Double(tickCount) * 360
                let isMajor = tick % 5 == 0
                Rectangle()
                    .fill(Color(red: 0.78, green: 0.78, blue: 0.78))
                    .frame(width: isMajor ? 1.5 : 0.8, height: isMajor ? 10 : 5)
                    .offset(y: -size / 2 + 8)
                    .rotationEffect(.degrees(angle))
            }

            // Background track
            Circle()
                .stroke(Color(red: 0.92, green: 0.92, blue: 0.92), lineWidth: lineWidth)
                .frame(width: size * 0.7, height: size * 0.7)

            // Animated progress arc
            Circle()
                .trim(from: 0, to: progress)
                .stroke(accentColor, style: StrokeStyle(lineWidth: lineWidth + 1, lineCap: .round))
                .frame(width: size * 0.7, height: size * 0.7)
                .rotationEffect(.degrees(-90))
                .animation(.linear(duration: 1), value: progress)

            // Center dot
            Circle()
                .fill(Color(red: 0.2, green: 0.2, blue: 0.2))
                .frame(width: 6, height: 6)

            // Needle
            Rectangle()
                .fill(Color(red: 0.2, green: 0.2, blue: 0.2))
                .frame(width: 1.5, height: size * 0.28)
                .offset(y: -size * 0.14)
                .rotationEffect(.degrees(progress * 360 - 90))
                .animation(.linear(duration: 1), value: progress)
        }
        .frame(width: size, height: size)
    }
}

#Preview {
    CircularDial(progress: 0.7, size: 200)
        .padding(40)
        .background(Color.white)
}
