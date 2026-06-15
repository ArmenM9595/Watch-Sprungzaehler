import Foundation

#if (os(watchOS) || os(iOS)) && canImport(CoreMotion)
import CoreMotion
#endif

@MainActor
final class JumpMotionManager: ObservableObject {
    @Published private(set) var isAvailable = false
    @Published private(set) var statusMessage = "Sensor bereit"

    private var detector = JumpDetector()
    private let recorder = MotionRecorder()
    private var recordsMotionSamples = false
    private var onJump: (() -> Void)?

    #if (os(watchOS) || os(iOS)) && canImport(CoreMotion)
    private let motionManager = CMMotionManager()
    #endif

    func start(
        configuration: JumpDetectorConfiguration,
        recordsMotionSamples: Bool,
        resetsRecording: Bool,
        onJump: @escaping () -> Void
    ) {
        self.onJump = onJump
        self.recordsMotionSamples = recordsMotionSamples
        detector = JumpDetector(configuration: configuration)
        detector.reset()
        if recordsMotionSamples && resetsRecording {
            recorder.start()
        } else if !recordsMotionSamples {
            recorder.reset()
        }

        #if (os(watchOS) || os(iOS)) && canImport(CoreMotion)
        guard motionManager.isAccelerometerAvailable else {
            isAvailable = false
            statusMessage = "Sensor nicht verfuegbar"
            return
        }

        isAvailable = true
        statusMessage = "Sensor aktiv"
        motionManager.accelerometerUpdateInterval = 1.0 / 50.0

        motionManager.startAccelerometerUpdates(to: .main) { [weak self] data, _ in
            guard let self, let data else { return }

            let acceleration = data.acceleration
            let magnitude = sqrt(
                acceleration.x * acceleration.x
                    + acceleration.y * acceleration.y
                    + acceleration.z * acceleration.z
            )

            let sample = MotionSample(
                timestamp: data.timestamp,
                accelerationMagnitude: magnitude
            )

            Task { @MainActor in
                let detectedJump = self.detector.process(sample)
                if self.recordsMotionSamples {
                    self.recorder.record(sample, detectedJump: detectedJump)
                }

                if detectedJump {
                    self.onJump?()
                }
            }
        }
        #else
        isAvailable = false
        statusMessage = "CoreMotion fehlt"
        #endif
    }

    func pause() {
        #if (os(watchOS) || os(iOS)) && canImport(CoreMotion)
        motionManager.stopAccelerometerUpdates()
        #endif

        detector.reset()
        onJump = nil
        statusMessage = "Sensor bereit"
    }

    func stop() -> String? {
        pause()
        defer {
            recordsMotionSamples = false
        }

        guard recordsMotionSamples else {
            recorder.reset()
            return nil
        }

        return recorder.finish()
    }
}
