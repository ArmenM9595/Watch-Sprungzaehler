# UI And Flows

## Navigation

The Watch app uses a page-style `TabView`.

```mermaid
flowchart LR
    Workout["Workout Screen"] --> History["History Screen"]
    History --> Setup["Setup Screen"]
    Setup --> Workout
```

## Screen 1: Workout

Purpose:

- Primary training screen.
- Optimized for quick glance and large tap targets.

Idle state:

```text
Status: BEREIT
Jump count: 0
Label: Spruenge
Timer: 00:00
Sensor: Sensor bereit
Primary action: Start
```

Running state:

```text
Status: AKTIV
Jump count: live count
Timer: active workout duration
Actions: Pause, Stop
```

Paused state:

```text
Status: PAUSE
Jump count: frozen count
Timer: accumulated active duration
Actions: Resume, Stop
```

Visual style:

- Black watchOS background
- Large centered jump count
- Muted secondary labels
- Large rounded controls using system symbols
- Minimal text, no instructional clutter

## Screen 2: History

Purpose:

- Review completed workouts.

Content:

- Empty state when no sessions exist.
- List of saved sessions.
- Each row shows:
  - date/time
  - duration
  - jump count
  - jumps per minute

## Screen 3: Setup

Purpose:

- Calibration and developer diagnostics.

Controls:

- Sensitivity slider
- Sensitivity label
- Motion recording toggle
- Last recording summary

## Workout State Flow

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Running: Start
    Running --> Paused: Pause
    Paused --> Running: Resume
    Running --> Idle: Stop and Save
    Paused --> Idle: Stop and Save
```

## Motion Processing Flow

```mermaid
flowchart TD
    A["CoreMotion accelerometer update"] --> B["Calculate magnitude from x/y/z"]
    B --> C["Create MotionSample"]
    C --> D["JumpDetector.process"]
    D --> E{"Detected jump?"}
    E -->|Yes| F["WorkoutViewModel.recordDetectedJump"]
    E -->|No| G["No count"]
    C --> H{"Recording enabled?"}
    H -->|Yes| I["MotionRecorder.record"]
    H -->|No| J["Skip recording"]
```

## Save Flow

```mermaid
flowchart TD
    A["User taps Stop"] --> B["Stop accelerometer updates"]
    B --> C["Finish optional motion recording"]
    C --> D["WorkoutViewModel.stop"]
    D --> E{"Can save?"}
    E -->|Yes| F["Create JumpSession"]
    F --> G["SessionStore.add"]
    E -->|No| H["Discard empty session"]
    G --> I["Return to Idle"]
    H --> I
```

## Expected Watch Interaction

Primary workout use:

1. Open app.
2. Tap Start.
3. Jump rope.
4. Tap Pause if needed.
5. Tap Stop.
6. Review history later.

Calibration use:

1. Swipe to Setup.
2. Enable `Aufnahme`.
3. Start workout.
4. Record 30-60 seconds.
5. Stop workout.
6. Pull CSV and tune detector.
