# Feature Catalog

## F-001 Workout Start

User can start a new workout from the main Watch screen.

Current behavior:

- Resets jump count to `0`.
- Resets elapsed time to `00:00`.
- Starts active timer.
- Starts accelerometer updates.
- Applies current sensitivity settings.
- Starts motion recording if enabled.

Primary files:

- `Views/WorkoutView.swift`
- `Stores/WorkoutViewModel.swift`
- `Sensors/JumpMotionManager.swift`

## F-002 Live Jump Counting

User sees a live jump count during the workout.

Current behavior:

- Accelerometer x/y/z values are converted to magnitude.
- `JumpDetector` detects acceleration impulses.
- Detected jumps increment the live count only while workout state is `running`.

Primary files:

- `Sensors/JumpDetector.swift`
- `Sensors/JumpMotionManager.swift`
- `Stores/WorkoutViewModel.swift`

## F-003 Pause And Resume

User can pause and resume an active workout.

Current behavior:

- Pause stops sensor updates and active timer accumulation.
- Resume restarts sensor updates.
- Paused time is excluded from active duration.
- Motion recording is preserved through pause/resume.

Primary files:

- `Stores/WorkoutViewModel.swift`
- `Views/WorkoutView.swift`

## F-004 Stop And Save

User can stop a workout.

Current behavior:

- Sensor updates stop.
- Workout is converted to `JumpSession`.
- Session is saved if there are jumps or at least one second elapsed.
- App returns to idle state.
- Motion CSV is written if recording was enabled.

Primary files:

- `Stores/WorkoutViewModel.swift`
- `Stores/SessionStore.swift`
- `Sensors/MotionRecorder.swift`

## F-005 Workout History

User can view previously stopped sessions.

Current behavior:

- Sessions are stored locally via `UserDefaults`.
- History screen shows date, duration, jumps, and average jumps per minute.

Primary files:

- `Views/HistoryView.swift`
- `Views/SessionRow.swift`
- `Stores/SessionStore.swift`
- `Models/JumpSession.swift`

## F-006 Sensitivity Calibration

User can adjust detector sensitivity on the Watch.

Current behavior:

- Setup screen has a slider from 1 to 5.
- Labels map to `Ruhig`, `Niedrig`, `Normal`, `Hoch`, `Sehr hoch`.
- Sensitivity maps to detector thresholds.
- Setting persists via `UserDefaults`.

Primary file:

- `Stores/CalibrationSettings.swift`

## F-007 Motion Recording

User can enable motion sample recording for calibration.

Current behavior:

- Setup screen has `Aufnahme` toggle.
- If enabled, workout samples are stored in memory.
- On stop, samples are written to CSV in app documents.
- Summary is shown on Setup screen.

Primary files:

- `Sensors/MotionRecorder.swift`
- `Sensors/JumpMotionManager.swift`
- `Views/SettingsView.swift`

## F-008 Local-Only Privacy

Data stays on the device.

Current behavior:

- Workout history stored locally.
- Motion CSV stored locally.
- No network calls.
- No account system.
- No third-party analytics.

## Future Features

- watchOS workout session / extended runtime session
- HealthKit workout saving
- CSV export UX
- Manual correction of jump count
- Better calibration assistant
- Real-time cadence
- Goal mode
- Haptic milestones
- App icon finalization
