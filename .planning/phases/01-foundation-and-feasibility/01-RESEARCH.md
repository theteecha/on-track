# Phase 1 Research: Foundation and Feasibility (Refresh)

## Scope

- Phase: 1 - Foundation and Feasibility
- Goal: Establish watch-first app shell, permissions, and on-device viability
- Requirements: PLAT-01, PLAT-02, PLAT-03
- Mode: Forced refresh via `--research`

## Key Planning Findings

1. watchOS-only is feasible for v1 core flow.
- Core guided flow and local history can run on watch without iPhone tethering.
- iPhone companion is optional and should remain deferred to v2.

2. Permission UX is the highest early failure risk.
- Users abandon quickly when Health permissions are unclear.
- First-run explanation + clear denied/restricted recovery is required.

3. Feasibility proof should be timer-driven dry run first.
- Prove session lifecycle and prompts before full HR algorithm work.
- Keep HR capture plumbing minimal in this phase (just readiness scaffolding).

## Recommended Architecture Moves in Phase 1

### App Shell Boundary

- Create root watch app shell with explicit route/state object.
- Keep shell independent from HealthKit and session internals.

### Health Boundary

- Encapsulate authorization in one permission service.
- Return domain states (unknown, requesting, ready, denied, restricted).

### Session Boundary

- Build dry-run engine for phase progression and timer prompts.
- Gate session entry based on permission readiness.

## Compatibility and Feasibility Checklist

- watchOS target launches from fresh install.
- HealthKit entitlement/permission path validated.
- Session dry-run works on simulator and at least one real-device runbook path.

## Risks and Preventive Controls

1. Risk: Project structure drift before implementation starts.
- Control: Define app shell, feature folders, and protocol boundaries now.

2. Risk: Hard-coding permission logic in UI views.
- Control: Service abstraction + state enum + test coverage.

3. Risk: Session flow ambiguity causes later HR metric bugs.
- Control: deterministic phase model with explicit transitions and tests.

## Planning Constraints to Honor

- Do not build full HR1-HR4 algorithms in this phase.
- Keep language plain and non-technical in user-facing text.
- Preserve watch-first operation without iPhone dependency.

## Output Expectations for This Phase

- Launchable watch app shell with primary Start entry.
- Working permission flow with denied/restricted handling.
- Dry-run session proof of watch-only protocol viability.
