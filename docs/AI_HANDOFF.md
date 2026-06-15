# AI Handoff

Use this file to bring another AI assistant up to date quickly.

## Objective

Deliver a private Apple Watch jump rope counter app that can be installed on the user's own Apple Watch and later calibrated with real motion data.

## Current Repository

GitHub target:

```text
https://github.com/ArmenM9595/Watch-Sprungzaehler
```

Local branch:

```text
main
```

Important recent commit:

```text
c4f5eb5 Prepare watch app handoff for private Mac
```

## What Is Done

- Watch-only SwiftUI app.
- Start/pause/resume/stop workout workflow.
- Local workout history.
- CoreMotion accelerometer reading.
- Jump detection algorithm.
- Setup page for sensitivity.
- Optional motion recording to CSV.
- Simulation tests all pass.
- Team ID set in project: `KLH7J9Q4L1`.

## What Blocked On Corporate Mac

The app could not be installed on the real Apple Watch from the corporate Mac because CoreDevice remote pairing failed:

```text
Transport error
Control channel connection timed out while in state preparing
```

Diagnostics showed:

```text
xcrun devicectl list devices
```

listed the Watch as available, but:

```text
ping AppleWatch-von-Armen.coredevice.local
```

failed to resolve. This indicates Bonjour/mDNS/CoreDevice networking was blocked or broken on the corporate Mac/network.

## Recommended Continuation

On a private Mac/private WLAN:

1. Clone the GitHub repository.
2. Open `AppleSeilspringzaehler.xcodeproj`.
3. Sign into Xcode with the private Apple ID.
4. Confirm Signing & Capabilities.
5. Connect iPhone, unlock iPhone and Watch.
6. Ensure Developer Mode is active on both.
7. Run on Apple Watch.
8. Record real jump samples with `Aufnahme`.
9. Tune thresholds from CSV.

## Read Next

- `README.md`
- `CURRENT_STATUS.md`
- `docs/PROJECT_OVERVIEW.md`
- `docs/FEATURES.md`
- `docs/UI_AND_FLOWS.md`
- `docs/ARCHITECTURE.md`
- `docs/DATA_MODEL.md`
- `docs/INSTALL_ON_WATCH.md`
- `docs/TESTING.md`
- `docs/CALIBRATION.md`
- `docs/ROADMAP.md`
