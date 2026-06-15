# Handoff fuer privaten Mac

## Projekt

Private watchOS-App zum Zaehlen von Seilspruengen ueber Apple-Watch-Bewegungssensoren.

## Aktueller Stand

- Watch-only SwiftUI-App ist angelegt.
- Start, Pause, Fortsetzen, Stop und Historie sind eingebaut.
- Bewegungszaehler nutzt Accelerometer-Daten.
- Setup-Seite ist eingebaut:
  - Sensitivitaet
  - optionale Bewegungsaufnahme
- Bewegungsaufnahme schreibt CSV-Dateien in den App-Container.
- Team-ID ist im Xcode-Projekt gesetzt: `KLH7J9Q4L1`.
- watchOS Simulator Build funktioniert.
- Generischer watchOS Build funktioniert.

## Aktueller Blocker auf Firmen-Mac

Der Firmen-Mac kann die CoreDevice-/Bonjour-Hostnames der echten Geraete nicht aufloesen:

```text
AppleWatch-von-Armen.coredevice.local
iPhone-von-Armen-Mnatsakanyan-2.coredevice.local
```

Xcode sieht die Watch, aber der Remote-Pairing-Control-Channel timed out. Wahrscheinlich blockieren Firmen-VPN, Firewall, Netzwerkfilter, Jamf, Defender, GlobalProtect oder eine aehnliche Security-Komponente mDNS/Bonjour.

## Weiter auf privatem Mac

1. Xcode installieren.
2. Repository klonen.
3. `AppleSeilspringzaehler.xcodeproj` oeffnen.
4. In Xcode mit privater Apple-ID anmelden.
5. `Signing & Capabilities` pruefen:
   - `Automatically manage signing`
   - `Team: Armen Mnatsakanyan (Personal Team)`
6. iPhone per Kabel anschliessen und vertrauen.
7. iPhone und Apple Watch entsperren.
8. Developer Mode auf iPhone und Watch aktivieren.
9. Mac, iPhone und Watch im selben privaten WLAN lassen.
10. Als Ziel `Apple Watch von Armen` waehlen und Run druecken.

## Tests

Lokale Simulationen:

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

Xcode Build:

```sh
xcodebuild -project AppleSeilspringzaehler.xcodeproj \
  -scheme "AppleSeilspringzaehler Watch App" \
  -configuration Debug \
  -destination 'generic/platform=watchOS' \
  build
```

## Codex-Kontext

Wenn Codex auf dem privaten Mac nicht automatisch diesen Thread sieht, dieses Repository oeffnen und Codex bitten:

```text
Lies README.md, CURRENT_STATUS.md, HANDOFF_PRIVATE_MAC.md und docs/AI_HANDOFF.md und mach mit der Apple-Watch-Installation weiter.
```

Weitere wichtige Dateien:

- `docs/PROJECT_OVERVIEW.md`
- `docs/FEATURES.md`
- `docs/UI_AND_FLOWS.md`
- `docs/ARCHITECTURE.md`
- `docs/DATA_MODEL.md`
- `docs/INSTALL_ON_WATCH.md`
- `docs/TESTING.md`
- `docs/CALIBRATION.md`
- `docs/ROADMAP.md`
- `docs/GITHUB_PUSH.md`
