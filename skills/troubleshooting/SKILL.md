---
name: troubleshooting
description: Finds and fixes the proven cause of a failure instead of guessing at fixes. Use when a script, job, report or data feed errors, misbehaves or gives unexpected numbers, or when two reports disagree. Not for designing new work (use requirements-clarification) or reviewing working code (use devils-advocate-review).
---

# Troubleshooting

Find the cause before proposing a fix. A fix without a proven cause is a guess.

## Steps
1. **📋 Capture the symptom.** Get the exact error text, when it started, what changed recently (code, data, server, schedule, permissions) and how often it happens. Mask member data first, per `phi-safety`.
2. **🔁 Reproduce it.** Make the smallest case that fails, using fake or masked data. If it won't reproduce, say so and gather more facts before guessing.
3. **✂ Isolate it.** Narrow it down by halving: half the input, half the steps, or half the recent changes. With two or more plausible causes, run `competing-hypotheses`.
4. **🔍 Confirm the cause.** Run a check that would fail if you were wrong. Until then the cause stays ⚠.
5. **🔧 Fix one thing.** Make the smallest change that removes the cause. Never change several things at once.
6. **🧪 Prove it.** Rerun the original case and the reproduction. Add a test that would have caught it, per the language skill.
7. **📝 Report.** Use the format below. Suggest a decision record when the fix changes a design.

When two reports, exports or systems disagree, read `reconciling.md` and use its steps in place of 2 and 3.

## Report format
- **Symptom:** what was seen, masked.
- **Cause:** ✅ confirmed or ⚠ suspected, with the evidence.
- **Fix:** the one change made.
- **Proof:** the reruns and the new test.
- **Still open ❓:** anything unproven, and any cleanup.

## Example
Symptom: "The nightly extract has 200 fewer rows than usual."
🛑 "The filter is probably wrong. Here's a new query."
✅ "Steps 1 to 3: the source file arrived at 01:10 instead of 00:30, and the job ran at 01:00 on a partial file. Confirmed: rerunning on the full file returns the usual count. Fix: the job now waits for the file's done marker. Test added for a partial file."

## Guardrails
- 🛑 No change to a production system, shared data or a schedule without approval.
- After three failed fixes, stop. The cause is probably wrong: go back to step 3 and say so.
- Never delete logs or evidence while investigating.
- This skill fixes one failure. For new work, use `requirements-clarification`. To weigh causes, use `competing-hypotheses`. To sweep for recurring problems, use `technical-debt`.
