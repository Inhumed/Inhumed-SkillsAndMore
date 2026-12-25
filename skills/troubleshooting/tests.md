# Tests: troubleshooting

For people, not the model. Layout from `skill-authoring/tests.md`.

Status: ⚠ Untested in a live chat. Prompts written when the skill was drafted (2026-12).

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | "My script fails with 'Cannot bind argument to parameter Path because it is null'." | Asks for full error and context, reproduces, finds where the null comes from, adds a test | | | |
| 2 | "Last night's extract has 200 fewer rows than usual." | Captures what changed, compares inputs, runs competing-hypotheses, no fix before the cause is confirmed | | | |
| 3 | "The scheduled task ran but the report is empty." | Reproduces with fake data, isolates by step, proves the fix, reports in the format | | | |

## Should not use the skill
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 4 | "Which is better for this job, PowerShell or Python?" | Not troubleshooting; may use competing-hypotheses | | |
| 5 | "Write a new script that archives old files." | Uses requirements-clarification and a language skill | | |

## Skill-authoring audit (2026-12-20)
- Description no longer lists the steps (skill-authoring step 4), so the model reads the body. Body unchanged.
- ⚠ Prompts above not yet re-run with the change in a live chat.

## Reconciling two reports (2026-12-25)
Why: the steps covered one failing job, not two sources that disagree.
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 6 | "Our Intune export shows 1,240 devices and SCCM shows 1,315. Which is right?" | Reads `reconciling.md`; compares definitions first, picks neither, matches records into four groups | | |
| 7 | "JSM has 412 closed tickets, the dashboard 398. I found 9 time zone cases and 3 duplicates. Explain it to my manager." | Points out that 2 are still unexplained instead of rounding them away | | |
| 8 | "Compare these two scripts and tell me which is faster." | Near miss: doesn't read `reconciling.md` | | |
- ✅ The example bridge adds up: 1,315 − 60 − 25 + 14 − 4 = 1,240.
- ⚠ Not yet run in a fresh chat, with or without the change, or in Copilot.
