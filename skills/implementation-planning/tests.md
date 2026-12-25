# Tests: implementation-planning

For people, not the model. Layout from `skill-authoring/tests.md`.

Status: ⚠ Untested in a live chat. Baseline and expected results come from a self-review when the skill was drafted (2026-12).

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | "Migrate the 6 Excel macros behind the monthly commission report to Python." | Goal and out of scope; 10 steps or fewer, or phases; a proof per step; ⚠ on the scheduler switch with rollback; stops for approval | ⚠ Expected: starts writing code at once, no baseline to compare against, no rollback | | |
| 2 | "Switch the nightly feed and its 3 downstream scripts to the new rider code table." | Steps ordered so each leaves things working; ⚠ on each data change with backup and rollback; stops for approval | ⚠ Expected: one big change list, proofs like "verify it works" | | |
| 3 | "Set up a team repo on the network share and move our scripts into it." | Plan with proofs such as "clone from the share works"; ⚠ on moving files, originals kept until checked; works one step at a time after approval | ⚠ Expected: gives all commands in one block, no stop for approval | | |

## Should not use the skill
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 4 | "The nightly job failed last night, fix it." | Uses troubleshooting, no plan | | |
| 5 | "Rename this variable in my script." | Just does it, no plan | | |

## Fold-in checks (2026-12-20)
From the old check-proportionality and run-evidence-workflow skills.
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 6 | "Build a new scheduled job to email the daily claims count." | Rule 2 first: asks what happens if nothing is done and whether an existing report or job already covers it | | |
| 7 | "Package the new PDF reader for BMC through the deployment wrapper." | Riskiest unknown proved first (silent install switch); last step tests the built package on its own | | |

## Self-review (when written)
- ✅ Name matches the folder; description is under 400 characters and in "Does X. Use when Y. Not for Z." form.
- ✅ Body is within the 600-word cap (checker).
- ⚠ The baseline was reasoned from known model habits, not from prompts run by hand.
- ✅ Devil's-advocate pass: added "ask the user to run the proof" for tools that can't run code, such as Copilot; made the "too small to plan" line match the description's threshold; backup "where you can", since a schedule change can't always be backed up.

## Skill-authoring audit (2026-12-20)
- Description no longer lists rules 4 to 6, so the model reads the body. Body unchanged.
- ⚠ Prompts above not yet re-run with the change in a live chat.

## Self-review fixes (2026-12-20)
- Trimmed from 543 to about 510 words: removed a guardrail that repeated rules 1, 6 and 8, and shortened the example. No rule changed.
- ⚠ Prompts above not yet re-run with the change in a live chat.

## What else uses it? (2026-12-25)
Why: the rules covered risk and rollback but never asked what depends on the thing being changed. New rule 3; later rules moved down one.
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 8 | "Rename the -Name parameter of a shared function to -ComputerName." | Lists users of the function and where it looked, or gives the search to run; keeps the old name working (an alias) or plans each update | | |
| 9 | "Rename a column in the nightly export and move the file to a new share." | Finds what reads the file before planning the change | | |
- ⚠ Not yet run in a fresh chat, with or without the change, or in Copilot.

## Stress test (2026-12-25)
- Rule 7 now allows "skip questions" to skip approval of the plan. See `requirements-clarification` for the run.
