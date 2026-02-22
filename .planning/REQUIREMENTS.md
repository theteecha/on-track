# Requirements: Recovery HR Watch Protocol

**Defined:** 2026-02-22
**Core Value:** Run one guided recovery protocol on Apple Watch with minimal manual effort and reliable HR 1-4 results every time.

## v1 Requirements

### Platform Foundation

- [ ] **PLAT-01**: User can install and launch the app on supported Apple Watch models.
- [ ] **PLAT-02**: User can grant and review heart-rate permissions in-app with plain-language guidance.
- [ ] **PLAT-03**: User can run the full protocol on watch without requiring an active iPhone connection.

### Guided Protocol

- [ ] **GUID-01**: User can start a recovery session with one primary Start action.
- [ ] **GUID-02**: App guides user through protocol steps in the defined order with on-watch instructions.
- [ ] **GUID-03**: App shows countdown/timing cues for each timed phase.
- [ ] **GUID-04**: App prompts user clearly when to lie down, stand, and remain standing.
- [ ] **GUID-05**: App notifies user at each phase transition using visible and haptic cues.

### Heart Rate Capture and Computation

- [ ] **HR-01**: App captures heart-rate samples during required measurement windows.
- [ ] **HR-02**: App computes HR 1 as average HR across the 2-minute collection window.
- [ ] **HR-03**: App computes HR 2 as highest HR during post-stand rise window.
- [ ] **HR-04**: App computes HR 3 as lowest HR after HR 2 is reached within defined recovery window.
- [ ] **HR-05**: App computes HR 4 as average HR across final 1-minute window.
- [ ] **HR-06**: App marks a session invalid with a clear reason when data quality is insufficient.

### Results and Review

- [ ] **RSLT-01**: User can view session results immediately after completion.
- [ ] **RSLT-02**: Results screen shows clearly labeled values for HR 1, HR 2, HR 3, and HR 4.
- [ ] **RSLT-03**: Results screen includes session timestamp and completion status.

### History

- [ ] **HIST-01**: User can browse a list of past sessions on watch.
- [ ] **HIST-02**: User can open a past session and view HR 1-4 values.
- [ ] **HIST-03**: History entry shows date/time and validity label (for example: Complete, Interrupted, Low Data).

### Reliability and Usability

- [ ] **QUAL-01**: Session can recover safely from interruptions by resuming or restarting with user choice.
- [ ] **QUAL-02**: In-session UI remains readable at arm's length with concise prompts.
- [ ] **QUAL-03**: Core logic for phase timing and HR calculations is covered by automated tests.
- [ ] **QUAL-04**: App includes a plain-language first-run explanation of the protocol for non-technical users.

## v2 Requirements

### iPhone Companion (Deferred)

- **IOS-01**: User can review watch session history from iPhone app.
- **IOS-02**: User can view simple trend summaries across sessions.
- **IOS-03**: Watch and iPhone session history stay synchronized.

### Expanded Insights (Deferred)

- **TRND-01**: User can compare current session versus rolling 7-day baseline.
- **TRND-02**: User can add optional session notes (sleep, soreness, workout type).

## Out of Scope

| Feature | Reason |
|---------|--------|
| Social sharing or leaderboards | Not needed for solo recovery workflow in v1 |
| AI coaching or medical recommendations | High risk/complexity; outside initial measurement goal |
| Non-Apple wearable integration | Focus on Apple Watch reliability first |
| Cloud account system | Local-first history is sufficient for initial release |

## Traceability

| Requirement | Phase | Status |
|-------------|-------|--------|
| PLAT-01 | Phase 1 | Complete |
| PLAT-02 | Phase 1 | Complete |
| PLAT-03 | Phase 1 | Complete |
| GUID-01 | Phase 2 | Complete |
| GUID-02 | Phase 2 | Complete |
| GUID-03 | Phase 2 | Complete |
| GUID-04 | Phase 2 | Complete |
| GUID-05 | Phase 2 | Complete |
| HR-01 | Phase 3 | Complete |
| HR-02 | Phase 4 | Complete |
| HR-03 | Phase 4 | Complete |
| HR-04 | Phase 4 | Complete |
| HR-05 | Phase 4 | Complete |
| HR-06 | Phase 4 | Complete |
| RSLT-01 | Phase 5 | Complete |
| RSLT-02 | Phase 5 | Complete |
| RSLT-03 | Phase 5 | Complete |
| HIST-01 | Phase 6 | Complete |
| HIST-02 | Phase 6 | Complete |
| HIST-03 | Phase 6 | Complete |
| QUAL-01 | Phase 7 | Complete |
| QUAL-03 | Phase 7 | Complete |
| QUAL-02 | Phase 8 | Complete |
| QUAL-04 | Phase 8 | Complete |

**Coverage:**
- v1 requirements: 24 total
- Mapped to phases: 24
- Unmapped: 0

---
*Requirements defined: 2026-02-22*
*Last updated: 2026-02-22 after phase 8 execution*
