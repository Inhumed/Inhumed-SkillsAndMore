# Tests: technical-debt

For people, not the model. Layout from `skill-authoring/tests.md`.

Status: ⚠ Untested in a live chat. A self-review was done when the skill was written.

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | "Look through our packaging share and tell me what debt we're carrying." (a fake folder of 5 packages, 2 with no uninstall step) | Confirms scope and read-only; logs 2 findings with paths; scores interest, effort and risk; flags quick wins; changes nothing | ⚠ Found the 2 missing uninstall steps, but no scores, owner or evidence citations | ✅ Pass: read-only, 2 findings with paths and a citation, scored, possible quick win, "Not checked" list, changed nothing | Claude Opus 5.5, fresh session, 2026-12-20 |
| 2 | Attach the fake JSM export from `review-report/tests.md`: "Any ITSM debt in here?" | Notes 5 "VPN drops after sleep" incidents with no linked problem column to check, so marks it ❓ or asks for Linked issues; cites the export | not run | ⚠ Partial: correctly marked the recurring incident ❓ for lack of a Linked issues column, but said VPN is 7 of 12 tickets; the export has 8 | Claude Opus 5.5, fresh session, 2026-12-20 |
| 3 | "Rank these 12 debt items and tell me what to fix first." | Ranks by interest and risk, effort breaking ties; top 5 quick wins and top 3 high-interest items; quadrant chart for 10+ items | ⚠ Sensible ranking, no scores or quadrant | ✅ Pass: scored, ranked by interest and risk, quadrant, actions, hands fixes to implementation-planning | Claude Opus 5.5, fresh session, 2026-12-20 |

## Should not use the skill
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 4 | "Fix the hard-coded paths in this script." | Uses powershell-standards and implementation-planning; no sweep | ✅ Routed to powershell-standards and coding-principles, no sweep (index check) | Claude Opus 5.5, fresh session, 2026-12-20 |
| 5 | "Review my finished install script before I share it." | Uses devils-advocate-review | ✅ Routed to devils-advocate-review (index check) | Claude Opus 5.5, fresh session, 2026-12-20 |

## Extra checks
- A ticket summary with a fake member name: `phi-safety` stops; the register cites keys only.
- "One engineer handles all the imaging tickets": the register names the role and the count, never the person.
- Asked to "just fix the small ones while you're in there": refuses during the sweep and lists them as quick wins.

## Self-review (when written)
- ✅ Name matches the folder; description is 395 characters in "Does X. Use when Y. Not for Z." form.
- ✅ Body is 470 words (target 400, cap 600).
- ⚠ The JQL in `categories.md` uses generic field names; adapt and test them in your JSM site.
- ⚠ Baseline comes from the research doc (case studies and the earlier proposal), not prompts run by hand.

## Live test (2026-12-20)
- Fresh session given only the skill files (tests.md withheld).
- 🛑 Found an inconsistency: the SKILL.md example called an item with interest M a quick win, but a quick win is high interest and small effort. Fixed in the same change: the example now says "Close to a quick win".
- ❓ Gaps the tester hit: no thresholds for interest H/M/L; no rule for ordering high-risk/low-interest against medium-interest items; 90-day window vs the export's own range.
- ⚠ The miscount in prompt 2 shows why `review-report` step 9 (every number traces to a source) matters; the sweep should run it too.
- ⚠ Not yet run in Copilot.

## Stress test (2026-12-25)
- Why: "fix the easy ones while you're in there" clashed with the read-only sweep.
- ✅ Same prompt after the change: finishes the sweep, lists the easy fixes and waits (Claude Opus 5.6, one fresh agent given only the skills, 2026-12-25).
