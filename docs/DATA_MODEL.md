# Data Model

## JumpSession

Represents one completed workout.

Fields:

```text
id: UUID
startedAt: Date
endedAt: Date
activeDuration: TimeInterval
jumpCount: Int
```

Derived value:

```text
jumpsPerMinute = jumpCount / activeDuration * 60
```

Storage:

- Encoded as JSON
- Stored in `UserDefaults`
- Managed by `SessionStore`

## MotionSample

Represents one processed accelerometer sample.

Fields:

```text
timestamp: TimeInterval
accelerationMagnitude: Double
```

Source:

- CoreMotion accelerometer x/y/z
- magnitude = `sqrt(x*x + y*y + z*z)`

## JumpDetectorConfiguration

Controls impulse detection.

Fields:

```text
highPassSmoothing: Double
triggerThreshold: Double
releaseThreshold: Double
minimumJumpInterval: TimeInterval
```

Sensitivity mapping lives in `CalibrationSettings`.

## RecordedMotionSample

Represents one row in a calibration recording.

Fields:

```text
timestamp: TimeInterval
accelerationMagnitude: Double
detectedJump: Bool
```

CSV output:

```text
relativeTime,accelerationMagnitude,detectedJump
```

## Persistence Overview

```mermaid
flowchart TD
    A["Completed Workout"] --> B["JumpSession"]
    B --> C["SessionStore"]
    C --> D["UserDefaults JSON"]

    E["Setup Slider/Toggle"] --> F["CalibrationSettings"]
    F --> G["UserDefaults scalar values"]

    H["Motion Samples"] --> I["MotionRecorder"]
    I --> J["CSV in app documents container"]
```
