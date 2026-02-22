# Research Summary: Recovery HR Watch App

## Stack

Use a watch-first native stack: Swift + SwiftUI + HealthKit (`HKWorkoutSession` / live builder) + local persistence (SwiftData/Core Data fallback). This best supports reliable, guided, on-watch HR capture.

## Table Stakes

- One-tap session start on watch.
- Guided phase-by-phase protocol prompts with timers.
- Automatic HR 1-4 extraction and numbered result display.
- Persistent history with ability to reopen past sessions.

## Watch Out For

- Sensor noise and uneven sample timing can invalidate naive algorithms.
- HR2/HR3 definitions must be explicit and deterministic.
- Interruption handling and accessibility are critical for trust.

## Recommended v1 Boundary

- Ship a complete watch-only workflow first.
- Keep iPhone companion as v2 unless watch UX/history proves insufficient.
