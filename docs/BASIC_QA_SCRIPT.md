# Basic QA Script (On-Watch Manual Test)

## Goal

Validate the core user experience end-to-end on Apple Watch in plain language:
- first-run explanation
- guided recovery flow
- interruption recovery
- results review
- history reopen

## Before You Start

- Make sure the watch app build is installed and launches
- Make sure heart rate permission can be granted for testing
- Wear the watch snugly enough to read heart rate
- Have a few minutes available to step through prompts

## Pass 1: First-Run and Start Flow

1. Launch the app.
2. Confirm the home screen copy is easy to understand.
3. Tap `Start Recovery`.
4. Confirm the first-run explanation appears (for a first-time user state).
5. Read through the explanation and confirm it clearly describes HR 1-4 in plain language.
6. Tap `Continue`.
7. Confirm the app proceeds into the guided session flow.

Expected result:
- First-run explanation appears before guided flow.
- Continue enters the guided session successfully.

## Pass 2: Guided Prompts and Readability

1. Start or restart the guided session.
2. Confirm each prompt is readable at arm's length.
3. Check countdown labels look short and clear (for example `0:45 left`).
4. Check phase summary text is understandable (not raw enum names).
5. Advance through a few steps and confirm prompts update cleanly.

Expected result:
- Prompt text is concise and understandable.
- Countdown and step summaries are easy to scan quickly.

## Pass 3: Interruption Recovery (Resume)

1. Start a guided session and advance at least one step.
2. Interrupt the session (simulate app/background interruption as available in your test setup).
3. Return to the app/recovery flow.
4. Confirm the recovery prompt appears.
5. Tap `Resume`.
6. Confirm the app returns to the same step with an appropriate countdown.

Expected result:
- Recovery prompt appears.
- Resume returns to the interrupted step safely.

## Pass 4: Interruption Recovery (Restart)

1. Reach the recovery prompt again (or use a restart-only scenario if available).
2. Tap `Restart`.
3. Confirm the session returns to Step 1 and starts safely.

Expected result:
- Restart begins the guided protocol from Step 1.
- No stale countdown or stale step text remains.

## Pass 5: Results and History Review

1. Complete a guided session (or use a test/fixture-supported path in your app shell).
2. Confirm results appear immediately.
3. Verify HR 1, HR 2, HR 3, and HR 4 labels are visible.
4. Verify status and timestamp are visible.
5. Open History.
6. Select the most recent entry.
7. Confirm the history detail view matches the results summary structure.

Expected result:
- Results render clearly after completion.
- History entry reopens with the same HR 1-4 summary format.

## Failure Notes (Record if Seen)

Record any issues with:
- unreadable copy or cramped labels
- incorrect route transitions
- resume/restart restoring the wrong step
- missing results/history entries
- confusing first-run explanation language

## Final QA Signoff

- [ ] First-run explanation works
- [ ] Guided prompts are readable
- [ ] Resume works
- [ ] Restart works
- [ ] Results display correctly
- [ ] History reopen works

