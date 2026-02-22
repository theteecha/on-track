# Recovery HR Watch Protocol v1 Release Checklist

## Scope

This checklist is for validating the current watch-first recovery protocol app before a v1 test/release build.

It covers:
- permissions and startup behavior
- guided protocol flow readability and prompts
- interruption recovery (resume/restart)
- results and history review flows
- automated regression verification

## Automated Checks

- [ ] Run `swift test`
- [ ] Confirm all tests pass (current baseline should include onboarding, recovery, metrics, results, and history suites)
- [ ] Review failures before any manual QA run

Recommended suites to spot-check if making UX-only changes:
- `swift test --filter AppShellLaunchTests`
- `swift test --filter GuidedProtocolIntegrationTests`
- `swift test --filter RecoveryRouteIntegrationTests`
- `swift test --filter ResultsExperienceIntegrationTests`

## Permission Flow

- [ ] Home/start experience is understandable before requesting access
- [ ] Permission request copy clearly explains why heart rate access is needed
- [ ] Denied state shows retry guidance in plain language
- [ ] Restricted state clearly explains that heart rate data cannot be shared
- [ ] Ready state confirms the user can start

## Guided Protocol Flow

- [ ] Start action is clear (`Start Recovery`)
- [ ] Guided prompts are readable at a glance (short countdown + plain-language phase summaries)
- [ ] Countdown labels render consistently (for example `1:05 left`)
- [ ] Phase transitions remain deterministic and haptic/feedback flow still works
- [ ] Completion still routes to results

## Interruption Recovery

- [ ] Interrupted session can show a recovery prompt
- [ ] Recovery prompt offers `Resume` and `Restart` when resumable
- [ ] Restart-only fallback is shown when resume is unsafe
- [ ] Resume restores the correct guided step and countdown
- [ ] Restart returns user to Step 1 safely

## Results and History

- [ ] Results screen still shows HR 1-4 labels and values after completion
- [ ] Status (`Complete` / `Low Data`) remains visible and correct
- [ ] Timestamp formatting remains deterministic in tests and readable in UI
- [ ] Completed sessions can be reopened from history
- [ ] History detail matches results summary shape

## First-Run Explanation (Phase 8)

- [ ] First-run users are routed to the explanation screen before guided session start
- [ ] Explanation copy is plain-language and references HR 1-4 in non-technical terms
- [ ] Continue action proceeds into guided flow
- [ ] Returning-user path can still start guided flow without extra friction

## Known v1 Constraints (Expected)

- [ ] watchOS UI layout/font/accessibility modifiers are represented in model/copy contracts in this package, not full platform UI implementation here
- [ ] iPhone companion is still deferred to v2
- [ ] First-run explanation persistence is currently provided by an injectable store seam (in-memory implementation available for tests)

## Release Decision

- [ ] Block release if any automated regression suite fails
- [ ] Block release if interruption recovery routes incorrectly or loses session state on resume
- [ ] Block release if first-run explanation prevents users from starting a session
- [ ] Proceed only after completing the manual QA script in `docs/BASIC_QA_SCRIPT.md`

