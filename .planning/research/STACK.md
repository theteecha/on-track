# Stack Research: watchOS Recovery HR Tracker

## Recommendation

Build watch-first using native Apple frameworks so the protocol can run directly on Apple Watch with minimal dependency on iPhone.

## Core Stack

| Layer | Recommendation | Why | Confidence |
|-------|----------------|-----|------------|
| Language | Swift 5.10+ | First-class support for Apple platforms and HealthKit APIs | High |
| UI | SwiftUI (watchOS) | Fast to build guided step UIs, timers, and result cards | High |
| HR Data | HealthKit + `HKWorkoutSession` + `HKLiveWorkoutBuilder` | Most reliable path for frequent heart-rate updates during an active measurement session | High |
| Timing Engine | Structured concurrency (`async/await`) + deterministic phase state machine | Keeps phase timing predictable and testable | High |
| Local Storage | SwiftData (or Core Data fallback) | Store session history directly on device with straightforward querying | Medium |
| Background/Sync | Optional WatchConnectivity for iPhone mirror | Needed only if iPhone companion view is added | Medium |
| Charts/Results | SwiftUI Charts (when available) + numeric summaries | Easy visual review of HR 1-4 and trend | Medium |

## Platform Strategy

- Primary target: watchOS-only functional core.
- Optional secondary target: iOS companion app for bigger-screen history review.
- Keep business logic shared in a local Swift package if iOS app is added later.

## What Not To Use (v1)

- Cross-platform frameworks (React Native/Flutter): extra complexity for heavy Apple sensor integration.
- Cloud-first architecture: unnecessary for first release and raises privacy complexity.
- Third-party health SDK abstraction layers: native HealthKit already solves core requirement.

## Compatibility Baseline

- watchOS 10+ recommended for modern SwiftUI and API consistency.
- iOS companion (if added) should target same-generation iOS baseline for clean API surface.

## Risks and Mitigations

- HR sensor noise from motion/fit:
  - Mitigation: include stabilization windows and confidence guards per phase.
- Background limitations if session is interrupted:
  - Mitigation: persist partial phase state and clear recovery flow on resume.
- Device model differences in sensor update cadence:
  - Mitigation: design algorithms around sampled windows, not exact fixed sample counts.
