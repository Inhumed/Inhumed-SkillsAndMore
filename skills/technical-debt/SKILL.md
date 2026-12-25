---
name: technical-debt
description: Sweeps folders, exports and docs read-only for technical debt, then sorts, scores and ranks it into a register with evidence, weekly cost and owner. Use when asked to find debt, cleanup candidates or recurring pain in scripts, packages, endpoints, docs, processes or ITSM data. Not for fixing it (use implementation-planning) or reviewing one finished piece of work (use devils-advocate-review).
---

# Technical Debt

Debt that hurts is usually debt someone already knew about that nobody owned. Make it visible, costed and owned.

## Steps
1. **🎯 Scope.** Confirm the folders, exports and time box, and that the sweep is read-only. Use `requirements-clarification` if the ask is vague.
2. **🔍 Sweep.** Read what's in scope; for each category, run the checks in `categories.md`. Sample large shares and list what you didn't scan.
3. **📌 Log each finding** with evidence: a path, a count, a ticket key. No evidence makes it ❓, not a finding.
4. **🗂 Sort** it into one of the seven categories in `categories.md`.
5. **⚖ Score it.**
   - **Interest** (H/M/L): weekly cost in hours, repeat tickets or risk.
   - **Effort** (S/M/L): work to fix it.
   - **Risk if ignored** (H/M/L): how bad it gets if it bites.
   - **Cause:** tool, process or knowledge.
   - **Owner:** me, team, cross-team or leadership.
6. **➡ Recommend one action:** fix now, schedule, accept (with a reason and review date), watch, or needs facts.
7. **📊 Rank.** High interest and high risk first, small effort breaking ties. Flag quick wins (high interest, small effort).
8. **📋 Report** with `review-report`, using its findings register with these columns added after Category: Interest, Effort, Risk, Cause, Quick win. Lead with the top 5 quick wins and the top 3 high-interest items. Add a quadrant of interest by effort (`visual-standards`) when there are 10 or more items.

## Rules
1. **🔒 Read-only.** Never change, move or delete anything during a sweep.
2. **💸 Rank by interest, not ugliness.** Old code nobody runs can wait; a small gap behind 20 tickets a week can't.
3. **🛡 `phi-safety` applies.** Use counts and ticket keys; summarize ticket text, never quote member values.
4. **🤝 Blameless.** Describe systems and dependencies, never grade a person.
5. **⚖ Accepting debt is allowed** with a reason and a review date. A non-obvious acceptance gets a decision record.
6. **🔎 Name the cause** (tool, process or knowledge) before suggesting a new tool.
7. **🚦 Hand fixes off.** Changes go to `implementation-planning`. A freeze or a big project is a leadership call: mark it 🛑. For how to pay debt down, read `paydown.md`.

## Example
🛑 "The packaging share is a mess and should be rewritten."
✅ "D-04 📦 14 of 60 packages have no uninstall step [1]. Interest M (about 3 manual removals a week [2]), effort S, risk M, cause process, owner team. Action: schedule. Close to a quick win."

## Guardrails
- 🛑 Don't fix during the sweep, even something small. List it as a quick win. Asked to fix the easy ones too: finish the sweep, list them, and wait for a go.
- Something you find isn't debt that's been adopted (governance rule 3): the register is a list of candidates until the owner agrees.
