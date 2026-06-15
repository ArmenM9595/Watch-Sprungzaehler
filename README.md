# Watch Sprungzaehler

Private watchOS SwiftUI app for counting jump rope workouts on Apple Watch.

The app is intentionally small and Apple-Watch-first: one main workout screen, a local history page, and a setup page for calibration and motion recording.

## Features

- Watch-only SwiftUI app
- Start, pause, resume, and stop controls
- Live jump detection from accelerometer magnitude
- Local workout history with date, duration, and jump count
- Sensitivity calibration on the Watch
- Optional motion sample recording for later detector tuning
- CSV recordings with `relativeTime`, `accelerationMagnitude`, and `detectedJump`
- Local simulation tests for detector, workout state, and recording behavior

## Repository Map

```text
AppleSeilspringzaehler.xcodeproj/        Xcode project
AppleSeilspringzaehlerWatchApp/          watchOS app source
  Models/                                Stored domain models
  Sensors/                               CoreMotion, jump detection, recording
  Stores/                                App state and persistence
  Utilities/                             Formatting helpers
  Views/                                 SwiftUI screens/components
Tests/                                   Standalone Swift simulation tests
Tools/                                   Development utilities
docs/                                    Architecture, setup, tests, handoff
CURRENT_STATUS.md                        Current verified state and blockers
HANDOFF_PRIVATE_MAC.md                   Handoff notes for continuing elsewhere
```

## Start Here

For a new developer or AI assistant:

1. Read [CURRENT_STATUS.md](CURRENT_STATUS.md).
2. Read [docs/PROJECT_OVERVIEW.md](docs/PROJECT_OVERVIEW.md).
3. Read [docs/FEATURES.md](docs/FEATURES.md).
4. Read [docs/UI_AND_FLOWS.md](docs/UI_AND_FLOWS.md).
5. Read [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).
6. Read [docs/INSTALL_ON_WATCH.md](docs/INSTALL_ON_WATCH.md).
7. Run the tests from [docs/TESTING.md](docs/TESTING.md).

## Documentation

- [Project Overview](docs/PROJECT_OVERVIEW.md): product vision, users, goals, success criteria
- [Feature Catalog](docs/FEATURES.md): implemented functions and future features
- [UI And Flows](docs/UI_AND_FLOWS.md): screens, states, Mermaid flow diagrams
- [Architecture](docs/ARCHITECTURE.md): components and motion pipeline
- [Data Model](docs/DATA_MODEL.md): session, motion sample, recording data structures
- [Installation](docs/INSTALL_ON_WATCH.md): Xcode and Apple Watch setup
- [Testing](docs/TESTING.md): simulation and build commands
- [Calibration](docs/CALIBRATION.md): real-motion tuning workflow
- [Roadmap](docs/ROADMAP.md): next phases
- [AI Handoff](docs/AI_HANDOFF.md): compact context for another AI assistant
- [GitHub Push](docs/GITHUB_PUSH.md): repository push notes

## Local Verification

Run the standalone simulations:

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

Run a generic watchOS build:

```sh
xcodebuild -project AppleSeilspringzaehler.xcodeproj \
  -scheme "AppleSeilspringzaehler Watch App" \
  -configuration Debug \
  -destination 'generic/platform=watchOS' \
  CODE_SIGNING_ALLOWED=NO build
```

## Installing On A Watch

See [docs/INSTALL_ON_WATCH.md](docs/INSTALL_ON_WATCH.md).

For private use without a paid Apple Developer Program membership, installation is done from Xcode onto the owner device. A public download link, TestFlight, or App Store distribution requires Apple's paid Developer Program.

## Calibration Workflow

1. Install and run the app on Apple Watch.
2. Swipe to the Setup page.
3. Enable `Aufnahme`.
4. Complete a short real jump rope workout.
5. Stop the workout.
6. Pull the generated CSV from the app container.
7. Tune thresholds in `JumpDetectorConfiguration`.

## Current Limitation

The app currently uses foreground CoreMotion updates. For long real-world workouts, add a proper watchOS workout or extended runtime session so watchOS keeps sensor collection active more reliably.
