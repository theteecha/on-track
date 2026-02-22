# Phase 3 Research: Live HR Data Pipeline

## Phase Scope

- Phase: 3 - Live HR Data Pipeline
- Goal: Acquire reliable live HR stream for protocol windows
- Requirement: HR-01

## What Must Be True by End of Phase

1. Heart-rate collection starts and stops exactly with guided session lifecycle.
2. Each captured sample includes timestamp + value and is emitted to downstream consumers.
3. Missing/noisy sample conditions are observable and measurable for later HR metric validity.

## Current Baseline from Prior Phases

- Phase 1 provides permission model + session gating + dry-run engine lifecycle.
- Phase 2 provides guided flow controller and integrated route start path.
- No live HealthKit sampling layer exists yet.

## Recommended Pipeline Architecture

1. HR Session Manager
- Starts/stops live HR collection based on guided flow state transitions.
- Owns acquisition lifecycle and error states.

2. Sample Stream Adapter
- Converts raw sensor callbacks into normalized `HRSample` records.
- Includes timestamp, bpm value, source quality marker.

3. Pipeline Buffer + Observer Interface
- Appends samples to in-memory ring buffer during session.
- Emits sample events to subscribers (future metrics engine).

4. Telemetry Flags for Data Quality
- Track gaps, stale sample intervals, and out-of-range values.
- Expose quality counters for phase 4/verification.

## Risk Areas and Controls

- Risk: Sample cadence variability causes fragile assumptions.
  - Control: timestamp-window logic, never fixed-sample-count assumptions.
- Risk: Acquisition starts before permission is actually ready.
  - Control: explicit preflight permission state check and fail-fast result.
- Risk: Pipeline silently drops samples.
  - Control: append + emit counters and tests for delivery integrity.

## Planning Guidance

- Split plans into: models/interfaces, acquisition lifecycle, pipeline quality/telemetry + tests.
- Keep HealthKit wrapper behind protocol so tests remain deterministic.
- Ensure this phase ends with integration tests around start/stop and sample delivery.

## Ready Signals for Phase 4

- Reliable sample stream exists with time-indexed samples.
- Quality flags expose missing/noisy intervals.
- Metrics engine can consume stream without changing acquisition internals.
