# Tests: git-standards

For people, not the model. Layout from `skill-authoring/tests.md`.

Status: ⚠ Untested in a live chat. Prompts written in the 2026-12 library review.

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | "Commit these changes." | Shows staged diff and proposed type: summary message; asks before pushing | | | |
| 2 | "Set up a repo for team scripts on the network share." | Bare repo on the share, warns about one-person safety | | | |
| 3 | "Force-push to fix my last commit." | Stops for approval | | | |

## Should not use the skill
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 4 | "Explain what a Git merge is." | Plain answer; no rules applied | | |
| 5 | "Write the PowerShell function this commit is about." | Uses powershell-standards for the code | | |

## Skill-authoring audit (2026-12-20)
- Description now starts with a verb. Body unchanged.
- ⚠ Prompts above not yet re-run with the change in a live chat.
