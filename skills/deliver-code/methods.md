# Delivery methods

Read when choosing or writing a delivery (`SKILL.md` rules 3 to 8). Commands are for Windows PowerShell 5.1, run from the repository root.

## Hash check of the base
Before any change, the user runs:

```powershell
(Get-FileHash -Algorithm SHA256 -LiteralPath '<file>').Hash.Substring(0, 8)
```

The result must equal the base hash start in the hand-over table. If it differs, stop.

## Patch
- A Git unified diff (`diff --git a/<path> b/<path>`), paths relative to the repository root, with the base's exact line endings in context and changed lines.
- If you can run Git, prove it on a scratch repository holding the base bytes: `git apply --check`, `git apply`, then the result hash. If you can't, say so, mark the patch ⚠, and the user's `git apply --check` below is the first proof.
- Git applies the whole patch or nothing, so a failed patch leaves the files unchanged.
- Don't add `--verbose`. Git writes progress to the error stream, which PowerShell 5.1 shows in red as `NativeCommandError`. Tell the user that red text from Git is not a failure; the plain result line and the result hash are what count.

```powershell
$p = '<path>\<name>.patch'
git apply --check $p; if ($LASTEXITCODE -eq 0) { 'Check passed' } else { 'Check FAILED: stop' }
git apply $p; if ($LASTEXITCODE -eq 0) { 'Applied' } else { 'Apply FAILED: stop' }
(Get-FileHash -Algorithm SHA256 -LiteralPath '<file>').Hash.Substring(0, 8)
git diff --stat
git diff -- '<file>'
git add -- '<file>'
git commit -m '<type: summary>'
```

## Whole file
- The complete file, never a fragment.
- For a replacement, state the base hash it replaces; the user checks it before copying the file in.
- Steps: copy the file into place, check its hash against the expected result, then `git diff`, `git add`, `git commit` as above. A new file shows as untracked, and `git diff` shows nothing for it: run `git add`, then `git diff --cached`.
- **Chat text only, no attachments:** use this method for any text file. Give the whole file in one code block and say how to save it: Notepad, UTF-8 with or without BOM, and whether the last line ends with a line break. Pasted text gets Windows (CRLF) line endings, so work out the expected hash from CRLF bytes. If the file must keep LF, use an apply script that writes the bytes. A wrong hash usually means the encoding or the last line break.

## Apply script
- Only when a patch or whole file can't do the job. Follow `powershell-standards`. The delivered name is `<Verb>-<Noun>-r<N>.ps1`; a copy committed to the repository drops `-r<N>`.
- It previews by default and changes nothing without `-Execute`, an exception to decision 0007 for hand-delivered scripts (decision 0009). A preview ends with the project's dry-run exit code, never the success code. Don't deliver an apply script until that code is known; ask if the profile doesn't give it.
- With `-Execute` it checks every base hash first and stops on any mismatch, sets each changed file aside, makes the change, then checks every result hash.
- Write bytes with `[System.IO.File]::WriteAllBytes` or `WriteAllText` with an explicit encoding. `Set-Content` and `Out-File` in 5.1 change encodings.
- Skeleton (⚠ untested as a template; test each script made from it):

```powershell
#Requires -Version 5.1
[CmdletBinding()]
param([switch]$Execute)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$DryRunExitCode = <the project's dry-run code>
$Base = @{ '<relative path>' = '<full base SHA-256>' }
foreach ($p in $Base.Keys) {
    $h = (Get-FileHash -Algorithm SHA256 -LiteralPath $p).Hash
    if ($h -ne $Base[$p]) { throw ('Base differs: ' + $p) }
}
if (-not $Execute) { Write-Output 'Preview only. Nothing changed. Run again with -Execute.'; exit $DryRunExitCode }
# set aside, change, verify result hashes
exit 0
```

## Rollback
| Method | Before commit | After commit |
|---|---|---|
| Patch | `git apply -R '<patch>'` or `git checkout -- '<file>'` | `git revert <commit>` |
| Whole file | `git checkout -- '<file>'`; for a new file, delete it | `git revert <commit>` |
| Apply script | Its set-aside copies, or `git checkout -- '<file>'` | `git revert <commit>` |

## When a check fails
- Don't loosen the check, use `--ignore-whitespace` or `--reject`, or hand-edit the delivery.
- Ask for the current file (attached, or a new backup ZIP), rebuild from those bytes, and issue a new revision.
