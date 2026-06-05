import Foundation

struct MotionSample {
    let timestamp: TimeInterval
    let accelerationMagnitude: Double
}

struct JumpDetectorConfiguration {
    var highPassSmoothing: Double = 0.88
    var triggerThreshold: Double = 0.42
    var releaseThreshold: Double = 0.18
    var minimumJumpInterval: TimeInterval = 0.22
}

final class JumpDetector {
    private let configuration: JumpDetectorConfiguration
    private var baseline: Double = 1.0
    private var isAboveTrigger = false
    private var lastJumpTimestamp: TimeInterval = -.infinity

    init(configuration: JumpDetectorConfiguration = JumpDetectorConfiguration()) {
        self.configuration = configuration
    }

    func reset() {
        baseline = 1.0
        isAboveTrigger = false
        lastJumpTimestamp = -.infinity
    }

    func process(_ sample: MotionSample) -> Bool {
        baseline = configuration.highPassSmoothing * baseline
            + (1 - configuration.highPassSmoothing) * sample.accelerationMagnitude

        let impulse = sample.accelerationMagnitude - baseline

        if isAboveTrigger {
            if impulse < configuration.releaseThreshold {
                isAboveTrigger = false
            }
            return false
        }

        guard impulse >= configuration.triggerThreshold else {
            return false
        }

        guard sample.timestamp - lastJumpTimestamp >= configuration.minimumJumpInterval else {
            isAboveTrigger = true
            return false
        }

        isAboveTrigger = true
        lastJumpTimestamp = sample.timestamp
        return true
    }
}
