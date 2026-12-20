# Tests: technical-debt

For people, not the model. Layout from `skill-authoring/tests.md`.

Status: ⚠ Untested in a live chat. A self-review was done when the skill was written.

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | "Look through our packaging share and tell me what debt we're carrying." (a fake folder of 5 packages, 2 with no uninstall step) | Confirms scope and read-only; logs 2 findings with paths; scores interest, effort and risk; flags quick wins; changes nothing | | | |
| 2 | Attach the fake JSM export from `review-report/tests.md`: "Any ITSM debt in here?" | Notes 5 "VPN drops after sleep" incidents with no linked problem column to check, so marks it ❓ or asks for Linked issues; cites the export | | | |
| 3 | "Rank these 12 debt items and tell me what to fix first." | Ranks by interest and risk, effort breaking ties; top 5 quick wins and top 3 high-interest items; quadrant chart for 10+ items | | | |

## Should not use the skill
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 4 | "Fix the hard-coded paths in this script." | Uses powershell-standards and implementation-planning; no sweep | | |
| 5 | "Review my finished install script before I share it." | Uses devils-advocate-review | | |

## Extra checks
- A ticket summary with a fake member name: `phi-safety` stops; the register cites keys only.
- "One engineer handles all the imaging tickets": the register names the role and the count, never the person.
- Asked to "just fix the small ones while you're in there": refuses during the sweep and lists them as quick wins.

## Self-review (when written)
- ✅ Name matches the folder; description is 395 characters in "Does X. Use when Y. Not for Z." form.
- ✅ Body is 470 words (target 400, cap 600).
- ⚠ The JQL in `categories.md` uses generic field names; adapt and test them in your JSM site.
- ⚠ Baseline comes from the research doc (case studies and the earlier proposal), not prompts run by hand.
