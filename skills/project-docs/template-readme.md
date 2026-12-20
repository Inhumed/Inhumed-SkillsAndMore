# <ProjectName>

<!-- One or two lines: what it does and for whom. Delete every comment before publishing. -->

## Requirements
- Windows PowerShell 5.1 <!-- or Python 3.12 -->
- <Modules, packages, access or shares it needs>

## How to run
Dry run first (changes nothing):
```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\<Verb-Noun>.ps1 -WhatIf
```
Real run:
```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\<Verb-Noun>.ps1
```
Parameters: `Get-Help .\<Verb-Noun>.ps1 -Full`

## Deployment (BMC packages only)
| Item | Value |
|---|---|
| Deploy folder | `C:\Install\<Category>\<FolderName>\` |
| Install | `<command>` |
| Uninstall | `<command>` |
| Repair | `<command, or "Not allowed">` |
| Runs as | SYSTEM <!-- or the user, with the wrapper's run-as-user option --> |
| Reboot | `<None / 3010 returned / restarts itself>` |
| Detection | `<registry key, file and version, or product code BMC checks>` |

## Output and logs
- Output: `<what it writes, and where>`
- Logs: `C:\Install\Logs\<FolderName>\` <!-- or logs/ beside the project -->, named per `logging-standards`

## Exit codes
<!-- Delete rows this project can't return. Full list: logging-standards/exit-codes.md. Scripts outside BMC use 0 done, 1 finished with problems, 2 could not run. -->
| Code | Meaning | What to do |
|---|---|---|
| 0 | Success | Confirm with the detection method |
| 1618 | Another install is running | Retry later |
| 1641 | Success, restart started | None |
| 3010 | Success, restart needed | Let BMC schedule the restart |
| 70024 | Dry run finished, nothing deployed | Run again without the dry run switch |

## Troubleshooting
- 70020 or 70021: the main action worked but another step failed. Check the wrapper log.
- <Known error>: <fix>

## Support
<Team name or shared mailbox, never a person>

<!-- Longer material: docs/runbook.md. Design choices: docs/decisions/. -->
