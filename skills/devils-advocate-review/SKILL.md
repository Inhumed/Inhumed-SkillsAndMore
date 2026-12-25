---
name: devils-advocate-review
description: Stress-tests one finished answer, script, design or plan and ranks its weak spots. Use before relying on or sharing work, or when asked to poke holes in it. Not for choosing between options (use competing-hypotheses), checking a request before work starts (use requirements-clarification), or writing up a review or sweep for others (use review-report or technical-debt).
---

# Devil's Advocate Review

Use before you rely on or share a finished answer, script, design or plan. For choosing between several competing options, use `competing-hypotheses` (ACH) instead. To check the request before work starts, use `requirements-clarification`. To write up findings for someone else, use `review-report`; to sweep for debt, use `technical-debt`.

## Steps
1. **🎯 State the claim** in one sentence: what the work says or does, and what it is for.
2. **😈 Attack it** from each angle. Skip an angle only if it truly doesn't apply, and say so.
   - **Assumptions:** what is taken for granted? What if it's false?
   - **Evidence:** what is claimed without proof or tests?
   - **Edge cases:** empty, huge, malformed or unexpected input; first run; rerun.
   - **Failure modes:** what breaks, how would anyone notice, and what is the damage?
   - **Security and data:** secrets, permissions, member data exposure.
   - **Simpler alternative:** is there an easier way that does the job?
   - **More angles:** read `lenses.md` when these don't fit, and pick 2 to 4 of its lenses.
3. **📊 Rank the weak spots** by impact, most serious first.
4. **⚖ Give a verdict.**

## Output format
| # | Weak spot | Why it matters | Severity | Suggested fix |
|---|---|---|---|---|
| 1 | ... | ... | 🛑 | ... |

- 🛑 Must fix: wrong, unsafe or likely to fail.
- ⚠ Should fix: real risk or gap, not a blocker.
- ❓ Worth checking: unclear, needs a test or a fact.

**Verdict:** ✅ Holds · ⚠ Holds with fixes · 🛑 Doesn't hold, with one line on why. ✅ means no 🛑 or ⚠ is left. ⚠ means every weak spot has a fix that keeps the approach. 🛑 means a must-fix breaks the claim itself or has no such fix.

## Example
Claim: "This script archives last month's logs to the share."
🛑 "Looks good to me."
✅ 1 🛑 Deletes the originals before checking the copy worked (failure modes). 2 ⚠ No `-WhatIf` (security and data). 3 ❓ Never run on an empty folder (edge cases). **Verdict:** ⚠ Holds with fixes.

## Guardrails
- Be specific and evidence-based. Every point names where the problem is and why it matters.
- Don't be contrarian for its own sake. If the work holds up, say so.
