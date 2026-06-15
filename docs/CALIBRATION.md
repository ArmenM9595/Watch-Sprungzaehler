# Calibration

## Goal

Tune `JumpDetectorConfiguration` using real Apple Watch acceleration samples from actual jump rope sessions.

## Record Real Motion

1. Install the app on Apple Watch.
2. Open the app.
3. Swipe to Setup.
4. Enable `Aufnahme`.
5. Set sensitivity to `Normal`.
6. Start a workout.
7. Jump rope for 30-60 seconds.
8. Stop the workout.
9. Pull the CSV from the app documents container.

CSV columns:

```text
relativeTime,accelerationMagnitude,detectedJump
```

## Analyze

Look for:

- typical peak magnitude during true jumps
- baseline drift
- duplicate peaks within one jump
- arm swings that should not count
- walking or non-jump movement that should not count

## Tune

Primary tuning file:

```text
AppleSeilspringzaehlerWatchApp/Stores/CalibrationSettings.swift
```

This maps user-facing sensitivity to detector thresholds.

Detector implementation:

```text
AppleSeilspringzaehlerWatchApp/Sensors/JumpDetector.swift
```

Useful parameters:

- `triggerThreshold`: lower means more sensitive
- `releaseThreshold`: controls when detector is ready for the next impulse
- `minimumJumpInterval`: prevents duplicate counts
- `highPassSmoothing`: controls baseline adaptation speed

## Acceptance Criteria

For a real workout sample:

- Count should be within roughly 3-5 percent of manual count.
- No obvious double counting on landing/rope impact.
- No counting while walking normally.
- No counting on smooth arm swings.

Adjust criteria after several real sessions.
