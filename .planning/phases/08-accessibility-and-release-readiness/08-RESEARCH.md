# Phase 8 Research: Accessibility and Release Readiness

## Phase Scope

- Phase: 8 - Accessibility and Release Readiness
- Goal: Make UX readable/plain-language and prepare first release
- Requirements: QUAL-02, QUAL-04

## What Must Be True by End of Phase

1. In-session and supporting prompts use concise, plain-language copy appropriate for quick watch glances.
2. A first-run explanation flow exists and teaches the protocol in non-technical language before session start.
3. A release-readiness checklist and basic QA script exist for repeatable pre-release verification.
4. Accessibility/readability changes are regression-protected where practical (copy contracts, route wiring, basic flows).

## Inputs Available from Previous Phases

- `FirstRunCopy` already centralizes home screen title/subtitle/helper/start CTA.
- Guided session prompts are rendered through `GuidedPromptFormatter` and `GuidedFlowStep`.
- Permission and recovery messaging is represented as testable view models.
- Coordinator-based routing supports adding a new route (used recently for recovery prompt).
- Core logic/test suites are now broad and stable (85 passing tests after Phase 7).

## Accessibility / Readability Strategy (QUAL-02)

### Keep changes model-level and testable

- Improve readability via copy and formatting contracts (titles, instructions, helper text, countdown, phase summary).
- Avoid framework-specific font/layout work in this package-level architecture; represent readability intent in view models/copy policies.
- Add lightweight constraints/checks where useful:
  - concise labels
  - plain-language wording
  - consistent action naming

### High-impact surfaces

- Home/first-run copy (`FirstRunCopy`, `HomeViewModel`)
- Guided prompts (`GuidedFlowStep`, `GuidedPromptFormatter`, `GuidedSessionView`)
- Permission/recovery prompts (`PermissionFlowViewModel`, `PermissionRecoveryViewModel`, `RecoveryPromptViewModel`)

## First-Run Explanation Strategy (QUAL-04)

### Route + view-model contract

- Add a dedicated first-run explanation route/view model with:
  - what the protocol does
  - step overview in plain language
  - what user needs (watch + HR access)
  - clear CTA to continue
- Integrate with `AppCoordinator` and `HomeView` without breaking one-tap start after first acknowledgment.

### Persistence scope

- For v1 package architecture, an in-memory or injectable first-run state store is sufficient if it keeps behavior deterministic and testable.
- If persistent storage is deferred, note explicitly in summary/checklist and preserve a seam for later real storage.

## Release Readiness Strategy

### Checklist deliverables

- Permission states and messaging verification
- Interruption/recovery path checks
- Results/history review checks
- Basic on-watch manual QA steps
- Known limitations / deferred items (e.g., iPhone companion, packaging/distribution specifics if outside current package scope)

### Keep docs actionable

- Prefer concise checklist + smoke script over broad release prose.
- Include exact commands already used successfully (e.g., `swift test`) plus manual watch-device validation prompts.

## Risks and Mitigations

- **Risk:** “Accessibility” work becomes vague because current package lacks UI framework layout/font controls.
  - **Mitigation:** Define/readability contract work at copy/view-model level and document framework-level follow-up expectations clearly.
- **Risk:** First-run flow breaks one-tap start path.
  - **Mitigation:** Add explicit route tests for first-run vs returning-user behavior.
- **Risk:** Release checklist becomes stale immediately.
  - **Mitigation:** Tie checklist items to existing artifacts/tests and keep it short and concrete.

## Planning Guidance

- Plan 01: Readability/plain-language copy contract refinements + tests across guided/permission/recovery/home prompts.
- Plan 02: First-run explanation route/view + coordinator/home integration + tests.
- Plan 03: Release checklist + basic QA script docs + final regression/readiness verification support tests.

## Ready Signals for Project Completion

- User-facing prompts read clearly and consistently on watch-oriented flows.
- New users receive a first-run explanation before starting.
- A repeatable release checklist/QA script exists for final validation and future iterations.

