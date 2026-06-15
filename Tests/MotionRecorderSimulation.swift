import Foundation

func assertTrue(_ condition: Bool, _ message: String) {
    if condition {
        print("PASS: \(message)")
    } else {
        print("FAIL: \(message)")
        exit(1)
    }
}

@main
struct MotionRecorderSimulation {
    static func main() {
        let outputDirectory = URL(fileURLWithPath: ".build/recording-tests", isDirectory: true)
        try? FileManager.default.createDirectory(
            at: outputDirectory,
            withIntermediateDirectories: true
        )

        let recorder = MotionRecorder(maximumSamples: 10, outputDirectory: outputDirectory)
        recorder.start()

        for index in 0..<12 {
            recorder.record(
                MotionSample(
                    timestamp: Double(index) * 0.02,
                    accelerationMagnitude: index == 4 ? 1.65 : 1.0
                ),
                detectedJump: index == 4
            )
        }

        guard let summary = recorder.finish() else {
            print("FAIL: stores recording summary")
            exit(1)
        }

        assertTrue(summary.contains("10 Samples"), "caps recording at configured maximum")
        assertTrue(summary.contains("1 Treffer"), "stores detected jump count")

        let files = (try? FileManager.default.contentsOfDirectory(
            at: outputDirectory,
            includingPropertiesForKeys: nil
        )) ?? []
        assertTrue(files.contains { $0.pathExtension == "csv" }, "writes CSV recording")

        guard let csvURL = files.first(where: { $0.pathExtension == "csv" }),
              let csv = try? String(contentsOf: csvURL, encoding: .utf8) else {
            print("FAIL: reads CSV recording")
            exit(1)
        }

        assertTrue(csv.contains("relativeTime,accelerationMagnitude,detectedJump"), "writes CSV header")
        assertTrue(csv.contains(",1\n"), "marks detected jump in CSV")
        print("Motion recorder simulation complete")
    }
}
