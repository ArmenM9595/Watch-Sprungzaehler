# Roadmap

## Phase 1: Prototype

Status: mostly complete

- Build watch-only SwiftUI app.
- Implement start/pause/resume/stop.
- Implement local history.
- Implement accelerometer-based jump detector.
- Add sensitivity settings.
- Add motion recording.
- Add simulation tests.
- Document project for handoff.

## Phase 2: Real Device Install

Status: blocked on corporate Mac, continue on private Mac

Tasks:

- Clone repo on private Mac.
- Install from Xcode to Apple Watch.
- Confirm Developer Mode and signing.
- Verify app launches on real Watch.
- Run one short workout.
- Confirm history save.

## Phase 3: Calibration

Status: not started

Tasks:

- Record several real sessions with `Aufnahme`.
- Compare detected count to manual count.
- Tune thresholds.
- Add representative real-sample regression tests if possible.
- Decide default sensitivity.

## Phase 4: Workout Reliability

Status: not started

Tasks:

- Add watchOS workout session or extended runtime session.
- Keep sensor updates reliable while display sleeps.
- Consider HealthKit permission and workout saving.
- Add haptic feedback for start/stop/milestones.

## Phase 5: Product Polish

Status: not started

Tasks:

- Final app icon.
- Better empty states.
- Manual correction option.
- Clear calibration/export flow.
- Optional cadence and best-session stats.

## Phase 6: Distribution Decision

Status: open

Options:

- Private Xcode install: free, local, enough for personal use.
- TestFlight: convenient link, requires paid Apple Developer Program.
- App Store: public distribution, requires paid Apple Developer Program and review.

GitHub is for source-code/project handoff, not direct iPhone/watchOS installation.
