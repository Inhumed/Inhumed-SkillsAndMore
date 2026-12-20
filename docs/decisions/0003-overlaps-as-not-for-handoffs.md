# 0003. Keep overlapping thinking skills separate, joined by "Not for" handoffs

- **Date:** 2026-12-19 (recorded 2026-12-20)
- **Status:** Accepted
- **Replaces:** none

## Context
requirements-clarification, implementation-planning, troubleshooting, competing-hypotheses and devils-advocate-review touch the same ground: all of them question assumptions and look for evidence. A merged skill would be easier to find but would break "one skill, one job" in `skill-authoring`.

## Decision
Keep the five skills separate. Each description ends with "Not for ... (use <partner>)", and each body names the skill that takes over where its job ends. troubleshooting calls competing-hypotheses at its isolate step instead of repeating it.

## Alternatives considered
- **Merge into one "analysis" skill:** one load, but over the word budget and with no clear trigger.
- **Drop the smaller ones:** fewer skills, but loses the stage-specific checks (brief, plan, root cause, review).
- **Do nothing (separate skills with no pointers):** two skills could load for the same prompt with no rule for which leads.

## Consequences
- Each skill stays short and loads only at its stage.
- Every new thinking skill must add "Not for" pointers both ways, or the handoffs drift.
- Repeated reminders (approval, member data) are allowed so each skill works pasted alone; they point back to governance or phi-safety.
