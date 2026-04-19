import Foundation

// The mode the two users chose
enum SessionMode: String, Codable {
    case queue   // "Notify me when you're done"
    case share   // "Let's alternate sets"
}

// The overall session status
enum SessionStatus: String, Codable {
    case active
    case completed
}

// One person's role and progress within a session
struct SessionUser: Identifiable, Codable {
    let id: UUID
    var displayName: String
    var role: SessionRole
    var plannedSets: Int
    var completedSets: Int
    var isCurrentTurn: Bool

    var setsRemaining: Int {
        max(0, plannedSets - completedSets)
    }

    var isFinished: Bool {
        completedSets >= plannedSets
    }
}

enum SessionRole: String, Codable {
    case owner    // Person currently using the machine
    case queued   // Person waiting in line
    case sharing  // Person alternating sets
}

// A full session between two people on one machine
struct Session: Identifiable, Codable {
    let id: UUID
    var machineName: String
    var mode: SessionMode
    var status: SessionStatus
    var users: [SessionUser]
    var createdAt: Date
    var completedAt: Date?

    // Helper: who's turn is it right now?
    var currentTurnUser: SessionUser? {
        users.first(where: { $0.isCurrentTurn })
    }

    // Helper: is the whole session done?
    var isComplete: Bool {
        users.allSatisfy { $0.isFinished }
    }

    // Helper: total time elapsed
    var duration: TimeInterval {
        let end = completedAt ?? Date()
        return end.timeIntervalSince(createdAt)
    }
}
