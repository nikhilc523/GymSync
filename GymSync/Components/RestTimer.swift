import SwiftUI

struct RestTimer: View {
    let totalSeconds: Int
    @Binding var remainingSeconds: Int
    @Binding var isActive: Bool

    @State private var timer: Timer? = nil

    private var progress: Double {
        guard totalSeconds > 0 else { return 0 }
        return Double(remainingSeconds) / Double(totalSeconds)
    }

    private var timeString: String {
        let m = remainingSeconds / 60
        let s = remainingSeconds % 60
        return String(format: "%02d:%02d", m, s)
    }

    var body: some View {
        VStack(spacing: 16) {
            ZStack {
                CircularDial(
                    progress: progress,
                    size: 160,
                    accentColor: Color(red: 0.95, green: 0.85, blue: 0.0)
                )

                VStack(spacing: 2) {
                    Text(timeString)
                        .font(.system(size: 28, weight: .bold, design: .monospaced))
                        .foregroundColor(Color(red: 0.15, green: 0.15, blue: 0.15))
                        .contentTransition(.numericText())
                        .animation(.linear(duration: 0.3), value: remainingSeconds)
                    Text("rest")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(Color(red: 0.6, green: 0.6, blue: 0.6))
                        .tracking(2)
                        .textCase(.uppercase)
                }
            }
        }
        // FIX: start timer on appear if already active
        .onAppear {
            if isActive { startTimer() }
        }
        .onChange(of: isActive) { _, active in
            if active { startTimer() } else { stopTimer() }
        }
        .onDisappear { stopTimer() }
    }

    private func startTimer() {
        stopTimer() // prevent double-timer
        remainingSeconds = totalSeconds
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            DispatchQueue.main.async {
                if remainingSeconds > 0 {
                    remainingSeconds -= 1
                } else {
                    let impact = UIImpactFeedbackGenerator(style: .light)
                    impact.impactOccurred()
                    isActive = false
                    stopTimer()
                }
            }
        }
    }

    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
}

#Preview {
    struct Wrapper: View {
        @State var r = 45
        @State var a = true
        var body: some View {
            RestTimer(totalSeconds: 90, remainingSeconds: $r, isActive: $a)
        }
    }
    return Wrapper().background(Color.white)
}
