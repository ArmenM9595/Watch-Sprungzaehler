import SwiftUI

struct WorkoutView: View {
    @ObservedObject var workout: WorkoutViewModel
    @ObservedObject var settings: CalibrationSettings
    @StateObject private var motionManager = JumpMotionManager()

    let onFinish: (JumpSession) -> Void

    var body: some View {
        VStack(spacing: 10) {
            VStack(spacing: 2) {
                Text(statusText)
                    .font(.caption2)
                    .foregroundColor(.gray)
                    .textCase(.uppercase)

                Text("\(workout.jumpCount)")
                    .font(.system(size: 54, weight: .semibold, design: .rounded))
                    .minimumScaleFactor(0.5)

                Text("Spruenge")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            .frame(maxWidth: .infinity)

            Text(DisplayFormatters.duration(workout.elapsedTime))
                .font(.system(.title3, design: .rounded).weight(.medium))
                .foregroundColor(.gray)

            Text(motionManager.statusMessage)
                .font(.caption2)
                .foregroundColor(.gray)
                .lineLimit(1)
                .minimumScaleFactor(0.75)

            controls
        }
        .padding(.horizontal, 8)
    }

    @ViewBuilder
    private var controls: some View {
        switch workout.state {
        case .idle:
            Button {
                workout.start()
                motionManager.start(
                    configuration: settings.detectorConfiguration,
                    recordsMotionSamples: settings.recordsMotionSamples,
                    resetsRecording: true
                ) {
                    workout.recordDetectedJump()
                }
            } label: {
                Label("Start", systemImage: "play.fill")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(DefaultButtonStyle())
            .accentColor(.green)

        case .running:
            HStack(spacing: 8) {
                Button {
                    workout.pause()
                    motionManager.pause()
                } label: {
                    Image(systemName: "pause.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(DefaultButtonStyle())
                .accentColor(.yellow)
                .accessibilityLabel("Pausieren")

                Button {
                    finishWorkout()
                } label: {
                    Image(systemName: "stop.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(DefaultButtonStyle())
                .accentColor(.red)
                .accessibilityLabel("Stoppen")
            }

        case .paused:
            HStack(spacing: 8) {
                Button {
                    workout.resume()
                    motionManager.start(
                        configuration: settings.detectorConfiguration,
                        recordsMotionSamples: settings.recordsMotionSamples,
                        resetsRecording: false
                    ) {
                        workout.recordDetectedJump()
                    }
                } label: {
                    Image(systemName: "play.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(DefaultButtonStyle())
                .accentColor(.green)
                .accessibilityLabel("Fortsetzen")

                Button {
                    finishWorkout()
                } label: {
                    Image(systemName: "stop.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(DefaultButtonStyle())
                .accentColor(.red)
                .accessibilityLabel("Stoppen")
            }
        }
    }

    private var statusText: String {
        switch workout.state {
        case .idle:
            "Bereit"
        case .running:
            "Aktiv"
        case .paused:
            "Pause"
        }
    }

    private func finishWorkout() {
        if let recordingSummary = motionManager.stop() {
            settings.updateLastRecordingSummary(recordingSummary)
        }
        guard let session = workout.stop() else { return }
        onFinish(session)
    }
}
