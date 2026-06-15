import SwiftUI

struct SettingsView: View {
    @ObservedObject var settings: CalibrationSettings

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Setup")
                        .font(.headline)

                    Text(settings.sensitivityLabel)
                        .font(.caption)
                        .foregroundColor(.gray)
                }

                Slider(value: $settings.sensitivity, in: 1...5, step: 1)
                    .accentColor(.green)
                    .accessibilityLabel("Empfindlichkeit")

                Toggle(isOn: $settings.recordsMotionSamples) {
                    Text("Aufnahme")
                        .font(.caption)
                }

                VStack(alignment: .leading, spacing: 3) {
                    Text("Letzte Daten")
                        .font(.caption2)
                        .foregroundColor(.gray)
                    Text(settings.lastRecordingSummary)
                        .font(.caption2)
                        .lineLimit(2)
                        .minimumScaleFactor(0.75)
                }
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
        }
    }
}
