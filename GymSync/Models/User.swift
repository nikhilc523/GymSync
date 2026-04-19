import Foundation

// A GymSync user. Could be you or the person you're pairing with.
// Identifiable = SwiftUI can tell users apart (needed for lists).
// Codable = can be converted to/from JSON (needed to send over Bluetooth).

struct GymUser: Identifiable, Codable {
    let id: UUID                    // Unique identifier
    var displayName: String         // "Alex" or "Gym User #4821"
    var avatarEmoji: String         // Random emoji avatar like "🏋️"
    var defaultRestTime: Int        // Seconds between sets (default 90)
    var isDiscoverable: Bool        // Show up on nearby scans?

    // Create a new user with sensible defaults
    static func newUser() -> GymUser {
        let emojis = ["🏋️", "💪", "🔥", "⚡", "🦾", "🎯", "🏆", "🚀"]
        let number = Int.random(in: 1000...9999)
        return GymUser(
            id: UUID(),
            displayName: "Gym User #\(number)",
            avatarEmoji: emojis.randomElement() ?? "🏋️",
            defaultRestTime: 90,
            isDiscoverable: true
        )
    }
}
