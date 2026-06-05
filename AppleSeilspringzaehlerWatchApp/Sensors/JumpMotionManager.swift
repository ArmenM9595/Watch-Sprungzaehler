import Foundation

#if (os(watchOS) || os(iOS)) && canImport(CoreMotion)
import CoreMotion
#endif

@MainActor
final class JumpMotionManager: ObservableObject {
    @Published private(set) var isAvailable = false
    @Published private(set) var statusMessage = "Sensor bereit"

    private let detector = JumpDetector()
    private var onJump: (() -> Void)?

    #if (os(watchOS) || os(iOS)) && canImport(CoreMotion)
    private let motionManager = CMMotionManager()
    #endif

    func start(onJump: @escaping () -> Void) {
        self.onJump = onJump
        detector.reset()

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
                if self.detector.process(sample) {
                    self.onJump?()
                }
            }
        }
        #else
        isAvailable = false
        statusMessage = "CoreMotion fehlt"
        #endif
    }

    func stop() {
        #if (os(watchOS) || os(iOS)) && canImport(CoreMotion)
        motionManager.stopAccelerometerUpdates()
        #endif

        detector.reset()
        onJump = nil
        statusMessage = "Sensor bereit"
    }
}
