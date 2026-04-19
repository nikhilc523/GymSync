import SwiftUI

// Slava's screen header — exactly as seen in his designs:
// Bold black title, accent-colored subtitle below it, dropdown chevron on right.
// Very specific typography: title ~28-32pt bold, subtitle same size medium weight.

struct ScreenHeader: View {
    let title: String
    var subtitle: String? = nil
    var subtitleColor: Color = Color(red: 0.0, green: 0.78, blue: 0.45)
    var showChevron: Bool = true
    var onChevronTap: (() -> Void)? = nil

    var body: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 0) {
                Text(title)
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(Color(red: 0.07, green: 0.07, blue: 0.07))
                    .tracking(-0.5)

                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(.system(size: 30, weight: .medium))
                        .foregroundColor(subtitleColor)
                        .tracking(-0.5)
                }
            }

            Spacer()

            if showChevron {
                Button(action: { onChevronTap?() }) {
                    Image(systemName: "chevron.down")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(Color(red: 0.3, green: 0.3, blue: 0.3))
                }
                .buttonStyle(.plain)
                .padding(.top, 8)
            }
        }
        .padding(.horizontal, 24)
        .padding(.top, 12)
        .padding(.bottom, 8)
    }
}

#Preview {
    VStack(spacing: 40) {
        ScreenHeader(title: "Queue", subtitle: "Bench Press")
        ScreenHeader(title: "Share", subtitle: "Squat Rack", subtitleColor: .blue)
        ScreenHeader(title: "Board", showChevron: true)
    }
    .background(Color.white)
}
