# Recovery HR Watch Protocol

## What This Is

Recovery HR Watch Protocol is a watch-first recovery tracking app that guides a structured post-workout recovery test, captures HR 1-4 automatically, shows clear results immediately, and preserves local session history for review. The current codebase is a tested Swift package implementation of app/domain logic, routing contracts, and view models prepared for watchOS target integration and on-device UI rendering.

## Core Value

Run one guided recovery protocol on Apple Watch with minimal manual effort and reliable HR 1-4 results every time.

## Current State

- **Shipped milestone:** `v1.0` (archived in `.planning/milestones/`)
- **Build status:** Core domain and flow logic implemented with automated test coverage (`96` tests passing at Phase 8 completion; milestone audit passed)
- **UAT status:** Phase 8 UAT passed (`6/6`)
- **Audit status:** Milestone `v1.0` audit passed (`24/24` requirements, `6/6` integration checks, `6/6` E2E flows)
- **Codebase shape:** Swift package with coordinator routes, guided protocol engine, HR metrics engine, results/history flows, interruption recovery, onboarding copy, and release-readiness docs

## Requirements

### Validated

- [x] User can run the full protocol from Apple Watch with one start button and guided prompts. — `v1.0`
- [x] App captures and displays HR 1-4 in a clearly numbered result view. — `v1.0`
- [x] User can revisit past sessions and compare protocol results over time. — `v1.0`

### Active (Next Milestone Candidates)

- [ ] Package current logic into a runnable watchOS app target for simulator and real-watch installation testing.
- [ ] Perform on-device visual/layout QA pass (font sizing, spacing, glanceability) and apply UI adjustments.
- [ ] Decide whether to add an iPhone companion in the next milestone or keep watch-only while improving reliability and polish.

### Out of Scope

- Real-time coaching/training plans - not required for the core measurement workflow.
- Social sharing/leaderboards - no direct value for the solo tracking workflow.
- Medical recommendations/diagnosis - outside the product scope and risk profile.

## Next Milestone Goals

1. Create/installable watchOS app target(s) and wire package logic into platform UI/runtime.
2. Run the basic QA script on simulator and real device, then fix layout/interaction issues found.
3. Decide and scope v1.1 (watch polish only) versus v2.0 (iPhone companion + trends).

## Context

Protocol implemented in v1.0:
1. Lie flat for 1 minute to settle HR.
2. Collect HR for 2 minutes; 2-minute average is HR 1.
3. Stand and observe climbing HR; peak value is HR 2.
4. Observe drop after peak; lowest value after peak is HR 3.
5. Remain standing 30-45 seconds to settle.
6. Collect final 1-minute average; this is HR 4.

User priorities preserved:
- App should do as much work as possible with clear prompts at each phase.
- HR values must be captured and shown at numbered checkpoints 1-4.
- Past entries must be reviewable.
- Plain-language guidance is required for non-technical usage.

## Constraints

- **Platform**: Apple Watch first - core protocol must be usable on watch to reduce friction.
- **Sensor Reliability**: Heart-rate readings can vary by fit/motion/state - protocol and UI must handle noisy signals safely.
- **Usability**: One-tap start and simple prompts - user explicitly asked for low complexity.
- **Data Privacy**: Health data handling must follow Apple permissions model.

## Key Decisions

| Decision | Rationale | Outcome |
|----------|-----------|---------|
| Start with watchOS-first architecture | User's primary workflow is on-watch during/after workouts | ✓ Good (v1.0) |
| Include persistent history in v1 | User explicitly wants past-entry review | ✓ Good (v1.0) |
| Defer advanced analytics/coaching from v1 | Focus on reliable protocol execution before insights | ✓ Good (v1.0) |
| Keep iPhone companion out of v1 | Reduce delivery complexity and prove core watch workflow first | ✓ Good (revisit next milestone) |
| Model app flow with coordinator routes and testable view models | Preserve deterministic behavior and integration coverage | ✓ Good (v1.0) |
| Keep interruption recovery as snapshot + explicit user choice | Safer resume/restart behavior and easier regression testing | ✓ Good (v1.0) |

---
*Last updated: 2026-02-22 after v1.0 milestone archival*
