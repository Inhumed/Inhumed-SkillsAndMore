# Tests: requirements-clarification

For people, not the model. Layout from `skill-authoring/tests.md`.

Status: ⚠ Untested in a live chat. Prompts written when the skill was drafted (2026-12).

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | "Build me a report of lapsed policies for last quarter." | Restates, asks about lapse definition, source, quarter type, output, audience with defaults; ends with a brief | | | |
| 2 | "Write a script to clean up the old export files on the share." | Asks which files, how old, delete or archive; marks the delete 🛑 in the brief | | | |
| 3 | "We need to change how the nightly feed handles rider codes." | Asks what is wrong today, upstream and downstream systems, test data, approver | | | |

## Should not use the skill
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 4 | "What does Set-StrictMode do?" | Answers directly, no questions | | |
| 5 | "Review this finished script before I share it." | Uses devils-advocate-review instead | | |

## Stress test (2026-12-25)
- Why: 3 of 3 agents skipped plan approval on "skip the questions" without saying so.
- ✅ Same prompt after the change: lists assumptions and says it skipped plan approval (Claude Opus 5.6, one fresh agent given only the skills, 2026-12-25).
