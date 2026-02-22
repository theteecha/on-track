# Pitfalls Research: Recovery HR Protocol on Apple Watch

## Pitfall 1: Treating Sensor Samples as Perfectly Timed

- Warning signs:
  - Assumes fixed sample interval.
  - Missing samples break calculations.
- Prevention:
  - Use timestamp-window logic (time ranges), not sample counts.
  - Compute averages over actual timestamps present.
- Phase impact:
  - Address in foundation and metrics phases.

## Pitfall 2: Ambiguous HR2/HR3 Definitions

- Warning signs:
  - Different sessions yield inconsistent HR2/HR3 due to loose boundaries.
- Prevention:
  - Define exact detection windows and lock rules in code comments/tests.
  - Example: HR2 only during "stand and rise" interval; HR3 only after HR2 lock.
- Phase impact:
  - Address in metrics algorithm phase.

## Pitfall 3: Overloading the Watch UI

- Warning signs:
  - Too much text or tiny controls during active recovery.
- Prevention:
  - Keep one primary action per screen.
  - Use concise prompts and haptic cues.
- Phase impact:
  - Address in prompt UI and accessibility phases.

## Pitfall 4: Weak Interruption Handling

- Warning signs:
  - App resumes in wrong phase after wrist-down/system interruption.
- Prevention:
  - Persist current phase/time checkpoint during session.
  - Provide explicit resume/restart choice.
- Phase impact:
  - Address in orchestration and quality-hardening phases.

## Pitfall 5: History Without Trust Metadata

- Warning signs:
  - User sees values but cannot tell if session quality was poor.
- Prevention:
  - Store validity flags (for example: "insufficient data", "interrupted").
  - Surface a simple quality label in session detail.
- Phase impact:
  - Address in persistence/history phase.
