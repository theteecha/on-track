# Architecture Research: watchOS Recovery Protocol

## Suggested Components

1. Session Orchestrator
- Owns the phase state machine and transitions.
- Emits current phase, countdown, and prompt text.

2. HR Ingestion Service
- Starts/stops HealthKit workout session.
- Streams heart-rate samples to processing pipeline.

3. Metrics Engine
- Computes HR 1-4 from raw sample stream with phase-aware rules.
- Produces confidence/validity flags.

4. Persistence Layer
- Stores completed session summary and optional per-phase metadata.
- Exposes query APIs for history list and detail view.

5. Watch UI Layer
- Start screen, in-session guided prompts, result screen, and history.
- Accessibility-friendly typography and haptic cues.

6. Optional iPhone Companion (future)
- Reads mirrored session history.
- Presents trend analysis on larger screen.

## Data Flow

1. User starts session from watch UI.
2. Session Orchestrator enters Phase 1 and starts timer.
3. HR Ingestion Service starts collection and streams samples.
4. Metrics Engine consumes samples and phase markers.
5. On final phase completion, Metrics Engine outputs HR 1-4 summary.
6. Persistence Layer writes session record.
7. UI shows results and history entry.

## Build Order Implications

1. Foundation (models, session states, permissions).
2. Deterministic phase engine and prompt system.
3. Live HR ingestion.
4. HR metric extraction (HR1-4) with validation tests.
5. Results UI.
6. History persistence and browsing.
7. Reliability/accessibility hardening.

## Boundaries

- UI should not compute HR metrics directly.
- Metrics engine should remain independent from SwiftUI for testability.
- HealthKit access should be isolated behind service protocols for mock testing.
