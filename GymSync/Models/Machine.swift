import Foundation

// Represents a piece of gym equipment (from QR code or manually entered)
struct Machine: Identifiable, Codable {
    let id: UUID
    var name: String          // "Bench Press", "Squat Rack"
    var zone: String          // "Free Weights", "Machines"
    var currentSessionId: UUID?

    var isInUse: Bool {
        currentSessionId != nil
    }

    // Common machine presets for quick selection
    static let presets: [String] = [
        "Bench Press",
        "Squat Rack",
        "Lat Pulldown",
        "Leg Press",
        "Cable Machine",
        "Smith Machine",
        "Dumbbells",
        "Incline Bench",
        "Deadlift Platform",
        "Hack Squat"
    ]
}
