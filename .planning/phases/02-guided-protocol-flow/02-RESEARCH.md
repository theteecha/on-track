# Phase 2 Research: Guided Protocol Flow

## Phase Scope

- Phase: 2 - Guided Protocol Flow
- Goal: Deliver one-tap start and phase-by-phase guided watch experience
- Requirements: GUID-01, GUID-02, GUID-03, GUID-04, GUID-05

## What Must Be True by End of Phase

1. User starts a recovery session from one primary action on home screen.
2. Session follows protocol order exactly with no skipped or reordered steps.
3. Each step displays clear instruction text and timer/countdown context.
4. Transitions between phases provide visible and haptic feedback.

## Implementation Strategy

- Build on Phase 1 artifacts:
  - `AppCoordinator` for navigation and entry flow
  - `DryRunProtocolEngine` + `RecoveryPhase` for deterministic phase order
  - Permission gating already in place
- Keep this phase focused on guided flow behavior and UX, not live HR capture.

## Recommended Architecture Additions

1. Session flow controller
- Owns timer countdown and phase transition triggers.
- Uses `DryRunProtocolEngine` as source of truth for ordering.

2. Prompt renderer
- Maps each phase to concise instruction copy and progress context.
- Keeps copy plain-language and action-oriented.

3. Haptic transition notifier
- Encapsulates haptic triggering so logic remains testable.
- Provide mockable abstraction for tests.

## Risk Areas and Controls

- Risk: Timer drift or skipped phases.
  - Control: deterministic countdown loop with explicit transition guard tests.
- Risk: UX overload on watch screen.
  - Control: short prompt text, one primary CTA, minimal secondary controls.
- Risk: Hidden state mismatch between coordinator and session engine.
  - Control: single session state object and route transition tests.

## Planning Guidance

- Split plans into: orchestration model, guided UI + haptics, integration + tests.
- Ensure all plans include test coverage of phase order and transition events.
- Keep dependencies strict: integration plan should depend on foundation plans.

## Ready Signals for Phase 3

- Guided flow and prompts are stable.
- Transition events are observable and test-covered.
- Session lifecycle hooks are clear for adding live HR sampling next.
