---
phase: 08-accessibility-and-release-readiness
plan: 01
subsystem: ux-copy
tags: [swift, copy, accessibility, readability]
requires:
  - phase: 07-reliability-and-test-coverage
    provides: "stable guided/recovery routes and regression coverage baseline"
provides:
  - "Plain-language copy refinements across home, permission, and recovery prompts"
  - "Glance-readable guided countdown and phase summary formatting"
  - "Regression tests for readability and deterministic user-facing text"
affects: [home, guided-prompts, permission-prompts, recovery-prompts]
tech-stack:
  added: []
  patterns: [centralized-copy, deterministic-formatter-tests]
key-files:
  created: []
  modified:
    - RecoveryHRWatch/Shared/Copy/FirstRunCopy.swift
    - RecoveryHRWatch/UI/Guided/GuidedPromptFormatter.swift
    - RecoveryHRWatch/UI/Permissions/PermissionFlowView.swift
    - RecoveryHRWatch/UI/Permissions/PermissionRecoveryView.swift
    - RecoveryHRWatch/UI/Reliability/RecoveryRoute.swift
    - RecoveryHRWatchTests/AppShellLaunchTests.swift
    - RecoveryHRWatchTests/GuidedPromptFormatterTests.swift
    - RecoveryHRWatchTests/HealthPermissionFlowTests.swift
    - RecoveryHRWatchTests/RecoveryRouteIntegrationTests.swift
key-decisions:
  - "Shorten countdown suffix from 'remaining' to 'left' for better glance scanning"
  - "Replace enum-based guided phase summary text with plain-language labels"
patterns-established:
  - "Readability-focused copy changes remain test-protected at view-model/formatter level"
duration: 10min
completed: 2026-02-22
---

# Phase 8: Plan 01 Summary

**Readability-focused copy cleanup and guided prompt formatting refinement across core watch-facing prompts**

## Performance

- **Duration:** 10 min
- **Started:** 2026-02-22T06:11:00Z
- **Completed:** 2026-02-22T06:21:00Z
- **Tasks:** 3
- **Files modified:** 9

## Accomplishments
- Refined home, permission, and recovery prompt copy for clearer plain-language wording.
- Shortened guided countdown text and replaced enum-heavy phase summary text with plain-language labels.
- Added regression assertions for copy/readability behavior across app shell, guided formatter, permission flow, and recovery prompt routes.

## Task Commits

1. **Task 1: Refine centralized home and prompt copy for plain language** - `094bb08` (feat)
2. **Task 2: Improve guided prompt formatting for glance readability** - `27889f4` (feat)
3. **Task 3: Add readability/copy regression coverage** - `6a80f0f` (test)

**Plan metadata:** pending

## Files Created/Modified
- `RecoveryHRWatch/Shared/Copy/FirstRunCopy.swift` - Home/first-touch copy wording refinements.
- `RecoveryHRWatch/UI/Guided/GuidedPromptFormatter.swift` - Glance-oriented countdown and phase summary formatting.
- `RecoveryHRWatch/UI/Permissions/PermissionFlowView.swift` - Plain-language permission request body copy.
- `RecoveryHRWatch/UI/Permissions/PermissionRecoveryView.swift` - Plain-language recovery guidance copy.
- `RecoveryHRWatch/UI/Reliability/RecoveryRoute.swift` - Clearer recovery prompt messaging.
- `RecoveryHRWatchTests/AppShellLaunchTests.swift` - Home copy assertions.
- `RecoveryHRWatchTests/GuidedPromptFormatterTests.swift` - Formatter readability assertions.
- `RecoveryHRWatchTests/HealthPermissionFlowTests.swift` - Permission copy assertions.
- `RecoveryHRWatchTests/RecoveryRouteIntegrationTests.swift` - Recovery prompt message assertions.

## Decisions Made
- Kept readability changes at copy/formatter level to match current package architecture (no framework-specific typography/layout controls here).
- Preserved deterministic string outputs and updated tests to protect them.

## Deviations from Plan

None.

## Issues Encountered
None.

## User Setup Required
None.

## Next Phase Readiness
- First-run explanation flow can reuse refined copy tone and readability conventions.
- Final release docs can reference stable prompt wording and current user-facing terminology.

## Self-Check: PASSED

---
*Phase: 08-accessibility-and-release-readiness*
*Completed: 2026-02-22*
