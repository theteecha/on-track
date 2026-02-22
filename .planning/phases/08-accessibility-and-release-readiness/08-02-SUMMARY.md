---
phase: 08-accessibility-and-release-readiness
plan: 02
subsystem: onboarding
tags: [swift, onboarding, routing, first-run]
requires:
  - phase: 08-01
    provides: "plain-language copy tone and readability conventions"
provides:
  - "First-run explanation route and view-model contracts"
  - "Injectable first-run experience store seam"
  - "Home start behavior branching for first-run vs returning users"
affects: [home-start-flow, app-routing, onboarding]
tech-stack:
  added: []
  patterns: [route-based-onboarding, injectable-first-run-store]
key-files:
  created:
    - RecoveryHRWatch/Onboarding/FirstRunExperienceStore.swift
    - RecoveryHRWatch/Onboarding/InMemoryFirstRunExperienceStore.swift
    - RecoveryHRWatch/UI/Onboarding/FirstRunExplanationView.swift
    - RecoveryHRWatch/UI/Onboarding/FirstRunExplanationRoute.swift
    - RecoveryHRWatchTests/FirstRunExplanationRouteTests.swift
  modified:
    - RecoveryHRWatch/AppShell/AppCoordinator.swift
    - RecoveryHRWatch/AppShell/HomeView.swift
    - RecoveryHRWatch/Shared/Copy/FirstRunCopy.swift
    - RecoveryHRWatchTests/AppShellLaunchTests.swift
key-decisions:
  - "Preserve existing one-tap home start API and add an overload for first-run-aware behavior"
  - "Keep first-run explanation state behind a small injectable store seam to enable deterministic tests"
patterns-established:
  - "First-run onboarding is modeled as a route + view-model contract, consistent with results/recovery/history flows"
duration: 13min
completed: 2026-02-22
---

# Phase 8: Plan 02 Summary

**Plain-language first-run explanation flow with route-based onboarding, home start branching, and deterministic first-run state seam**

## Performance

- **Duration:** 13 min
- **Started:** 2026-02-22T06:21:00Z
- **Completed:** 2026-02-22T06:34:00Z
- **Tasks:** 3
- **Files modified:** 9

## Accomplishments
- Added `AppRoute.firstRunExplanation` and coordinator navigation support.
- Added a first-run store protocol + in-memory implementation for deterministic explanation acknowledgment behavior.
- Added a plain-language first-run explanation route/view model with structured steps and continue CTA.
- Added `HomeView.startTapped(...firstRunStore:)` branching to show explanation on first run and preserve fast start for returning users.
- Added route and app-shell regression tests for first-run/returning-user paths.

## Task Commits

1. **Task 1: Add first-run explanation route support and state-store seam** - `5d15ad1` (feat)
2. **Task 2: Implement first-run explanation route and view-model contracts** - `2855b32` (feat)
3. **Task 3: Add first-run explanation routing tests** - `c87f05a` (test)

**Plan metadata:** pending

## Files Created/Modified
- `RecoveryHRWatch/AppShell/AppCoordinator.swift` - Added first-run explanation route support.
- `RecoveryHRWatch/AppShell/HomeView.swift` - Added first-run-aware start flow overload and result enum.
- `RecoveryHRWatch/Shared/Copy/FirstRunCopy.swift` - Added plain-language explanation content constants and CTA labels.
- `RecoveryHRWatch/Onboarding/FirstRunExperienceStore.swift` - First-run state protocol seam.
- `RecoveryHRWatch/Onboarding/InMemoryFirstRunExperienceStore.swift` - Deterministic in-memory implementation.
- `RecoveryHRWatch/UI/Onboarding/FirstRunExplanationView.swift` - Explanation view-model contract and rendered content.
- `RecoveryHRWatch/UI/Onboarding/FirstRunExplanationRoute.swift` - Route start + continue handoff behavior.
- `RecoveryHRWatchTests/AppShellLaunchTests.swift` - App shell routing and returning-user start behavior tests.
- `RecoveryHRWatchTests/FirstRunExplanationRouteTests.swift` - First-run explanation route and acknowledgment coverage.

## Decisions Made
- Modeled onboarding content in the same route/view-model style as other flows to minimize architecture drift in the final phase.
- Kept persistence seam in-memory for now; release docs/QA can still validate the flow deterministically and future persistent storage can swap implementations.

## Deviations from Plan

None.

## Issues Encountered
None.

## User Setup Required
None.

## Next Phase Readiness
- Release checklist and QA script can reference the new first-run explanation flow explicitly.
- Final readiness tests can assert continuity across onboarding -> guided -> recovery/results/history flows.

## Self-Check: PASSED

---
*Phase: 08-accessibility-and-release-readiness*
*Completed: 2026-02-22*
