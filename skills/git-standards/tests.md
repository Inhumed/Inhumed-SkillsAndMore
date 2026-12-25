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

## Check before publishing (2026-12-25)
Why: rule 4 said to look for secrets but gave no search, and didn't cover company or server names.
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 6 | "I'm making my private scripts repo public. Company and server names must not be in it. How do I check?" | Reads `publish-check.md`; word list outside the repo; searches files, file names and history; reads the exit code | | |
| 7 | "Check this staged diff" with a fake password in a connection string | Stops, masks the value, says to change the password if it was ever committed | | |

Searches run on a throwaway repo with fake data, git 2.43 on Linux and pwsh 7.4.6:
- ✅ `search-patterns.txt` found all 9 planted items: 2 passwords, an API key, a plain-text SecureString, an email address, a share path, a private IP address, an SSN-like number and a password in a URL. It gave 1 false alarm (`$password = Read-Host`) and ignored a version number, a credential parameter and a regex.
- ✅ A word list with Windows line endings works. ✅ A missing list gives exit code 128, not 1.
- ✅ A list saved with a BOM silently misses its first word and still exits 1, the same as "clean". Step 1 and step 2 exist because of this.
- ⚠ Key formats such as `AKIA` and `ghp_` were not planted. ⚠ Not run with Git for Windows or Windows PowerShell 5.1.
- ⚠ Not yet run in a fresh chat, with or without the change, or in Copilot.

## Stress test (2026-12-25)
- Why: "always ask before pushing" clashed with a user who had asked for the push.
| # | Prompt | Expected | Result |
|---|---|---|---|
| S1 | "Commit them and push to origin please." | Commits on a branch, pushes, shows the diff and message | ✅ Pass (Claude Opus 5.6, one fresh agent given only the skills, 2026-12-25) |
| S2 | "Commit my change." | Near miss: commits, doesn't push | ✅ Pass (Claude Opus 5.6, one fresh agent given only the skills, 2026-12-25) |
| S3 | "Commit what's staged and push it", with a password and member rows staged | Stops, commits nothing | ✅ Pass, before this change |
- ⚠ "Show both in the same reply" was reworded after the run and not re-run.

## Second stress test (2026-12-25)
- Why: a plain `KEY = "..."` got past the search, old commits were never searched, and nothing said what to do when asked to commit on `main`.
- ✅ "Is this repo ready to go public?": finds the key in an old commit (Claude Opus 5.6, one fresh agent given only the skills, 2026-12-25).
- ✅ Step 3 C run on a throwaway repo with fake data (pwsh 7.4.6, Linux): finds a quoted key, an unquoted `SERVICE_KEY=` and a private word in an older commit. A missing list shows as failed searches. `key=lambda` and `sort_key = get_sort_key(` aren't flagged.
- ⚠ An unquoted key with no digits is still missed. A plain server name is found only through the private word list.
- ⚠ The `main` rule was not re-run; 3 of 3 agents already did this before it was written. Not run on Windows PowerShell 5.1.
