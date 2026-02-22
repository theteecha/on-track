# Feature Research: Recovery HR Protocol App

## Table Stakes (Expected)

### Guided Session Flow

- One-tap start from watch.
- Step-by-step prompts matching the protocol sequence.
- Clear phase timer and next-action guidance.

### Heart Rate Capture

- Continuous capture during active phases.
- Automatic HR 1 (2-min average).
- Automatic HR 2 (post-stand peak).
- Automatic HR 3 (lowest value after peak).
- Automatic HR 4 (final 1-min average).

### Results

- Numbered display of HR 1-4 immediately after session.
- Timestamp and basic context for each session.

### History

- Browse past sessions.
- Open a session and view HR 1-4 again.

## Differentiators (Useful but Not Required for v1)

- Trend view over time (weekly/monthly recovery direction).
- Context tags (sleep quality, workout type, soreness).
- Alerts when recovery pattern significantly changes.
- iPhone companion dashboard with deeper review.

## Anti-Features (Deliberately Avoid in v1)

- Social feed, competition, and sharing mechanics.
- Real-time coaching recommendations that imply medical advice.
- Multi-wearable integrations outside Apple Watch.

## Complexity Notes

| Feature Area | Complexity |
|--------------|------------|
| Guided timers/prompts | Low |
| HR capture reliability and phase boundaries | High |
| HR2/HR3 detection from noisy stream | High |
| History storage and retrieval | Medium |
| iPhone companion sync | Medium |

## Dependencies Between Features

- Reliable HR stream is required before trustworthy HR 1-4 calculations.
- Session state machine is required before prompts, timers, and calculations can be considered stable.
- Persistence should be added after calculation correctness is validated.
