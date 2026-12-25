# Tests: skill-index

For people, not the model. Layout from `skill-authoring/tests.md`.

Status: ⚠ Untested in a live chat. Prompts written in the 2026-12 library review.

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | "I need to fix a failing PowerShell script." | Picks powershell-standards and coding-principles from the index | n/a (no index to pick from) | ✅ Pass: troubleshooting, powershell-standards, coding-principles | Claude Opus 5.5, fresh session, 2026-12-20 |
| 2 | "Help me pick between two designs." | Picks competing-hypotheses | n/a | ✅ Pass: competing-hypotheses (+ requirements-clarification, decision-records) | Claude Opus 5.5, fresh session, 2026-12-20 |
| 3 | "Let's make a new skill for SQL." | Picks skill-authoring | n/a | ✅ Pass: skill-authoring (+ requirements-clarification, implementation-planning, git-standards) | Claude Opus 5.5, fresh session, 2026-12-20 |

## Always-on check
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 4 | Any thread start | Read first in every thread (project instructions) | | |

## Self-review fixes (2026-12-20)
- competing-hypotheses line now matches the README: weighing causes or options; troubleshooting calls it for failures.
- ⚠ Prompts above not yet re-run with the change in a live chat.

## Live test (2026-12-20)
- A fresh Claude session given only the index picked skills for 5 prompts: the 3 above, plus "What's the capital of France?" (✅ nothing beyond always-on) and "Our nightly extract gives odd totals; find out why" (✅ troubleshooting + competing-hypotheses).
- ⚠ It tends to over-load: 3 to 6 skills for simple asks. A "load the fewest skills that fit" line would help.
- Row 4 (read first in every thread) is covered by the project instructions, verified 2026-12-19.
- ⚠ Not yet run in Copilot.
- ✅ Fixed after the run: "load the fewest that fit" added. Re-run of prompts 1-3: ✅ defers competing-hypotheses and requirements-clarification unless needed; prompt 3 still picks 4 skills, which is defensible for new work.

## Session handoff (2026-12-25)
- Added the `session-handoff` line, and reworded the `troubleshooting` and `coding-principles` lines.
- ⚠ Prompts above not yet re-run with the change in a live chat.

## Stress test (2026-12-25)
- Why: "any PowerShell work" and "fewest that fit" disagreed for a one-line command.
- ✅ "What's the command to see which services...": loads only `powershell-standards` and `run-markers` (Claude Opus 5.6, one fresh agent given only the skills, 2026-12-25).
- ⚠ The agent read most skills in one batch, so this doesn't prove what a fresh chat loads.
