import SwiftUI

// MARK: - Theme
// Central place for ALL design values. Slava-inspired: light, clean, premium.
// Instead of writing Color(.sRGB, red: 0.04...) everywhere, we write Theme.Colors.background.

enum Theme {

    // MARK: - Colors
    enum Colors {
        // Backgrounds - light and clean
        static let background = Color.white
        static let surface = Color(red: 0.97, green: 0.97, blue: 0.97)       // Light gray cards
        static let surfaceElevated = Color.white

        // Text
        static let textPrimary = Color(red: 0.07, green: 0.07, blue: 0.07)   // Near-black
        static let textSecondary = Color(red: 0.45, green: 0.45, blue: 0.45) // Medium gray
        static let textTertiary = Color(red: 0.7, green: 0.7, blue: 0.7)     // Light gray

        // Accents - used sparingly for key actions
        static let accentGreen = Color(red: 0.0, green: 0.78, blue: 0.45)    // Primary CTA, "go"
        static let accentYellow = Color(red: 0.95, green: 0.85, blue: 0.0)   // Timers, warnings
        static let accentCoral = Color(red: 1.0, green: 0.33, blue: 0.33)    // In use, occupied
        static let accentBlue = Color(red: 0.0, green: 0.48, blue: 1.0)      // Connected, info

        // Gradients for cards (like Slava's weather/analytics cards)
        static let gradientGreen = LinearGradient(
            colors: [Color(red: 0.6, green: 0.9, blue: 0.5), Color(red: 0.0, green: 0.8, blue: 0.5)],
            startPoint: .topLeading, endPoint: .bottomTrailing
        )
        static let gradientWarm = LinearGradient(
            colors: [Color(red: 1.0, green: 0.85, blue: 0.6), Color(red: 1.0, green: 0.55, blue: 0.45)],
            startPoint: .topLeading, endPoint: .bottomTrailing
        )
        static let gradientCool = LinearGradient(
            colors: [Color(red: 0.6, green: 0.8, blue: 1.0), Color(red: 0.4, green: 0.5, blue: 0.9)],
            startPoint: .topLeading, endPoint: .bottomTrailing
        )

        // Card styling
        static let cardBorder = Color(red: 0.92, green: 0.92, blue: 0.92)
        static let cardShadow = Color.black.opacity(0.06)
    }

    // MARK: - Typography
    // Slava uses bold titles with lighter subtitles. Large, confident text.
    enum Fonts {
        // Screen titles - big and bold
        static func screenTitle() -> Font {
            .system(size: 32, weight: .bold, design: .default)
        }

        // Subtitle shown next to title in accent color
        static func screenSubtitle() -> Font {
            .system(size: 32, weight: .medium, design: .default)
        }

        // Section headers
        static func sectionTitle() -> Font {
            .system(size: 20, weight: .semibold, design: .default)
        }

        // Body text
        static func body() -> Font {
            .system(size: 16, weight: .regular, design: .default)
        }

        // Small labels
        static func caption() -> Font {
            .system(size: 13, weight: .medium, design: .default)
        }

        // Large numbers (set counts, timers) - monospaced so digits don't jump
        static func largeNumber() -> Font {
            .system(size: 72, weight: .bold, design: .monospaced)
        }

        // Medium numbers
        static func mediumNumber() -> Font {
            .system(size: 48, weight: .bold, design: .monospaced)
        }

        // Small numbers
        static func smallNumber() -> Font {
            .system(size: 24, weight: .semibold, design: .monospaced)
        }
    }

    // MARK: - Spacing
    // Consistent spacing throughout the app
    enum Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
        static let xxl: CGFloat = 48
    }

    // MARK: - Corner Radius
    enum Radius {
        static let small: CGFloat = 12
        static let medium: CGFloat = 20
        static let large: CGFloat = 28
        static let pill: CGFloat = 100   // Fully rounded buttons
    }

    // MARK: - Animation
    // Slava uses smooth spring animations throughout
    enum Animations {
        static let springDefault = Animation.spring(response: 0.5, dampingFraction: 0.8)
        static let springBouncy = Animation.spring(response: 0.6, dampingFraction: 0.65)
        static let springQuick = Animation.spring(response: 0.35, dampingFraction: 0.85)
        static let easeOut = Animation.easeOut(duration: 0.3)
    }
}
