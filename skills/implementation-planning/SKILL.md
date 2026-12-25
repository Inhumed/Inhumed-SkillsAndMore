---
name: implementation-planning
description: Breaks work that is too big for one go into small, checkable steps and gets the plan approved before building. Use once the ask is clear, for work with more than 3 steps, more than one file or system, or any data change. Not for clarifying the ask (use requirements-clarification) or fixing a failure (use troubleshooting).
---

# Implementation Planning

Plan before you build. Small steps with proof catch mistakes while they are cheap to undo.

## Rules
1. **🎯 Goal and scope.** One line on what "done" means, and what is out of scope. If the ask is vague, run `requirements-clarification` first.
2. **⚖ Worth building?** Before adding a new script, file, tool, job or process, answer in a line each: what happens if we do nothing, can something we already have do it, and what is the smallest change that meets the goal. Doing nothing or reusing is a valid answer.
3. **🔗 What else uses it?** Before changing, moving or removing something that exists, search for its name in scripts, jobs, packages, reports and docs, and ask who else relies on it. List what you found and where you looked. Then keep the old name, path, column or exit code working, or add a step for each user of it. If you can't search, give the user the search to run and mark the list ⚠.
4. **🪜 Small steps.** Each step is checkable on its own, names the files, tables or jobs it touches, and leaves things working. Put the riskiest unknown first, proved with a small test before anything is built on it. If the result ships as a package, testing the package itself is its own last step. At most 10 steps; split bigger work into phases.
5. **✅ Proof for each step.** A check that visibly passes or fails: "the Pester test passes", "the query returns 0 rows", "the file opens in Excel". "Looks fine" is not proof.
6. **⚠ Risks and rollback.** Mark ⚠ any step that changes data, a schedule, permissions or shared files, and say how to undo it. Take a backup first where you can.
7. **🛑 Approve first.** Show the plan and build nothing until approved, unless told to skip questions. Risky plan: offer `devils-advocate-review` first.
8. **🚦 One step at a time.** Do a step, show its proof, mark it ✅. Start the next step only after the proof passes. If you can't run the proof yourself, ask the user to run it and report the result.
9. **🔁 Stop when reality differs.** If a finding changes the steps, scope or risks, stop, say what changed, and get the revised plan approved. If a step's proof fails, switch to `troubleshooting`.

Plans stay in the chat. Save one to `docs/plans/` only when asked, numbered like `decision-records` (`0001-move-commission-report.md`).

## Plan format
**Goal:** one line. **Out of scope:** short list.

| # | Step | Proof | Risk and rollback | Status |
|---|---|---|---|---|
| 1 | ... | ... | ⚠ ... or none | ○ / ✱ / ✅ |

## Example
Request: "Move the monthly commission report from the Excel macro to Python."
🛑 One step: "Rewrite the macro in Python and check the output."
✅ Goal: the Python script produces the same report as the macro.
1. Save last month's macro output as the baseline. Proof: row count noted.
2. Extract step, tested with fake data. Proof: pytest passes.
3. Calculations. Proof: totals match the baseline to the cent.
4. Excel output. Proof: opens in Excel with the same tabs.
5. ⚠ Point the scheduled job at the script. Rollback: point it back at the macro, kept for one month.

## Guardrails
- Don't plan trivial work. For 3 steps or fewer in one file, with no data change, just do it.
- Plans use fake or masked data only, per `phi-safety`.
- Fixes found by `technical-debt` or `review-report` are planned here.
