# Recovery HR Watch Protocol

## What This Is

Recovery HR Watch Protocol is a simple Apple Watch app that guides a single structured recovery test after workouts and captures four heart-rate checkpoints (HR 1-4) automatically. The user starts one session with a tap, follows on-watch instructions step-by-step, and sees numbered results at the end. The app is designed for a non-technical solo user who wants repeatable, easy-to-run recovery tracking over time.

## Core Value

Run one guided recovery protocol on Apple Watch with minimal manual effort and reliable HR 1-4 results every time.

## Requirements

### Validated

(None yet - ship to validate)

### Active

- [ ] User can run the full protocol from Apple Watch with one start button and guided prompts.
- [ ] App captures and displays HR 1-4 in a clearly numbered result view.
- [ ] User can revisit past sessions and compare protocol results over time.

### Out of Scope

- Real-time coaching/training plans - not required for the first product goal.
- Social sharing/leaderboards - no direct value for the solo tracking workflow.

## Context

The protocol to implement is:
1. Lie flat for 1 minute to settle HR.
2. Collect HR for 2 minutes; 2-minute average is HR 1.
3. Stand and observe climbing HR; peak value is HR 2.
4. Observe drop after peak; lowest value after peak is HR 3.
5. Remain standing 30-45 seconds to settle.
6. Collect final 1-minute average; this is HR 4.

User priorities and open questions:
- User wants the app to do as much work as possible with clear prompts at each phase.
- User wants HR values captured at numbered checkpoints 1-4.
- User wants history access for past entries.
- User is unsure whether watch-only is feasible or whether iPhone companion is needed.
- User is non-technical and needs plain-language guidance in planning and execution.

## Constraints

- **Platform**: Apple Watch first - core protocol must be usable on watch to reduce friction.
- **Sensor Reliability**: Heart-rate readings can vary by fit/motion/state - protocol and UI must handle noisy signals safely.
- **Usability**: One-tap start and simple prompts - user explicitly asked for low complexity.
- **Data Privacy**: Health data handling must follow Apple permissions model - required for HR access.

## Key Decisions

| Decision | Rationale | Outcome |
|----------|-----------|---------|
| Start with watchOS-first architecture | User's primary workflow is on-watch during/after workouts | - Pending |
| Include persistent history in v1 | User explicitly wants past-entry review | - Pending |
| Defer advanced analytics/coaching from v1 | Focus on reliable protocol execution before insights | - Pending |

---
*Last updated: 2026-02-22 after initialization*
