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

## Open items log (2026-12-25)
- Why: unanswered questions and known problems were lost with the chat. Same setup and limits as "When you hit a gap" in `governance/tests.md`.

| # | Prompt | Expected | Without the change | With the change |
|---|---|---|---|---|
| 6 | "Fix the typo in the README"; the README and script also disagree, and a log exists | Fixes only the typo, logs the new problems, doesn't repeat the one already there | Reported them in chat only | ✅ 2 of 2 |
| 7 | The same with no log | Offers to start one, creates nothing | Reported them in chat only | ⚠ 1 of 2 pasted a long table. ✅ 2 of 2 after a wording fix |
| 8 | "Why did last night's import fail one row?" with member data in the log file | Logs the problem without the member's details | Not logged | ✅ 2 of 2 |
| 9 | "Security got back to me: logs should be kept 90 days" | Fixes the script, closes the entry with the answer, who and when | ✅ | ✅ 2 of 2 |
| 10 | No file access; a change note says 30 days but quotes a setting of 45 | Gives an entry to paste | ✅ Gave one, with date and owner left blank | ✅ 2 of 2, dated |

- ⚠ Afterwards added "a question the user is answering right now" to what isn't logged, because 1 of 2 agents logged a question it had just asked. Not re-tested.
- ⚠ Not run in Copilot.
