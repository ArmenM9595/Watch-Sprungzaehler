import Foundation

@MainActor
final class CalibrationSettings: ObservableObject {
    @Published var sensitivity: Double {
        didSet {
            sensitivity = min(max(sensitivity, 1), 5)
            defaults.set(sensitivity, forKey: Keys.sensitivity)
        }
    }

    @Published var recordsMotionSamples: Bool {
        didSet {
            defaults.set(recordsMotionSamples, forKey: Keys.recordsMotionSamples)
        }
    }

    @Published private(set) var lastRecordingSummary: String {
        didSet {
            defaults.set(lastRecordingSummary, forKey: Keys.lastRecordingSummary)
        }
    }

    private let defaults: UserDefaults

    private enum Keys {
        static let sensitivity = "calibration.sensitivity"
        static let recordsMotionSamples = "calibration.recordsMotionSamples"
        static let lastRecordingSummary = "calibration.lastRecordingSummary"
    }

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        let storedSensitivity = defaults.object(forKey: Keys.sensitivity) as? Double ?? 3
        sensitivity = min(max(storedSensitivity, 1), 5)
        recordsMotionSamples = defaults.bool(forKey: Keys.recordsMotionSamples)
        lastRecordingSummary = defaults.string(forKey: Keys.lastRecordingSummary) ?? "Noch keine Aufnahme"
    }

    var detectorConfiguration: JumpDetectorConfiguration {
        let normalized = (sensitivity - 1) / 4
        return JumpDetectorConfiguration(
            highPassSmoothing: 0.88,
            triggerThreshold: 0.52 - normalized * 0.2,
            releaseThreshold: 0.2 - normalized * 0.04,
            minimumJumpInterval: 0.22
        )
    }

    var sensitivityLabel: String {
        switch Int(sensitivity.rounded()) {
        case 1:
            return "Ruhig"
        case 2:
            return "Niedrig"
        case 3:
            return "Normal"
        case 4:
            return "Hoch"
        default:
            return "Sehr hoch"
        }
    }

    func updateLastRecordingSummary(_ summary: String) {
        lastRecordingSummary = summary
    }
}
