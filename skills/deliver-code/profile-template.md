# Project profile for deliver-code

Read when delivering a change to a project that has no profile yet, or when writing one. Copy this file as `ProjectNameGoesHere.md` in this folder (use your project's name), fill every `<placeholder>`, and delete the lines that can't apply. Values in the example column are fake.

## Repository
| Fact | Value | Example |
|---|---|---|
| Root | `<path>`: local Git, branch `<name>`, remote `<none or name>` | `D:\SampleApp`, branch `main`, no remote |
| Runtime | `<shell and version>`; `<file encoding>` | Windows PowerShell 5.1; ASCII |
| Line endings | `<LF, CRLF or mixed>`. Keep each file's own bytes | Mixed |
| Delivered files go | `<incoming folder>` | `D:\Transfer\Incoming` |
| Set-aside copies | `<folder outside the repo>` | `D:\SampleApp-SetAside` |
| Who commits | `<the user, or a named role>` | The user |
| Elevation | Say in words: elevated window or normal window, with the `run-markers` label | |
| Dry-run exit code | `<code>`, or "none: ask" | 70024 |

## Base bytes
- **Source:** `<backup ZIP name pattern, how it's uploaded, and the script that makes it>`. Example: `SampleApp-Backup-<yyyyMMdd_HHmmss>.zip`, made by `Tools\Backup-SampleApp.ps1`.
- **History:** say whether Git history is in the backup. If not, a base file is the working copy, not a commit.
- **Files the backup rewrites:** list any file the backup changes on the way out, such as a key line replaced with a placeholder. Their backup hashes won't match the disk, so the assistant asks for the file itself.
- **What the backup leaves out:** list folders, file types and name patterns it skips. The assistant asks for these and never assumes they don't exist. Also list what does ship, if it's easy to mistake.

## Tests
- **Entry points:** `<root test script>`, `<code-rules checker>`, and how to start a test (full path or from the root).
- **Argument quirks:** note any parameter that takes one value only, such as a `-Name` that takes one wildcard, so a list matches nothing. The hand-over then gives one call per test or a `foreach` loop.
- **Known transient failures:** what can fail once and pass on rerun (for example, a file held by antivirus or indexing), and the rule: rerun the failing check twice; both pass means transient, report it; a second failure means stop and report the line.
- **Special checkers:** any checker that proves a kind of change, such as a comment-only check, and how to call it.

## Delivered file names
- Scripts: `<Verb>-<Noun>-r<N>.ps1`, a new revision for every issue; the committed copy drops `-r<N>`.
- Patches: `ProjectNameGoesHere-<Subject>-Patch-r<N>.patch`.
- Whole files keep their real name; the hand-over names the revision in words.
