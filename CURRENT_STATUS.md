# Current Status

Updated on: 2026-06-15

## Summary

The watchOS app is implemented and verified in simulator/local builds. The real Apple Watch install is blocked on the current corporate Mac by CoreDevice/Bonjour transport issues, not by app source code.

## Implemented

- Watch-only SwiftUI app in `AppleSeilspringzaehlerWatchApp/`.
- Xcode project: `AppleSeilspringzaehler.xcodeproj`.
- Start, pause, resume, and stop workflow.
- Saved local workout history.
- Accelerometer-based jump detection.
- Setup page with sensitivity calibration.
- Optional motion recording to CSV for real-world tuning.
- Local simulation tests for jump detection, workout state, and recording.
- Deployment target: watchOS 7.0 for Apple Watch SE compatibility.
- Team ID currently configured in the Xcode project: `KLH7J9Q4L1`.

## Verified

Passed on 2026-06-15:

```text
.build/jump-detector-simulation
.build/workout-view-model-simulation
.build/motion-recorder-simulation
```

Previously verified:

- watchOS Simulator build
- watchOS Simulator install/launch
- generic watchOS device build with `CODE_SIGNING_ALLOWED=NO`

## Known Device State On Corporate Mac

Xcode/CoreDevice can list the real devices:

```text
Apple Watch von Armen: available (paired)
iPhone von Armen Mnatsakanyan (2): connected
```

But the Mac cannot resolve the CoreDevice hostnames:

```text
AppleWatch-von-Armen.coredevice.local
iPhone-von-Armen-Mnatsakanyan-2.coredevice.local
```

Observed errors:

```text
Control channel connection timed out while in state preparing
Transport error
```

Likely cause: corporate security stack, VPN, firewall, Bonjour/mDNS filtering, or MDM restrictions.

## Recommended Next Step

Continue on a private Mac:

1. Clone/pull this repository.
2. Open `AppleSeilspringzaehler.xcodeproj`.
3. Sign in to Xcode with the private Apple ID.
4. Confirm `Signing & Capabilities`.
5. Connect iPhone, trust the Mac, unlock iPhone and Watch.
6. Enable Developer Mode on iPhone and Watch.
7. Keep Mac, iPhone, and Watch on a private WLAN without VPN/filtering.
8. Run on `Apple Watch von Armen`.

Then perform the calibration workflow from [docs/CALIBRATION.md](docs/CALIBRATION.md).
