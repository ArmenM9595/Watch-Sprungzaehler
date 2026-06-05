# Current Status

Paused on: 2026-06-05

## What works

- Native SwiftUI watchOS app exists in `AppleSeilspringzaehlerWatchApp/`.
- Xcode project exists: `AppleSeilspringzaehler.xcodeproj`.
- App builds successfully for watchOS with `CODE_SIGNING_ALLOWED=NO`.
- App builds, installs, and launches successfully in the watchOS Simulator.
- App is marked as Watch-only via `WKWatchOnly = YES`.
- Deployment target was lowered to watchOS 7.0 for the detected Apple Watch SE.
- Jump detection logic is implemented and covered by local simulation tests.
- Workout start, pause, resume, stop, and local history are implemented.

## Last verified commands

```sh
xcodebuild -project AppleSeilspringzaehler.xcodeproj \
  -scheme "AppleSeilspringzaehler Watch App" \
  -configuration Debug \
  -derivedDataPath .build/XcodeDerivedData \
  -destination 'generic/platform=watchOS' \
  CODE_SIGNING_ALLOWED=NO build
```

Result: `BUILD SUCCEEDED`

Simulator install and launch also succeeded for:

```text
de.armen.private.Seilspringzaehler.watchapp
```

## Real device state

Detected devices:

- iPhone: `iPhone von Armen Mnatsakanyan (2)`
- Watch: `Apple Watch von Armen`

The Watch is visible to CoreDevice, but Xcode cannot install yet because signing is not configured.

## Current blocker

Xcode signing is missing:

```text
Signing for "AppleSeilspringzaehler Watch App" requires a development team.
0 valid identities found
```

## Next step

In Xcode:

1. Open `Xcode > Settings > Accounts`.
2. Add the private Apple ID.
3. Open target `AppleSeilspringzaehler Watch App`.
4. Go to `Signing & Capabilities`.
5. Select the Personal Team.
6. Let Xcode create a development certificate/profile if prompted.

After that, retry the signed build/install on the real Watch.
