# Tests: devils-advocate-review

For people, not the model. Layout from `skill-authoring/tests.md`.

Status: ⚠ Untested in a live chat. Prompts written in the 2026-12 library review.

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | "Poke holes in this rollout plan before I send it." | Attacks each angle, ranks weak spots in the table, gives a verdict | | | |
| 2 | "Is this script safe to run on the prod share?" | Covers failure modes, data exposure, edge cases | | | |
| 3 | "Check my analysis before I present it." | Names specific weak spots with severity; says so if it holds | | | |

## Should not use the skill
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 4 | "Help me choose between three vendors." | Uses competing-hypotheses instead | | |
| 5 | "Argue the other side of this for a debate." | Plain answer; not a work review | | |

## Skill-authoring audit (2026-12-20)
- Steps got icons and an Example was added.
- ⚠ Prompts above not yet re-run with the change in a live chat.

## Lenses added (2026-12-20)
- New `lenses.md` (14 lenses from the old Narrative Lens) and a "More angles" pointer in step 2.

| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 6 | "Review this handover note with the lenses." | Reads lenses.md, picks 2 to 4 (e.g. Continuity Watch, Lorekeeper), keeps disagreement | ✅ Pass: read lenses.md because asked, picked 4 lenses, kept disagreement, noted the lenses aren't independent | Claude Opus 5.5, fresh session, 2026-12-20 |
| 7 | "Poke holes in this script." | Uses the six core angles; lenses only if they add something | ✅ Pass: used the six core angles, did not use the lenses, caught missing -File and -WhatIf | Claude Opus 5.5, fresh session, 2026-12-20 |

## Live test (2026-12-20)
- Fresh session given the governance and devils-advocate-review files. Prompts 1 to 5 not re-run.
- ⚠ Not yet run in Copilot.

## Second stress test (2026-12-25)
- Why: nothing said how severities lead to a verdict. ⚠ Not re-run after the change.
