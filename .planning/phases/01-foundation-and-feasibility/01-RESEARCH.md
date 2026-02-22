# Phase 1 Research: Foundation and Feasibility

## Phase

- Phase: 1 - Foundation and Feasibility
- Goal: Establish watch-first app shell, permissions, and on-device viability
- Requirements: PLAT-01, PLAT-02, PLAT-03

## What Matters Most for Planning

1. Choose a watch-first architecture that does not require an iPhone companion for the primary workflow.
2. Build a resilient HealthKit authorization flow early (including denied/restricted states).
3. Prove feasibility on device with a dry-run session path before implementing the full HR protocol.

## Recommended Technical Direction

- App structure:
  - watchOS SwiftUI app lifecycle
  - Feature folders: `AppShell`, `Health`, `Session`, `Storage`, `UI`
- Health permissions:
  - Request `heartRate` read access through HealthKit permission service
  - Map status to user-facing states: `unknown`, `ready`, `denied`, `restricted`
- Session feasibility:
  - Implement a phase state machine for a dry-run (timers/prompts only)
  - Keep session engine independent from UI for later unit testing

## Risk Register (Phase 1)

1. Permission friction blocks first-use success.
- Mitigation: dedicated permission explainer screen and retry path.

2. Over-coupling UI and HealthKit logic makes later changes expensive.
- Mitigation: protocol-driven service layer and explicit state models.

3. watch-only assumption might fail on older hardware behavior.
- Mitigation: explicit feasibility checks with simulator + real watch runbook in this phase.

## Decisions Locked by Project Context

- watchOS-first implementation is required.
- iPhone companion is deferred (v2).
- user experience should remain plain-language and low friction.

## Planning Implications

- Keep Phase 1 to project bootstrap, permissions, and dry-run viability only.
- Do not implement full HR1-HR4 algorithms yet (Phase 4 scope).
- Include build and smoke-test verification tasks to prove Phase 1 readiness for Phase 2.

## Outputs This Phase Should Enable

- A running watch app shell with a clear entry point.
- A reliable permission status model usable by later plans.
- A dry-run protocol flow proving watch-only session progression is viable.
