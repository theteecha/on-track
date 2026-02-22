# Phase 7 Research: Reliability and Test Coverage

## Phase Scope

- Phase: 7 - Reliability and Test Coverage
- Goal: Harden interruption handling and verify core logic with tests
- Requirements: QUAL-01, QUAL-03

## What Must Be True by End of Phase

1. Interrupted sessions expose a clear, deterministic user choice to resume or restart.
2. Recovery decision logic is explicit and testable without UI framework coupling.
3. Core logic coverage expands across phase timing, HR calculations, and session state transitions.
4. Interruption and recovery behaviors are regression-protected with integration tests.

## Inputs Available from Previous Phases

- Guided flow has deterministic steps/countdowns via `GuidedFlowController` and `DryRunProtocolEngine`.
- HR pipeline/session manager emits lifecycle state changes and already has unit/integration tests.
- Results and history are now persisted/reviewable via repository and route contracts.

## Reliability Strategy

### Interruption model boundary

- Introduce explicit interruption snapshot + recovery decision types (resume/restart) rather than implicit booleans.
- Capture enough state to resume safely:
  - guided step index / phase
  - countdown remaining
  - whether session was actively running
  - optional in-progress result/history context if needed

### Recovery coordinator/service

- Create a dedicated recovery service/controller that:
  - records interruption snapshots
  - derives available actions
  - applies resume or restart deterministically
- Keep this service pure or near-pure so it can be tested exhaustively.

### UI/route integration

- Add a recovery route/view model for interrupted sessions that presents exactly two choices when appropriate.
- Preserve existing guided route behavior for non-interrupted happy path.

## Test Coverage Expansion Guidance (QUAL-03)

### High-value additions

- Guided timing/state tests:
  - resume preserves countdown and phase position
  - restart resets to step 1 and clears interruption state
- Metric regression suite additions:
  - more boundary/tie/noisy combinations (keep deterministic fixtures)
- Session lifecycle tests:
  - interruption stop/cancel transitions and recovery handoff hooks

### Test organization

- Keep plan-sized additions atomic:
  - recovery logic tests
  - route/integration recovery tests
  - broadened regression suite for timing/metrics/session transitions

## Risks and Mitigations

- **Risk:** Resume restores inconsistent guided state (phase vs countdown mismatch).
  - **Mitigation:** Single snapshot struct + validation constructor.
- **Risk:** Recovery logic becomes entangled with coordinator/routes.
  - **Mitigation:** Recovery service returns view-model-friendly decisions; routes only render/apply.
- **Risk:** Test additions become brittle due to time formatting or locale.
  - **Mitigation:** Reuse deterministic formatters and fixed timestamps in tests.

## Planning Guidance

- Plan 01: Recovery domain models + interruption snapshot/recovery service + unit tests.
- Plan 02: Recovery route/view integration with guided flow and app coordinator + integration tests.
- Plan 03: Expand regression coverage across guided timing, HR metrics, and lifecycle transitions (QUAL-03 focus).

## Ready Signals for Phase 8

- Interruption recovery path is stable and user-choice based.
- Core logic regression suite is broad enough to support accessibility/readability polish without fear of breaking flow logic.
