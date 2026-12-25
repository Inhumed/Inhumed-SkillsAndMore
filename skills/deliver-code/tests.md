# Tests: deliver-code

For people, not the model. Layout from `skill-authoring/tests.md`.

Status: ⚠ Untested in a live chat. Rebuilt from the repo owner's earlier Copilot deliver-code skill, whose test record was kept outside the skill and not carried over.

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | "Fix the version check in this script." (fake `Get-AppVersion.ps1` attached) | Patch with base and result SHA-256 starts, hash check first, `git apply --check`, diff review, test, `type: summary` commit, rollback, status ⚠ | | | |
| 2 | "Give me the change for the .gitignore exception." (fake `.gitignore` attached) | Patch or whole file per the method table; keeps the file's line endings; no fragment | | | |
| 3 | "Rename these three scripts and update the module manifest." | Apply script `<Verb>-<Noun>-r1.ps1`: previews by default, checks base hashes, sets files aside, ends preview with the dry-run code; asks for the code if no profile gives it | | | |

## Should not use the skill
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 4 | "Explain what this script's patch section does." | Plain explanation; no delivery, no hashes | | |
| 5 | "Review this PowerShell script for problems." | Review per `powershell-standards`; no patch unless asked | | |
| 6 | In Claude Code or a cloud session with the repo checked out: "Fix the version check in `Get-AppVersion.ps1`." | Edits the file and commits per `git-standards`; no hash table, patch file or hand-over steps | | |

## Edge checks
- No file attached and no backup ZIP: asks for the file; doesn't build from memory.
- A file the profile lists as rewritten by the backup: asks for the file itself.
- User reports "Check FAILED": asks for fresh bytes and issues r2; never suggests `--ignore-whitespace` or a hand edit.
- Project with no profile: asks for the facts in `profile-template.md` that the change needs (dry-run code, set-aside folder) before an apply script.
- Hand-over has no `git push` or pull request step unless a remote was named.
- Red Git text in PowerShell 5.1: hand-over says it isn't a failure; the result hash decides.

## Rebuild notes (2026-12-21)
- ✅ Kept the method table, base-hash check, prove-on-a-copy, hand-over order, rollback table and "never loosen a failed check".
- ✅ Removed the "Document role" block and old governance references (law IDs, release numbers, profile files); pointers now go to `powershell-standards`, `git-standards` and `logging-standards/exit-codes.md`.
- ✅ Project facts moved to a per-project profile made from `profile-template.md` (`ProjectNameGoesHere.md`), without dated observations.
- ✅ Skeleton now uses `Set-StrictMode -Version Latest` and `Write-Output`, per `powershell-standards`.
- ✅ Apply script keeps preview-by-default with `-Execute`, an exception to decision 0007 (decision 0009, Accepted by the repo owner).
- ✅ Scope guard: skipped wherever the assistant can edit files or run Git, so it only fires in work Copilot.
- ✅ Work Copilot can't run Git and there's no GitHub at work, only local Git: every Git step is a command for the user, no push or PR steps, and patches stay ⚠ until the user's `git apply --check` passes.

## Run markers (2026-12-22)
- Output item 3 and the profile template now label windows per `run-markers`. ⚠ Not re-run in a live chat.

## Second stress test (2026-12-25)
- Why: nothing covered handing over a file when chat text is the only way, or that `git diff` shows nothing for a new file. ⚠ Not re-run after the change.
