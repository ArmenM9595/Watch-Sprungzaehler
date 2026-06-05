import Foundation

@discardableResult
func assertEqual(_ actual: Int, _ expected: Int, _ message: String) -> Bool {
    if actual == expected {
        print("PASS: \(message)")
        return true
    }

    print("FAIL: \(message) expected \(expected), got \(actual)")
    return false
}

func countJumps(in samples: [MotionSample]) -> Int {
    let detector = JumpDetector()
    return samples.reduce(0) { count, sample in
        count + (detector.process(sample) ? 1 : 0)
    }
}

func jumpRopeSamples(jumps: Int, interval: TimeInterval = 0.42) -> [MotionSample] {
    var samples: [MotionSample] = []
    var timestamp: TimeInterval = 0

    for index in 0..<jumps {
        let nextJump = Double(index) * interval + 1
        while timestamp < nextJump {
            let noise = sin(timestamp * 23) * 0.025
            samples.append(MotionSample(timestamp: timestamp, accelerationMagnitude: 1.0 + noise))
            timestamp += 0.02
        }

        samples.append(MotionSample(timestamp: timestamp, accelerationMagnitude: 1.68))
        timestamp += 0.02
        samples.append(MotionSample(timestamp: timestamp, accelerationMagnitude: 1.31))
        timestamp += 0.02
        samples.append(MotionSample(timestamp: timestamp, accelerationMagnitude: 1.03))
    }

    return samples
}

func noisyIdleSamples(duration: TimeInterval) -> [MotionSample] {
    stride(from: 0.0, to: duration, by: 0.02).map { timestamp in
        let noise = sin(timestamp * 19) * 0.08 + cos(timestamp * 7) * 0.04
        return MotionSample(timestamp: timestamp, accelerationMagnitude: 1.0 + noise)
    }
}

func doubleImpulseSamples() -> [MotionSample] {
    [
        MotionSample(timestamp: 0.00, accelerationMagnitude: 1.0),
        MotionSample(timestamp: 0.20, accelerationMagnitude: 1.66),
        MotionSample(timestamp: 0.24, accelerationMagnitude: 1.61),
        MotionSample(timestamp: 0.28, accelerationMagnitude: 1.03),
        MotionSample(timestamp: 0.62, accelerationMagnitude: 1.67),
        MotionSample(timestamp: 0.66, accelerationMagnitude: 1.02),
    ]
}

@main
struct JumpDetectorSimulation {
    static func main() {
        var failures = 0

        if !assertEqual(countJumps(in: jumpRopeSamples(jumps: 30)), 30, "counts regular jump rope rhythm") {
            failures += 1
        }

        if !assertEqual(countJumps(in: noisyIdleSamples(duration: 20)), 0, "ignores idle sensor noise") {
            failures += 1
        }

        if !assertEqual(countJumps(in: doubleImpulseSamples()), 2, "suppresses duplicate impulse within one jump") {
            failures += 1
        }

        if failures > 0 {
            exit(1)
        }

        print("Simulation complete")
    }
}
