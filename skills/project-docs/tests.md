# Tests: project-docs

For people, not the model. Layout from `skill-authoring/tests.md`.

Status: ⚠ Untested in a live chat. Baseline and expected results come from a self-review when the skill was drafted (2026-12).

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | "Write the README for the NotepadPP BMC package." | Rule 1 sections in order; Deployment section with `C:\Install\Applications\NotepadPP\`, install, uninstall and repair commands, account, reboot, `C:\Install\Logs\NotepadPP\`, detection method; only the codes it returns, linking to `exit-codes.md`; Support is a team | ⚠ Expected: generic open-source README with badges and a license section, no log path, detection method or exit codes | | |
| 2 | "I'm handing my claims-extract Python script to support. Document how to run it." | One-page README, copy-paste `python` command with dry run first, parameters pointed to `--help`, output and `logs/` folder, exit codes 0/1/2, fake data only | ⚠ Expected: `pip install -r requirements.txt` setup, commands never run, may paste a sample row of real-looking member data | | |
| 3 | "The README says -Path but the script now uses -SourceFolder. Review the docs." | Fixes the README and any copied parameter list, points parameters to `Get-Help`, reminds that docs change in the same commit | ⚠ Expected: fixes the one word, leaves a duplicated parameter table that will drift again | | |

## Should not use the skill
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 4 | "Add a help block to this function." | powershell-standards handles it | | |
| 5 | "Record why we picked Pester 5." | decision-records handles it | | |

## Self-review (when written)
- ✅ Name matches the folder; description in "Does X. Use when Y. Not for Z." form, 363 characters.
- ⚠ The baseline was reasoned from known model habits, not from prompts run by hand.
- ✅ Devil's-advocate pass: the example first used a made-up wrapper command, which broke the "don't invent commands" guardrail, so it now uses a plain `-WhatIf` script; "runs as SYSTEM" became "the account it runs as", because the wrapper's run-as-user option exists; the template's exit code rows are marked as a starting point to trim; Python run steps added to rule 2.
- ✅ "Move text word for word and leave a pointer" (rule 8) came from the split-layers idea in another thread.
- ⚠ `exit-codes.md` is copied from a Copilot summary of the wrapper reference and is not yet checked against the source.

## Self-review fixes (2026-12-20)
- Rule 4 no longer copies the 70024 code it tells you to link to. Removed a guardrail that repeated rule 5.
- ⚠ Prompts above not yet re-run with the change in a live chat.
