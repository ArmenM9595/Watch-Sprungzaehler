import Foundation

func assertNear(_ actual: TimeInterval, _ expected: TimeInterval, tolerance: TimeInterval, _ message: String) -> Bool {
    if abs(actual - expected) <= tolerance {
        print("PASS: \(message)")
        return true
    }

    print("FAIL: \(message) expected about \(expected), got \(actual)")
    return false
}

@main
struct WorkoutViewModelSimulation {
    @MainActor
    static func main() async {
        let workout = WorkoutViewModel()

        workout.start()
        workout.recordDetectedJump()
        try? await Task.sleep(for: .milliseconds(150))

        workout.pause()
        workout.recordDetectedJump()
        try? await Task.sleep(for: .milliseconds(300))

        workout.resume()
        workout.recordDetectedJump()
        try? await Task.sleep(for: .milliseconds(100))

        guard let session = workout.stop() else {
            print("FAIL: saves a session after detected jumps")
            exit(1)
        }

        var failures = 0

        if session.jumpCount == 2 {
            print("PASS: ignores detected jumps while paused")
        } else {
            print("FAIL: ignores detected jumps while paused expected 2, got \(session.jumpCount)")
            failures += 1
        }

        if !assertNear(session.activeDuration, 0.25, tolerance: 0.12, "stores active duration without paused time") {
            failures += 1
        }

        if failures > 0 {
            exit(1)
        }

        print("Workout simulation complete")
    }
}
