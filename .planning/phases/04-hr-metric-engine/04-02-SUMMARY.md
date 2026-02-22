---
phase: 04-hr-metric-engine
plan: 02
subsystem: api
tags: [swift, metrics, validation]
requires:
  - phase: 04-01
    provides: "metric window boundaries and timeline filtering"
provides:
  - "Metric validity result contract"
  - "Invalid reason taxonomy for metric failures"
  - "HR1/HR4 average calculation with policy gating"
affects: [session-metric-engine, results-storage]
tech-stack:
  added: []
  patterns: [policy-driven-validation, deterministic-window-averages]
key-files:
  created:
    - RecoveryHRWatch/Metrics/MetricComputationResult.swift
    - RecoveryHRWatch/Metrics/MetricInvalidReason.swift
    - RecoveryHRWatch/Metrics/MetricValidationPolicy.swift
    - RecoveryHRWatch/Metrics/AverageMetricCalculator.swift
    - RecoveryHRWatchTests/AverageMetricCalculatorTests.swift
  modified: []
key-decisions:
  - "Return explicit invalid reasons instead of sentinel values"
  - "Validate window sample quality before average computation"
patterns-established:
  - "Metric calculators return MetricComputationResult for deterministic validity handling"
  - "Validation policy remains configurable but defaults are strict enough for v1"
duration: 9min
completed: 2026-02-22
---

# Phase 4: Plan 02 Summary

**Policy-gated HR1/HR4 average computation with explicit invalid-reason reporting for sparse and noisy windows**

## Performance

- **Duration:** 9 min
- **Started:** 2026-02-22T05:36:00Z
- **Completed:** 2026-02-22T05:45:00Z
- **Tasks:** 3
- **Files modified:** 5

## Accomplishments
- Added `MetricComputationResult` and `MetricInvalidReason` as the metric output contract.
- Implemented `MetricValidationPolicy` and `AverageMetricCalculator` for deterministic HR1/HR4 window averages.
- Added regression tests for valid averages, sparse windows, noisy windows, and inclusive boundary behavior.

## Task Commits

1. **Task 1: Define metric result and invalid reason models** - `c29af08` (feat)
2. **Task 2: Implement validation policy and average calculator** - `7f6a26e` (feat)
3. **Task 3: Add average computation tests** - `527fe30` (test)

**Plan metadata:** pending

## Files Created/Modified
- `RecoveryHRWatch/Metrics/MetricComputationResult.swift` - Valid/invalid metric result container.
- `RecoveryHRWatch/Metrics/MetricInvalidReason.swift` - Explicit invalid reason taxonomy.
- `RecoveryHRWatch/Metrics/MetricValidationPolicy.swift` - Coverage and noisy-ratio checks.
- `RecoveryHRWatch/Metrics/AverageMetricCalculator.swift` - HR1/HR4 average computation logic.
- `RecoveryHRWatchTests/AverageMetricCalculatorTests.swift` - Core and edge-case coverage for average metrics.

## Decisions Made
- Chose policy-first validation so downstream code can branch on reason codes instead of recomputing heuristics.
- Preserved inclusive window boundaries for consistent behavior with timeline filtering rules.

## Deviations from Plan

None - plan executed exactly as written.

## Issues Encountered
None.

## User Setup Required
None - no external service configuration required.

## Next Phase Readiness
- HR2/HR3 peak/trough calculators can reuse the same invalid reason contract.
- Session-level metric orchestration can combine average and peak/trough outputs without additional adapters.

## Self-Check: PASSED

---
*Phase: 04-hr-metric-engine*
*Completed: 2026-02-22*
