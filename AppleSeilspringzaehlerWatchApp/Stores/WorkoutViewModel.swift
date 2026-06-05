import Foundation

@MainActor
final class WorkoutViewModel: ObservableObject {
    enum State {
        case idle
        case running
        case paused
    }

    @Published private(set) var state: State = .idle
    @Published private(set) var jumpCount = 0
    @Published private(set) var elapsedTime: TimeInterval = 0

    private var sessionStartedAt: Date?
    private var activeStartedAt: Date?
    private var accumulatedTime: TimeInterval = 0
    private var timer: Timer?

    var canSave: Bool {
        jumpCount > 0 || elapsedTime >= 1
    }

    func start() {
        guard state == .idle else { return }
        jumpCount = 0
        elapsedTime = 0
        accumulatedTime = 0
        sessionStartedAt = Date()
        activeStartedAt = Date()
        state = .running
        startTimer()
    }

    func pause() {
        guard state == .running else { return }
        updateElapsedTime()
        accumulatedTime = elapsedTime
        timer?.invalidate()
        timer = nil
        activeStartedAt = nil
        state = .paused
    }

    func resume() {
        guard state == .paused else { return }
        activeStartedAt = Date()
        state = .running
        startTimer()
    }

    func stop() -> JumpSession? {
        guard state != .idle else { return nil }
        if state == .running {
            updateElapsedTime()
            accumulatedTime = elapsedTime
        }

        timer?.invalidate()
        timer = nil

        let endedAt = Date()
        let session = canSave
            ? JumpSession(
                startedAt: sessionStartedAt ?? endedAt.addingTimeInterval(-elapsedTime),
                endedAt: endedAt,
                activeDuration: elapsedTime,
                jumpCount: jumpCount
            )
            : nil

        reset()
        return session
    }

    func addManualJumpForPreview() {
        guard state == .running else { return }
        jumpCount += 1
    }

    func recordDetectedJump() {
        guard state == .running else { return }
        jumpCount += 1
    }

    private func startTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 0.25, repeats: true) { [weak self] _ in
            Task { @MainActor in
                self?.updateElapsedTime()
            }
        }
    }

    private func updateElapsedTime() {
        guard let activeStartedAt else { return }
        elapsedTime = accumulatedTime + Date().timeIntervalSince(activeStartedAt)
    }

    private func reset() {
        state = .idle
        jumpCount = 0
        elapsedTime = 0
        accumulatedTime = 0
        sessionStartedAt = nil
        activeStartedAt = nil
    }
}
