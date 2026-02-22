# Phase 6 Research: History and Review

## Phase Scope

- Phase: 6 - History and Review
- Goal: Persist sessions and allow easy revisit of prior entries
- Requirements: HIST-01, HIST-02, HIST-03

## What Must Be True by End of Phase

1. Completed session results are persisted locally and survive app relaunch.
2. A history list model exposes timestamp + validity label for each session entry.
3. Opening a history entry shows the same HR1-HR4 summary structure as immediate results.
4. History behavior is deterministic across valid/invalid result payloads.

## Inputs Available from Previous Phases

- `SessionResultPayload` provides timestamp, status, and ordered HR1-HR4 rows.
- `ResultsRoute` and `ResultsView` already render immediate post-session output.
- `AppCoordinator` supports payload-driven `.results(SessionResultPayload)` route.

## Persistence Strategy

### Local-first session history store

- Add explicit history repository abstraction (`SessionHistoryStore`) with pure in-memory and serializable implementations.
- Persist a serializable record type derived from `SessionResultPayload` (timestamp, status, metric rows).
- Keep write API explicit (`save(payload:)`) and retrieval deterministic (`loadAll()` sorted newest-first).

### Determinism and compatibility

- Keep metric labels stable (`HR 1` through `HR 4`) to allow direct reuse in history detail view.
- Preserve status enum mapping at persistence boundary to avoid display drift.
- Avoid locale-dependent formatting in stored values; store canonical value strings and raw timestamp.

## History UX Contract

### List-level contract (HIST-01, HIST-03)

- `HistoryEntryViewModel` should include:
  - session identifier
  - timestamp
  - status label (`Complete`, `Low Data`, etc.)
- History list should be purely data-driven and testable without UI framework dependencies.

### Detail-level contract (HIST-02)

- History detail should consume persisted entry payload and render same row format as results (`HR 1`..`HR 4`).
- Reuse `ResultsView`/formatter paths where possible to avoid duplicate mapping logic.

## Routing and Integration Guidance

- Add coordinator route for history list and history detail payload.
- Keep history navigation separate from guided completion route.
- Ensure `ResultsRoute.start(...)` can optionally append to store without breaking current tests.

## Testing Focus

- Unit tests for store behavior:
  - save/load roundtrip
  - ordering (newest-first)
  - valid and invalid payload preservation
- Route/integration tests for:
  - history list entry rendering
  - history detail rendering matches immediate results structure
  - status label shown in list rows

## Risks and Mitigations

- **Risk:** Divergence between immediate results and history detail rendering.
  - **Mitigation:** Share formatter/view model construction path.
- **Risk:** History order instability across same timestamps.
  - **Mitigation:** deterministic tie-breaker (stable insertion order or id).
- **Risk:** Over-coupling persistence to coordinator state.
  - **Mitigation:** repository protocol injected into routes/services.

## Planning Guidance

- Plan 01: Add history record/store models + persistence tests.
- Plan 02: Add history list route/view model and status-labeled entry rendering.
- Plan 03: Add history detail route/view reuse of results summary + integration tests.

## Ready Signals for Phase 7

- History data path is reliable and deterministic for interruption/recovery testing.
- Persisted session artifacts can be reused in resilience scenarios (resume/restart flows).
