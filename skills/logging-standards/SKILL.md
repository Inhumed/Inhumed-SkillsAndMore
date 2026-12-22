---
name: logging-standards
description: Sets where log files go, how they are named, what each line holds and when old ones are deleted, for any language. Use when writing or reviewing a script, installer or job that writes a log, or packaging one for BMC. Not for reading a log to find a fault (use troubleshooting) or setting up Windows Event Log.
---

# Logging Standards

For the `C:\Install` folder layout, read `folders.md` when packaging for BMC.

## Rules

1. **📂 Where logs go.** Deployment scripts write to `C:\Install\Logs\<FolderName>\`, where FolderName is exactly the package's deploy folder name. Other scripts write to a `logs/` folder beside the project, ignored by Git. The log root is a parameter with that default, never hardcoded. Create the folder if it is missing.
2. **🏷 File names.** `<PackageId>-<Project>-<Action>-yyyyMMdd_HHmmss.log`. PackageId is the program name with no version (`FileZilla`), Project is the project's shorthand, and Action is `Install`, `Uninstall`, `Repair` and so on. Hyphens between parts, an underscore only between date and time, local 24-hour time, no spaces or colons. One new file per run. A tool's own log (msiexec `/l*v`, setup.exe) sits beside it with the same name and a suffix such as `-msi`.
   ⚠ In format strings `MM` is month and `mm` is minute, `HH` is 24-hour and `hh` is 12-hour.
3. **🕒 Line format.** One event per line, UTF-8, matching the deployment wrapper's logging module: `2026-12-19 16:49:10 [Info] [Install-NotepadPP] message`. Time is local `yyyy-MM-dd HH:mm:ss`. Levels, in this casing: `Error`, `Warning`, `Success`, `Info`, and `Debug` only when verbose is on. Component is the script or function writing it. A section header is three lines with the same prefix: 50 `=`, the title, 50 `=`.
4. **🧾 Start and end lines.** Start: script name and version, computer, account it runs as, language version, and parameters with secrets removed. End: result, exit code and duration. A log with no end line means the script crashed.
5. **📝 Audit trail.** Log every change on its own line: what, where, and before → after, or a count for bulk changes. A dry run logs "would" lines so it can be reviewed.
6. **🔒 No PHI or secrets.** No member data, passwords, keys or connection strings. Log IDs only when needed, masked per `phi-safety`. Counts beat rows.
7. **🧹 Retention.** Only for scripts that run regularly, such as remediations and scheduled jobs: after starting its new log, keep the newest 50 runs' logs and delete older ones, touching only files in its own folder that match its own name pattern. One-time work (install, uninstall, repair, one-off fix; nearly every deployed package) gets no cleanup code. If unsure, leave it out and say so.
8. **🔚 Exit codes.** BMC packages run through the deployment wrapper and use its codes; read `exit-codes.md` when packaging or reading a package's result. Legacy standalone installers pass through 0, 1618, 1641, 1707 and 3010; anything else failed. Other scripts use 0 done, 1 finished with problems, 2 could not run. The end line always records the code.

## ♻ Shared code
Use one shared logging module per language (rule of three, `coding-principles`), never a copied function. If it is missing at run time, stop with a clear error and exit code 2, or 70010 under the deployment wrapper.

⚠ Pending: the team's module is under review and not yet in this library. Never invent its name or functions; ask the user how to import it. If they have none, write one small local log function that follows these rules, marked ⚠ to replace.

## Example
🛑 `install log 12-19 4.49PM.txt` holding `Installed for John Sample, SSN 000-12-3456`
✅ `NotepadPP-<Shorthand>-Install-20261219_164910.log` holding `2026-12-19 16:49:10 [Info] [Install-NotepadPP] Installed 8.7.1, exit code 0`

## ✅ Self-check
Run it once and open the log. Check the name matches rule 2, start and end lines exist, levels fit, no PHI or secrets appear, the exit code matches, and rule 7 fits how often it runs. Mark anything not run ⚠.
