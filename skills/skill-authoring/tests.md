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

## Claude plugin standard (2026-12-23)
- New skills must also work through this repo's Claude plugin (decision 0010): self-contained folder, no reliance on `AGENTS.md`, a header every tool can read, and a `claude plugin validate .` run where Claude Code is installed.
- The checker has a new `description-yaml` check. In a trial with made-up descriptions, a colon or `#` beside a space, or a leading bracket or backtick, made PyYAML fail or cut the text. `claude plugin validate` caught only one of the five, so the checker is the safer guard.
- ✅ Every existing skill passes the new check. Python tests (11, including parity with PowerShell) and Pester tests (16) pass on PowerShell 7.4.6 on Linux.
- ⚠ Not run on Windows PowerShell 5.1. Prompts above not re-run in a live chat.

## Test samples kept out of the plugin (2026-12-23)
- The first import in the Claude app also listed `good-skill` and `wrong-name`, which are the checker's test samples. The command-line install didn't: it reads one level under `skills/`, while the app appears to search every level.
- The samples are now stored as `SKILL.fixture.md`, and the tests rename them in a temporary copy. A new `nested-skill` check stops any other `SKILL.md` from slipping in.
- ✅ Python tests (12, including parity) and Pester tests (17) pass on PowerShell 7.4.6 on Linux. ⚠ Not run on Windows PowerShell 5.1, and the app import needs a re-check after merging.

## Stress test (2026-12-25)
- `template_script.py` and `check_skill.py` now use `sys.stdout.write`, matching `python-standards`.

## Second stress test (2026-12-25)
- Why: an agent recorded the "without the skill" results before running them, and "skip the questions" and when to commit weren't covered. ⚠ Not re-run after the change.
- ✅ `template-script.ps1` now passes the linter settings in `powershell-standards`. Same results and exit codes as the Python version on two folders (pwsh 7.4.6, Linux).
