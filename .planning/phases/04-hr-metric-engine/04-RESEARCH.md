# Phase 4 Research: HR Metric Engine

## Phase Scope

- Phase: 4 - HR Metric Engine
- Goal: Compute HR 1-4 and invalid-session logic deterministically
- Requirements: HR-02, HR-03, HR-04, HR-05, HR-06

## What Must Be True by End of Phase

1. HR 1 and HR 4 are computed as windowed averages using timestamped sample ranges.
2. HR 2 and HR 3 are computed with explicit window boundaries and deterministic selection logic.
3. Invalid sessions are flagged with concrete reasons when quality or data sufficiency fails.
4. Algorithm outputs are repeatable against fixtures.

## Inputs Available from Previous Phases

- Live pipeline emits timestamped `HRSample` with quality metadata.
- Quality monitor exposes missing/noisy/stale counters.
- Guided flow provides deterministic phase/lifecycle order.

## Algorithm Strategy

### HR 1

- Source window: step 2 collection window (2 minutes).
- Calculation: arithmetic mean over valid samples in window.
- Invalid criteria: insufficient sample count, missing coverage, excessive noisy ratio.

### HR 2

- Source window: post-stand rise window (step 3).
- Calculation: max bpm within rise window after stand transition.
- Invalid criteria: no valid samples in rise window.

### HR 3

- Source window: recovery-after-peak window (step 4).
- Calculation: minimum bpm after HR2 timestamp within allowed recovery window.
- Invalid criteria: no post-peak samples, or no lower candidate found if policy requires drop.

### HR 4

- Source window: final collection window (step 6, 1 minute).
- Calculation: arithmetic mean over valid samples.
- Invalid criteria: insufficient final-window coverage.

## Determinism Controls

- No floating implicit windows; all derived from explicit timestamps.
- Tie-breaking rules documented (e.g., first max occurrence for HR2).
- Reproducibility verified with fixture-based test set.

## Invalid Session Policy Recommendations

- Use explicit enum reasons (e.g., `insufficient_samples_hr1`, `missing_peak_window`, `no_post_peak_data`, `final_window_incomplete`).
- Persist both result and validity metadata to support transparent UI messaging.

## Planning Guidance

- Split plans into: window segmentation + models, HR1/HR4 averaging, HR2/HR3 peak/trough + invalid logic + fixtures.
- Keep metric computation pure and independent from UI/session orchestration.
- Ensure tests include edge cases: sparse sampling, noisy data, equal peaks, empty windows.

## Ready Signals for Phase 5

- HR1-4 engine returns deterministic outputs + validity reasons from captured sample timeline.
- Fixture tests prove repeatability and boundary correctness.
- Results phase can render values and invalid messages without metric-engine changes.
