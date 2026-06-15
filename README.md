# Apple Seilspringzaehler

Private watchOS SwiftUI app for counting jump rope workouts on Apple Watch.

## Current scope

- Clean Apple-Watch-first SwiftUI frontend
- Start, pause, resume, and stop controls
- Live jump detection using Apple Watch accelerometer data
- Sensitivity calibration page for adjusting the detector on-device
- Optional motion-sample recording for later algorithm tuning
- Local workout history using `UserDefaults`
- Saved sessions with date, duration, and jump count
- Generated Xcode project: `AppleSeilspringzaehler.xcodeproj`
- Placeholder App Icon set for local development builds

## Local verification

The source has been checked locally with:

```sh
swiftc -module-cache-path .build/module-cache -typecheck \
  AppleSeilspringzaehlerWatchApp/AppleSeilspringzaehlerWatchApp.swift \
  AppleSeilspringzaehlerWatchApp/Models/JumpSession.swift \
  AppleSeilspringzaehlerWatchApp/Stores/SessionStore.swift \
  AppleSeilspringzaehlerWatchApp/Stores/WorkoutViewModel.swift \
  AppleSeilspringzaehlerWatchApp/Utilities/DisplayFormatters.swift \
  AppleSeilspringzaehlerWatchApp/Sensors/JumpDetector.swift \
  AppleSeilspringzaehlerWatchApp/Sensors/JumpMotionManager.swift \
  AppleSeilspringzaehlerWatchApp/Views/ContentView.swift \
  AppleSeilspringzaehlerWatchApp/Views/WorkoutView.swift \
  AppleSeilspringzaehlerWatchApp/Views/HistoryView.swift \
  AppleSeilspringzaehlerWatchApp/Views/SessionRow.swift
```

Simulation tests:

```sh
swiftc -module-cache-path .build/module-cache \
  AppleSeilspringzaehlerWatchApp/Sensors/JumpDetector.swift \
  Tests/JumpDetectorSimulation.swift \
  -o .build/jump-detector-simulation

.build/jump-detector-simulation

swiftc -module-cache-path .build/module-cache \
  AppleSeilspringzaehlerWatchApp/Models/JumpSession.swift \
  AppleSeilspringzaehlerWatchApp/Stores/WorkoutViewModel.swift \
  Tests/WorkoutViewModelSimulation.swift \
  -o .build/workout-view-model-simulation

.build/workout-view-model-simulation

swiftc -module-cache-path .build/module-cache \
  AppleSeilspringzaehlerWatchApp/Sensors/JumpDetector.swift \
  AppleSeilspringzaehlerWatchApp/Sensors/MotionRecorder.swift \
  Tests/MotionRecorderSimulation.swift \
  -o .build/motion-recorder-simulation

.build/motion-recorder-simulation
```

## Install on Apple Watch for private use

1. Install Xcode from the Mac App Store.
2. Open `AppleSeilspringzaehler.xcodeproj`.
3. In Signing & Capabilities, select your personal team.
4. Connect your iPhone and make sure your Apple Watch is paired and unlocked.
5. Enable Developer Mode if Xcode asks for it.
6. Select your paired Apple Watch as the run destination.
7. Press Run.

## Motion recording for calibration

On the Watch, swipe to the Setup page and enable `Aufnahme`. After a workout is stopped, the app stores a CSV in its documents container with:

```text
relativeTime,accelerationMagnitude,detectedJump
```

Those recordings can be pulled from the simulator or Xcode device container and used to tune the thresholds.

For private use without the paid Apple Developer Program, installation is done from Xcode to your own device. Downloading through TestFlight, the App Store, or a shareable iPhone link requires Apple's paid Developer Program.

## Next step

Create/open the Xcode watchOS project and run on a paired Apple Watch for real-world calibration.
