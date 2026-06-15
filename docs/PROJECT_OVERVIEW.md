# Project Overview

## Product Vision

Watch Sprungzaehler is a private Apple Watch app for counting jump rope workouts automatically from wrist motion. The app should feel simple enough to use during training, while still giving the developer enough diagnostic data to improve jump detection from real motion recordings.

## Problem

Manual jump counting is annoying during jump rope workouts. A dedicated Watch app can use accelerometer patterns to estimate jumps, show live progress, and store completed sessions.

## Target User

Primary user:

- Private owner of the Apple Watch
- Wants quick start/stop workout counting
- Wants local history
- Accepts developer-style calibration while the app is still being tuned

Secondary users:

- Future developer/team member
- Future AI assistant continuing development
- Tester collecting real motion recordings

## Product Goals

- Count jump rope repetitions on Apple Watch.
- Keep the UI clean, readable, and watch-friendly.
- Support start, pause, resume, and stop.
- Store completed workouts locally.
- Allow sensitivity adjustment without rebuilding the app.
- Record motion data for later analysis and detector tuning.

## Non-Goals For Current Prototype

- App Store distribution
- TestFlight distribution
- Cloud sync
- HealthKit integration
- Apple Fitness workout ring integration
- Social sharing
- Multi-user accounts
- Production-grade analytics

## Current Prototype Status

The app is implemented and simulator-tested. It has not yet been installed and calibrated on the real Watch because the corporate Mac blocks or breaks CoreDevice/Bonjour communication with the Apple Watch.

Continuation should happen on a private Mac/private WLAN.

## Success Criteria

Prototype success:

- App installs on the user's Apple Watch from Xcode.
- User can start, pause, resume, and stop a workout.
- Workout history is stored locally.
- Real motion CSV can be recorded and retrieved.

Calibration success:

- Count is within roughly 3-5 percent of manually counted jumps in short real workouts.
- Normal walking and smooth arm swings do not create obvious false positives.
- No obvious double-counting within one jump.

Production-readiness success:

- Uses watchOS workout or extended runtime session for reliable sensor updates.
- Real-world sessions remain stable when display sleeps.
- Detector is tuned against several real recordings.
