# Testing

The project currently uses standalone Swift simulation programs instead of an XCTest target. This keeps the generated Xcode project simple while still validating the core logic.

## Jump Detector

Compile:

```sh
swiftc -module-cache-path .build/module-cache \
  AppleSeilspringzaehlerWatchApp/Sensors/JumpDetector.swift \
  Tests/JumpDetectorSimulation.swift \
  -o .build/jump-detector-simulation
```

Run:

```sh
.build/jump-detector-simulation
```

Coverage:

- regular jump rhythm
- idle sensor noise
- duplicate impulse suppression
- fast rhythm
- slow rhythm
- irregular rhythm
- smooth arm swing false-positive check
- walking-like impulse false-positive check
- 25 deterministic stress runs

## Workout View Model

Compile:

```sh
swiftc -module-cache-path .build/module-cache \
  AppleSeilspringzaehlerWatchApp/Models/JumpSession.swift \
  AppleSeilspringzaehlerWatchApp/Stores/WorkoutViewModel.swift \
  Tests/WorkoutViewModelSimulation.swift \
  -o .build/workout-view-model-simulation
```

Run:

```sh
.build/workout-view-model-simulation
```

Coverage:

- detected jumps are ignored while paused
- active duration excludes paused time

## Motion Recorder

Compile:

```sh
swiftc -module-cache-path .build/module-cache \
  AppleSeilspringzaehlerWatchApp/Sensors/JumpDetector.swift \
  AppleSeilspringzaehlerWatchApp/Sensors/MotionRecorder.swift \
  Tests/MotionRecorderSimulation.swift \
  -o .build/motion-recorder-simulation
```

Run:

```sh
.build/motion-recorder-simulation
```

Coverage:

- sample cap
- detected jump count in summary
- CSV file creation
- CSV header
- detected jump marker

## Xcode Builds

Simulator:

```sh
xcodebuild -project AppleSeilspringzaehler.xcodeproj \
  -scheme "AppleSeilspringzaehler Watch App" \
  -configuration Debug \
  -derivedDataPath .build/XcodeDerivedData \
  -destination 'platform=watchOS Simulator,name=Apple Watch Series 11 (42mm),OS=26.5' \
  CODE_SIGNING_ALLOWED=NO build
```

Generic device:

```sh
xcodebuild -project AppleSeilspringzaehler.xcodeproj \
  -scheme "AppleSeilspringzaehler Watch App" \
  -configuration Debug \
  -derivedDataPath .build/XcodeDerivedData \
  -destination 'generic/platform=watchOS' \
  CODE_SIGNING_ALLOWED=NO build
```

## Real-World Test Still Needed

Synthetic tests validate the algorithm shape, but they do not prove real jump-rope accuracy. The next required test is a real Watch recording with `Aufnahme` enabled, followed by threshold tuning from the CSV.
