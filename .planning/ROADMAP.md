# Roadmap: Recovery HR Watch Protocol

**Created:** 2026-02-22
**Source Requirements:** .planning/REQUIREMENTS.md
**Depth:** comprehensive

## Summary

- Total phases: 8
- v1 requirements: 24
- Mapped requirements: 24
- Unmapped requirements: 0

## Phase Plan

| # | Phase | Goal | Requirements | Success Criteria |
|---|-------|------|--------------|------------------|
| 1 | Foundation and Feasibility ✓ (2026-02-22) | Establish watch-first app shell, permissions, and on-device viability | PLAT-01, PLAT-02, PLAT-03 | 3 |
| 2 | Guided Protocol Flow ✓ (2026-02-22) | Deliver one-tap start and phase-by-phase guided watch experience | GUID-01, GUID-02, GUID-03, GUID-04, GUID-05 | 4 |
| 3 | Live HR Data Pipeline ✓ (2026-02-22) | Acquire reliable live HR stream for protocol windows | HR-01 | 3 |
| 4 | HR Metric Engine ✓ (2026-02-22) | Compute HR 1-4 and invalid-session logic deterministically | HR-02, HR-03, HR-04, HR-05, HR-06 | 4 |
| 5 | Results Experience ✓ (2026-02-22) | Show clear numbered outcomes immediately after each session | RSLT-01, RSLT-02, RSLT-03 | 3 |
| 6 | History and Review ✓ (2026-02-22) | Persist sessions and allow easy revisit of prior entries | HIST-01, HIST-02, HIST-03 | 3 |
| 7 | Reliability and Test Coverage ✓ (2026-02-22) | Harden interruption handling and verify core logic with tests | QUAL-01, QUAL-03 | 3 |
| 8 | Accessibility and Release Readiness ✓ (2026-02-22) | Make UX readable/plain-language and prepare first release | QUAL-02, QUAL-04 | 3 |

## Phase Details

### Phase 1: Foundation and Feasibility
Goal: Establish watch-first app shell, permissions, and on-device viability.
Requirements: PLAT-01, PLAT-02, PLAT-03
Success criteria:
1. App launches on target watchOS baseline and enters a usable home screen.
2. Health permissions flow is understandable and recoverable if denied.
3. A full dry-run session can start on watch without requiring active iPhone connection.

### Phase 2: Guided Protocol Flow
Goal: Deliver one-tap start and phase-by-phase guided watch experience.
Requirements: GUID-01, GUID-02, GUID-03, GUID-04, GUID-05
Success criteria:
1. User starts session with one primary action from home screen.
2. Protocol phases follow the exact user-provided order without skipping.
3. Each phase displays clear instruction text and countdown state.
4. Phase transitions emit visible and haptic prompts.

### Phase 3: Live HR Data Pipeline
Goal: Acquire reliable live HR stream for protocol windows.
Requirements: HR-01
Success criteria:
1. HR collection starts/stops with session lifecycle.
2. Sample timestamps are captured and available to metrics engine.
3. Missing/noisy data conditions are observable for later validity checks.

### Phase 4: HR Metric Engine
Goal: Compute HR 1-4 and invalid-session logic deterministically.
Requirements: HR-02, HR-03, HR-04, HR-05, HR-06
Success criteria:
1. HR 1 and HR 4 average windows compute correctly from timestamped samples.
2. HR 2 peak and HR 3 post-peak low follow explicit algorithm boundaries.
3. Invalid sessions are marked with a specific reason when criteria fail.
4. Algorithm outputs are stable across repeat test fixtures.

### Phase 5: Results Experience
Goal: Show clear numbered outcomes immediately after each session.
Requirements: RSLT-01, RSLT-02, RSLT-03
Success criteria:
1. Completion navigates user directly to results screen.
2. HR 1-4 values are clearly labeled and easy to read.
3. Session timestamp/status are visible alongside values.

### Phase 6: History and Review
Goal: Persist sessions and allow easy revisit of prior entries.
Requirements: HIST-01, HIST-02, HIST-03
Success criteria:
1. Completed sessions are stored locally and survive app relaunch.
2. History list shows date/time and validity label for each entry.
3. Opening a past entry displays the same HR 1-4 summary format as completion view.

### Phase 7: Reliability and Test Coverage
Goal: Harden interruption handling and verify core logic with tests.
Requirements: QUAL-01, QUAL-03
Success criteria:
1. Interrupted sessions support user choice to resume or restart safely.
2. Unit tests cover phase timing and HR1-4 computation rules.
3. Regression test suite passes for core session state transitions.

### Phase 8: Accessibility and Release Readiness
Goal: Make UX readable/plain-language and prepare first release.
Requirements: QUAL-02, QUAL-04
Success criteria:
1. In-session prompts are readable at arm's length and use concise language.
2. First-run explanation screen teaches the protocol in plain language.
3. Release checklist (permissions, failure states, basic QA script) is complete.

## Requirement Coverage Validation

| Check | Status |
|-------|--------|
| Every v1 requirement mapped to exactly one phase | Pass |
| Any unmapped v1 requirements | None |
| Any phase without requirements | None |

---
*Last updated: 2026-02-22 after phase 8 execution*
