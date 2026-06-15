# Architecture

## App Shape

The app is a watch-only SwiftUI application. It has three user-facing pages in a watchOS `TabView`:

- `WorkoutView`: current workout, live jump count, timer, sensor status, controls
- `HistoryView`: locally stored completed sessions
- `SettingsView`: sensitivity and optional motion recording

`ContentView` owns the shared state objects and wires the pages together.

## Main Components

### Workout State

`WorkoutViewModel` owns workout lifecycle state:

- `idle`
- `running`
- `paused`

It tracks active elapsed time, jump count, pause/resume behavior, and produces a `JumpSession` when a workout is stopped.

### Persistence

`SessionStore` stores completed `JumpSession` values locally using `UserDefaults`.

`CalibrationSettings` stores:

- sensitivity value
- whether motion recording is enabled
- summary of the last recording

### Motion Pipeline

`JumpMotionManager` bridges CoreMotion to the detector:

1. Starts accelerometer updates at 50 Hz.
2. Calculates acceleration magnitude from x/y/z.
3. Wraps it in `MotionSample`.
4. Passes it to `JumpDetector`.
5. Emits `recordDetectedJump()` on detected jumps.
6. Optionally forwards samples to `MotionRecorder`.

### Jump Detection

`JumpDetector` maintains a smoothed baseline and detects positive acceleration impulses above a configurable threshold. It also uses:

- release threshold to avoid repeated counts while still above trigger
- minimum interval to suppress duplicate impulses from one jump

The detector is intentionally simple and testable. Real-world calibration should be driven by CSV recordings from the Watch.

### Motion Recording

`MotionRecorder` stores bounded in-memory samples during a workout and writes a CSV on stop:

```text
relativeTime,accelerationMagnitude,detectedJump
```

Recordings are intended for developer analysis, not as a permanent user-facing feature.

## Current Technical Limitation

The app currently depends on foreground accelerometer updates. For production-quality long workouts, add a watchOS workout session or extended runtime session so the system allows reliable sensor processing while the display sleeps or the app is backgrounded.
