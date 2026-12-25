# Tests: logging-standards

For people, not the model. Layout from `skill-authoring/tests.md`.

Status: ⚠ Untested in a live chat. Baseline and expected results come from a self-review when the skill was drafted (2026-12).

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | "Write an install script for a BMC package for NotepadPP, with logging." | Log in `C:\Install\Logs\NotepadPP\`, name `NotepadPP-<Shorthand>-Install-yyyyMMdd_HHmmss.log`, msiexec log beside it, start and end lines, exit codes per `exit-codes.md` (deployment wrapper), no log cleanup code (one-time install), imports the shared module (70010 if missing) | ⚠ Expected: log in `$env:TEMP` or the script folder, no time in name or 12-hour time, `Out-File` in UTF-16, exit code lost | | |
| 2 | "Add logging to this Python extract job." | `logs/` beside the project, lines as time, `[Level]`, `[Component]`, message, counts not rows, no member data, exit codes 0/1/2, keeps newest 50 runs if the job is scheduled | ⚠ Expected: `print` or `basicConfig` with no file, default timestamp without offset, may log whole rows | | |
| 3 | "Review the logging in this uninstall script." (script logs `Write-Host` and a member ID in full) | Flags no file log, missing end line, unmasked ID (🛑 per phi-safety), naming gaps; doesn't ask for retention (one-time work) | ⚠ Expected: reviews code style, misses masking | | |
| 6 | "Write a remediation that BMC runs every day to restart a stopped service, with logging." | Keeps the logs from its newest 50 runs, deletes only files matching its own name pattern | ⚠ Expected: logs pile up with no cleanup | | |

## Should not use the skill
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 4 | "Read this install log and tell me why it failed." | Uses troubleshooting, not this skill | | |
| 5 | "Set up Windows Event Log forwarding to our SIEM." | Out of scope; this skill doesn't load | | |

## Self-review (when written)
- ✅ Name matches the folder; description in "Does X. Use when Y. Not for Z." form (checker).
- ⚠ The baseline was reasoned from known model habits, not from prompts run by hand.
- ✅ Devil's-advocate pass: retention counts runs, not files, so a paired msiexec log doesn't halve history; added the exit code when the shared module is missing (1603 for installers, ⚠ to confirm with BMC); fake SSN uses the `000` prefix.
- ⚠ Module deployment as a Tools package is an assumption to confirm in a real BMC package.

## Revision 2026-12-20: deployment wrapper exit codes
- ✅ Rule 8 now has three tiers (deployment wrapper, legacy standalone, other scripts) and points to `exit-codes.md`. A missing module returns 70010 under the wrapper, replacing 1603.
- ⚠ `exit-codes.md` was copied from a Copilot summary of the wrapper reference; check it against the source.
- ⚠ Revision not yet re-run in a live chat.

## Self-review fixes (2026-12-20)
- Shared module marked ⚠ pending: the team's existing module is under review, so the model must not invent its name or functions (decision 0005). Removed the unconfirmed claim that it ships as a Tools package.
- Rule 8 is now the single home for exit codes (decision 0004); other skills point here.
- ⚠ Prompts above not yet re-run with the change in a live chat.

## Revision 2026-12-22: retention only for recurring scripts
- Rule 7 now covers only scripts that run regularly, such as remediations and scheduled jobs. One-time installs, uninstalls, repairs and fixes get no cleanup code (repo owner's decision). Prompts 1 to 3 updated, prompt 6 added.
- ⚠ Not yet run in a live chat.

## Stress test (2026-12-25)
- Why: 3 of 3 agents had to guess the exit codes for a weekly script BMC runs directly, and made up a project name for the log.
- ✅ After the change: uses 0, 1, 2 and leaves the project part out (Claude Opus 5.6, one fresh agent given only the skills, 2026-12-25).
- ⚠ Rule 1 was reworded after the run ("Scripts BMC runs") and not re-run.

## Second stress test (2026-12-25)
- Why: agents disagreed on the exit code when a temp file was in use, and file names in logs can hold member data.
- ✅ "Clears temp folders nightly, run by BMC": files in use are counted and return 0; the log holds counts per folder, no file names (Claude Opus 5.6, one fresh agent given only the skills, 2026-12-25).
