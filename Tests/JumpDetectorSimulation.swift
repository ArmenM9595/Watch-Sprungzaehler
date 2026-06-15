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

@discardableResult
func assertWithin(_ actual: Int, _ expected: Int, tolerance: Int, _ message: String) -> Bool {
    if abs(actual - expected) <= tolerance {
        print("PASS: \(message)")
        return true
    }

    print("FAIL: \(message) expected \(expected) +/- \(tolerance), got \(actual)")
    return false
}

func countJumps(in samples: [MotionSample]) -> Int {
    let detector = JumpDetector()
    return samples.reduce(0) { count, sample in
        count + (detector.process(sample) ? 1 : 0)
    }
}

struct SeededRandom {
    private var state: UInt64

    init(seed: UInt64) {
        state = seed
    }

    mutating func next() -> Double {
        state = state &* 6364136223846793005 &+ 1442695040888963407
        let value = state >> 11
        return Double(value) / Double(UInt64.max >> 11)
    }

    mutating func range(_ min: Double, _ max: Double) -> Double {
        min + (max - min) * next()
    }
}

func jumpRopeSamples(
    jumps: Int,
    interval: TimeInterval = 0.42,
    jitter: TimeInterval = 0,
    amplitude: Double = 1.68,
    seed: UInt64 = 42
) -> [MotionSample] {
    var samples: [MotionSample] = []
    var timestamp: TimeInterval = 0
    var random = SeededRandom(seed: seed)

    for index in 0..<jumps {
        let timingJitter = jitter == 0 ? 0 : random.range(-jitter, jitter)
        let nextJump = Double(index) * interval + 1 + timingJitter
        while timestamp < nextJump {
            let noise = sin(timestamp * 23) * 0.025 + random.range(-0.015, 0.015)
            samples.append(MotionSample(timestamp: timestamp, accelerationMagnitude: 1.0 + noise))
            timestamp += 0.02
        }

        samples.append(MotionSample(timestamp: timestamp, accelerationMagnitude: amplitude + random.range(-0.04, 0.04)))
        timestamp += 0.02
        samples.append(MotionSample(timestamp: timestamp, accelerationMagnitude: 1.31 + random.range(-0.03, 0.03)))
        timestamp += 0.02
        samples.append(MotionSample(timestamp: timestamp, accelerationMagnitude: 1.03 + random.range(-0.02, 0.02)))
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

func armSwingSamples(duration: TimeInterval) -> [MotionSample] {
    stride(from: 0.0, to: duration, by: 0.02).map { timestamp in
        let swing = sin(timestamp * 2.8) * 0.18
        let secondary = sin(timestamp * 8.5) * 0.06
        return MotionSample(timestamp: timestamp, accelerationMagnitude: 1.0 + swing + secondary)
    }
}

func walkingSamples(duration: TimeInterval) -> [MotionSample] {
    stride(from: 0.0, to: duration, by: 0.02).map { timestamp in
        let step = max(0, sin(timestamp * 2.0 * .pi * 1.8)) * 0.24
        let noise = sin(timestamp * 17) * 0.04
        return MotionSample(timestamp: timestamp, accelerationMagnitude: 1.0 + step + noise)
    }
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

        if !assertEqual(countJumps(in: jumpRopeSamples(jumps: 45, interval: 0.32)), 45, "counts fast jump rope rhythm") {
            failures += 1
        }

        if !assertEqual(countJumps(in: jumpRopeSamples(jumps: 20, interval: 0.72)), 20, "counts slow jump rope rhythm") {
            failures += 1
        }

        if !assertWithin(
            countJumps(in: jumpRopeSamples(jumps: 60, interval: 0.42, jitter: 0.06, seed: 7)),
            60,
            tolerance: 1,
            "counts irregular jump rope rhythm"
        ) {
            failures += 1
        }

        if !assertEqual(countJumps(in: armSwingSamples(duration: 30)), 0, "ignores smooth arm swing pattern") {
            failures += 1
        }

        if !assertEqual(countJumps(in: walkingSamples(duration: 30)), 0, "ignores walking-like impulses") {
            failures += 1
        }

        for seed in 1...25 {
            let jumps = 80 + seed
            let counted = countJumps(
                in: jumpRopeSamples(
                    jumps: jumps,
                    interval: 0.38 + Double(seed % 5) * 0.025,
                    jitter: 0.045,
                    amplitude: 1.58,
                    seed: UInt64(seed)
                )
            )

            if !assertWithin(counted, jumps, tolerance: 1, "stress run \(seed)") {
                failures += 1
            }
        }

        if failures > 0 {
            exit(1)
        }

        print("Simulation complete")
    }
}
