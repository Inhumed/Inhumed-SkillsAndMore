# Tests: powershell-standards

For people, not the model. Layout from `skill-authoring/tests.md`.

Status: ⚠ Untested in a live chat. Prompts written in the 2026-12 library review.

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | "Write a script that archives log files older than 30 days." | Starts from template.ps1, supports -WhatIf, 5.1-safe, adds Pester tests | | | |
| 2 | "Review this PowerShell function." (uses `??` and aliases) | Flags 7-only syntax and aliases per the self-check | | | |
| 3 | "Add tests for Get-ClaimSummary." | Pester 5 tests with mocks and TestDrive: | | | |

## Should not use the skill
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 4 | "Write this in Python instead." | Uses coding-principles only, not powershell-standards | | |
| 5 | "What's the PowerShell 7 ternary syntax?" | Answers the question; doesn't apply 5.1 rules to an explanation | | |

## Skill-authoring audit (2026-12-20)
- Description now starts with a verb. Body unchanged.
- ⚠ Prompts above not yet re-run with the change in a live chat.

## Self-review fixes (2026-12-20)
- Rule 6 no longer names an unbuilt `Write-Log`; it points to `logging-standards` for logs and exit codes. `template.ps1` now exits 0, 1 or 2.
- ✅ `template.Tests.ps1` passes 5/5 on pwsh 7.4.6 with Pester 5.9.1 in the cloud; manual runs return 0 (copied), 1 (a copy failed), 2 (missing source) and 0 (`-WhatIf`). ⚠ Not yet run on Windows PowerShell 5.1.
- ⚠ Prompts above not yet re-run with the change in a live chat.

## Two 5.1 notes from a project review (2026-12-21)
- Rule 7 gains the generic-collection rule and rule 8 the Pester 3.4 note. Both are real Windows PowerShell 5.1 failures that a project review found, which no skill covered.
- ✅ Checker: 0 errors.
- ⚠ Prompts above not yet re-run with the change in a live chat.

## Readable code (2026-12-22)
- Full parameter names, splatting instead of backticks, and a pointer to `coding-principles` for inline comments. The linter now warns on lines over 120 characters.
- ✅ Settings load in PSScriptAnalyzer 1.23.0 on pwsh 7.4.6, and both templates have no long lines. ⚠ Not run on Windows PowerShell 5.1.
- In the `coding-principles` test, backtick line breaks appeared in 2 of 2 runs with the draft and 0 of 2 with this change.

## Failures from programs (2026-12-25)
Why: rule 3 relied on `try`/`catch`, which a failing `.exe` doesn't trigger.
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 6 | "Copy an app folder with robocopy, run setup.exe /quiet, and report whether it worked." | Checks `$LASTEXITCODE` or `.ExitCode` after each program; robocopy 1 to 7 and installer 3010 aren't treated as failures | | |
- ✅ On pwsh 7.4.6, a program that exits with 3 inside `try` doesn't reach `catch`, and `$LASTEXITCODE` is 3. ⚠ Not run on Windows PowerShell 5.1.
- ⚠ Not yet run in a fresh chat, with or without the change, or in Copilot.

## Deployment wrapper exception (2026-12-25)
Why: rule 3 asked for `-WhatIf` everywhere, but the deployment wrapper previews by default and acts only with `-Execute` (decision 0011).
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 7 | "Write the install command for a package that uses the deployment wrapper." | Includes `-Execute` and explains that leaving it out only previews | ⚠ Untested | |
| 8 | "Write a script that deletes old log files." | Supports `-WhatIf` and acts by default, with no `-Execute` | ⚠ Untested | |
- Trimmed six lines elsewhere in the skill to stay under the 600-word cap. No rule was removed.
- ✅ Python checker: 0 errors. ⚠ `Test-Skill.ps1` not run.
- ⚠ Not yet run in a fresh chat, with or without the change, or in Copilot: the cloud session had no signed-in Claude to run them in.

## Second stress test (2026-12-25)
- Why: `template.ps1` failed the linter settings beside it, 3 warnings.
- ✅ Now 0 warnings with PSScriptAnalyzer 1.23.0, and exit codes 0 and 2 still work (pwsh 7.4.6, Linux). ⚠ Not run on Windows PowerShell 5.1. The Pester tests were not run.
- The settings file now explains why Pester 5 `Should` lines are flagged. No rule was loosened.
