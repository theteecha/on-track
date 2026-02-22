# Phase 5 Research: Results Experience

## Phase Scope

- Phase: 5 - Results Experience
- Goal: Show clear numbered outcomes immediately after each session
- Requirements: RSLT-01, RSLT-02, RSLT-03

## What Must Be True by End of Phase

1. Completing a guided session leads directly to a dedicated results route.
2. Results output renders HR 1-4 in numbered, consistently formatted labels.
3. Results payload includes session timestamp and completion status for valid/invalid runs.
4. Results rendering remains deterministic for fixture and edge-case metric outputs.

## Inputs Available from Previous Phases

- `SessionMetricEngine` computes `SessionMetricOutput` with `hr1`, `hr2`, `hr3`, `hr4` and invalid reasons.
- Guided flow emits deterministic completion state (`GuidedFlowState.isComplete`).
- App shell currently supports `home`, `sessionEntry`, and `guidedSession` routes only.

## Architecture Guidance for Results

### Route and payload boundaries

- Add a dedicated results route in coordinator with payload, rather than reusing guided route state.
- Keep route payload independent from raw metric internals by using a view-focused results model.

### Presentation model

- Keep a lightweight result row structure: metric label (`HR 1`..`HR 4`), value string, validity marker.
- Represent session status explicitly (for example: `complete`, `invalid_low_data`) to support clear UI messaging.
- Keep timestamp as a first-class field in result payload, not reconstructed from UI clock.

### Completion handoff

- Trigger results navigation exactly once when guided flow reaches `.complete`.
- Avoid implicit side effects in view rendering; use explicit action (`finishSession`) to compute + route.

## Data and Validity Strategy

- Convert `MetricComputationResult` into display-safe values (`--` for invalid) while preserving invalid reason metadata.
- Include an aggregate status resolver from `SessionMetricOutput`:
  - all valid -> `complete`
  - one or more invalid -> `low_data` or equivalent plain-language status
- Keep invalid reason mapping centralized to prevent label drift across screens.

## Testing Focus

- Unit tests for results formatter/presenter:
  - label correctness (`HR 1` to `HR 4`)
  - timestamp formatting/preservation
  - invalid value rendering and status derivation
- Integration tests for app routing:
  - guided completion transitions to results route
  - results route carries expected payload values and status

## Risks and Mitigations

- **Risk:** Completion route triggers multiple times when user advances after complete.
  - **Mitigation:** Gate with explicit completion-transition check and idempotent route method.
- **Risk:** Validity messaging diverges from metric engine reasons.
  - **Mitigation:** Single mapper from `MetricInvalidReason` to display message/status.
- **Risk:** Tight coupling between guided controller and app coordinator.
  - **Mitigation:** Introduce dedicated results coordinator/presenter boundary.

## Planning Guidance

- Plan 01: Define results-domain models and formatting/mapper contracts.
- Plan 02: Add results route + view model generation and completion handoff.
- Plan 03: Add integration tests for routing and payload correctness (valid + invalid sessions).

## Ready Signals for Phase 6

- Results payload shape is stable and reusable for persisted history entries.
- Results formatting logic can be reused for both immediate results and history detail view.
