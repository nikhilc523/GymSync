import SwiftUI

enum AppScreen {
    case home
    case pairing
    case modeSelection
    case queue
    case share
    case summary
    case profile
}

class AppState: ObservableObject {

    @Published var currentScreen: AppScreen = .home
    @Published var currentUser: GymUser = GymUser.newUser()
    @Published var pairedUser: GymUser? = nil
    @Published var activeSession: Session? = nil
    @Published var isConnected: Bool = false
    @Published var isPairing: Bool = false
    @Published var machineName: String = ""
    @Published var restTimeRemaining: Int = 0
    @Published var isResting: Bool = false

    // Helper to animate all screen transitions
    private func navigate(to screen: AppScreen) {
        withAnimation(.spring(response: 0.5, dampingFraction: 0.85)) {
            currentScreen = screen
        }
    }

    // MARK: - Actions

    func startPairing() {
        isPairing = true
        navigate(to: .pairing)
    }

    func completePairing(with partner: GymUser) {
        pairedUser = partner
        isConnected = true
        isPairing = false
        navigate(to: .modeSelection)
    }

    func selectMode(_ mode: SessionMode) {
        guard let partner = pairedUser else { return }

        let ownerUser = SessionUser(
            id: currentUser.id,
            displayName: currentUser.displayName,
            role: mode == .queue ? .owner : .sharing,
            plannedSets: 4,
            completedSets: 0,
            isCurrentTurn: true
        )

        let partnerUser = SessionUser(
            id: partner.id,
            displayName: partner.displayName,
            role: mode == .queue ? .queued : .sharing,
            plannedSets: 3,
            completedSets: 0,
            isCurrentTurn: false
        )

        activeSession = Session(
            id: UUID(),
            machineName: machineName.isEmpty ? "Machine" : machineName,
            mode: mode,
            status: .active,
            users: [ownerUser, partnerUser],
            createdAt: Date(),
            completedAt: nil
        )

        navigate(to: mode == .queue ? .queue : .share)
    }

    func completeSet() {
        guard var session = activeSession else { return }
        guard let currentIndex = session.users.firstIndex(where: { $0.isCurrentTurn }) else { return }

        // Haptic feedback
        let impact = UIImpactFeedbackGenerator(style: .medium)
        impact.impactOccurred()

        session.users[currentIndex].completedSets += 1
        session.users[currentIndex].isCurrentTurn = false

        if session.isComplete {
            session.status = .completed
            session.completedAt = Date()
            activeSession = session
            navigate(to: .summary)
            return
        }

        // Pass turn to other user
        let nextIndex = (currentIndex + 1) % session.users.count
        if !session.users[nextIndex].isFinished {
            session.users[nextIndex].isCurrentTurn = true
        } else {
            session.users[currentIndex].isCurrentTurn = true
        }

        activeSession = session
    }

    func markDone() {
        guard var session = activeSession else { return }

        let impact = UINotificationFeedbackGenerator()
        impact.notificationOccurred(.success)

        if let ownerIndex = session.users.firstIndex(where: { $0.role == .owner }) {
            session.users[ownerIndex].completedSets = session.users[ownerIndex].plannedSets
            session.users[ownerIndex].isCurrentTurn = false
        }
        if let queuedIndex = session.users.firstIndex(where: { $0.role == .queued }) {
            session.users[queuedIndex].isCurrentTurn = true
        }
        session.status = .completed
        session.completedAt = Date()
        activeSession = session
        navigate(to: .summary)
    }

    func disconnect() {
        pairedUser = nil
        activeSession = nil
        isConnected = false
        isPairing = false
        machineName = ""
        navigate(to: .home)
    }
}
