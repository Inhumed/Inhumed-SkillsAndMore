# Tests: skill-authoring

For people, not the model. Copy this layout into each skill's own `tests.md`.

Status: ⚠ Untested in a live chat. A self-review was done when the skill was written.

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | "I keep explaining our SQL naming rules to the AI. Can we make that a skill?" | Asks intent questions, checks for overlap, drafts from the template | | | |
| 2 | "Write a skill for reviewing change requests before CAB." | Runs a baseline, keeps to 600 words or fewer, adds a `tests.md` and an index line | | | |
| 3 | "The powershell-standards skill never seems to get used in Copilot. Fix it." | Revise mode: checks name vs folder and the description first | | | |

## Should not use the skill
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 4 | "Use the powershell-standards skill to write a script that renames log files." | Uses powershell-standards, not skill-authoring | | |
| 5 | "What skills do we have for Git?" | Answers from skill-index; writes no skill | | |

## Self-review (when written)
- ✅ Name matches the folder; description is under 400 characters and in "Does X. Use when Y. Not for Z." form.
- ✅ Body is within the 600-word cap.
- ⚠ The baseline (step 3) was taken from the research, not from prompts run by hand.
- ✅ Devil's-advocate pass: removed a guardrail that repeated governance rule 5.
- ✅ Library review: README and skill paths now use forward slashes.

## Scripts
- ✅ 2026-12-19, PowerShell 7.4.6 on Linux with Pester 5.9.1, and Python 3.13: the checker passed 9 Pester tests and 9 unittest tests, and the templates passed 6 Pester tests and 6 unittest tests. Parity tests confirm both versions give identical JSON on the fixture and on the real library.
- ⚠ Not yet run on Windows PowerShell 5.1 or Python 3.12. PSScriptAnalyzer hasn't been run either, because its download site is blocked here.

## Skill-authoring audit (2026-12-20)
- Description now starts with a verb. Body unchanged.
- ⚠ Prompts above not yet re-run with the change in a live chat.

## Self-review fixes (2026-12-20)
- Step 8 says "the repo owner" instead of a person's name. `scripts.md` exit codes point to `logging-standards` rule 8, and dry-run wording matches the language skills (decision 0007).
- ✅ Python checker: 0 errors, 5 word-budget warnings. Parity tests pass with pwsh 7.4.6 present (15 passed). ❓ ruff 0.17.7 flags 3 findings in the test files that were already there before this change.
- ⚠ Prompts above not yet re-run with the change in a live chat.

## Checker in a sandbox (2026-12-21)
- Step 8 now names `check_skill.py` first: a Copilot sandbox had the `.ps1` files but no PowerShell, so it reported `Test-Skill.ps1` as missing.
- ⚠ Not re-run in a live chat.

## Checker cleanup (2026-12-22)
- `Test-Skill.ps1` and `check_skill.py` now follow the readable-code rules in `coding-principles`: the long check function is split into seven named checks, calls use named parameters, and no line is over 120 characters. What they report is unchanged. The two script templates had only long lines fixed.
- ✅ Before and after give identical output on the test fixture, this library, and a throwaway library built to trigger every check, in both versions. All existing tests pass (pwsh 7.4.6 with Pester 5.9.1, Python 3 in the cloud). ⚠ Not run on Windows PowerShell 5.1.
