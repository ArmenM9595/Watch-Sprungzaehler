import Foundation

struct RecordedMotionSample {
    let timestamp: TimeInterval
    let accelerationMagnitude: Double
    let detectedJump: Bool
}

final class MotionRecorder {
    private var samples: [RecordedMotionSample] = []
    private var startedAt: Date?
    private let maximumSamples: Int
    private let outputDirectory: URL?

    init(maximumSamples: Int = 18_000, outputDirectory: URL? = nil) {
        self.maximumSamples = maximumSamples
        self.outputDirectory = outputDirectory
    }

    func start() {
        samples.removeAll(keepingCapacity: true)
        startedAt = Date()
    }

    func record(_ sample: MotionSample, detectedJump: Bool) {
        guard samples.count < maximumSamples else { return }
        samples.append(
            RecordedMotionSample(
                timestamp: sample.timestamp,
                accelerationMagnitude: sample.accelerationMagnitude,
                detectedJump: detectedJump
            )
        )
    }

    func finish() -> String? {
        guard let startedAt, !samples.isEmpty else {
            reset()
            return nil
        }

        let formatter = ISO8601DateFormatter()
        let fileName = "motion-recording-\(formatter.string(from: startedAt)).csv"
            .replacingOccurrences(of: ":", with: "-")
        let directory = outputDirectory
            ?? FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first
        guard let fileURL = directory?.appendingPathComponent(fileName) else {
            reset()
            return nil
        }

        let firstTimestamp = samples.first?.timestamp ?? 0
        var csv = "relativeTime,accelerationMagnitude,detectedJump\n"
        for sample in samples {
            let relativeTime = sample.timestamp - firstTimestamp
            csv += String(
                format: "%.3f,%.4f,%d\n",
                relativeTime,
                sample.accelerationMagnitude,
                sample.detectedJump ? 1 : 0
            )
        }

        do {
            try csv.write(to: fileURL, atomically: true, encoding: .utf8)
            let duration = (samples.last?.timestamp ?? firstTimestamp) - firstTimestamp
            let jumpSamples = samples.filter { $0.detectedJump }.count
            let summary = "\(samples.count) Samples, \(jumpSamples) Treffer, \(Int(duration.rounded())) s, \(fileName)"
            reset()
            return summary
        } catch {
            reset()
            return nil
        }
    }

    func reset() {
        samples.removeAll(keepingCapacity: false)
        startedAt = nil
    }
}
