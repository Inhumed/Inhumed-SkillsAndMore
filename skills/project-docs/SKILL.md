---
name: project-docs
description: Writes and reviews the README, run steps and change notes for a script, module, BMC package or repo. Use when starting or handing over a project, packaging for BMC, when docs are missing or out of date, or to log or close an open item. Not for help blocks or docstrings (use powershell-standards or python-standards), design choices (use decision-records) or log files (use logging-standards).
---

# Project Docs

Write for a support tech who has never seen the project and must run or fix it in five minutes. Start from `template-readme.md`; versioned work also uses `template-changelog.md`.

## Rules
1. **📄 One README, fixed sections.** `README.md` at the project root, with sections in this order: What it does (one or two lines), Requirements, How to run, Output and logs, Exit codes, Troubleshooting, Support. Drop a section only when it can't apply. Support names a team or shared mailbox, never a person.
2. **▶ Copy-paste run steps.** Give exact commands, dry run first. PowerShell uses Windows PowerShell 5.1 (`powershell.exe -NoProfile -ExecutionPolicy Bypass -File ...`), not `pwsh`; Python uses `python <script>.py` with its arguments. Every command has been run, or is marked ⚠ untested.
3. **📦 Deployment section for BMC packages.** Category and folder (`C:\Install\<Category>\<FolderName>\`, see `logging-standards/folders.md`), the install, uninstall and repair commands, the account it runs as (usually SYSTEM), reboot behaviour, the log folder `C:\Install\Logs\<FolderName>\`, and the detection method BMC uses. 🛑 The detection method is required: a 0 doesn't prove an install or removal worked. Ship the README inside the package so it lands in the deploy folder.
4. **🔚 Only the codes it returns.** List the exit codes this project can actually return, with what support should do for each. Link to `logging-standards/exit-codes.md` for the rest instead of copying it.
5. **🔗 Say it once.** Parameters live in the help block or docstring; the README points to `Get-Help .\Script.ps1 -Full` or `--help`. Log rules live in `logging-standards`, and the reasons for choices in `docs/decisions/` (`decision-records`).
6. **🔄 Docs change with the code.** A change to parameters, paths, outputs or exit codes updates the README in the same commit.
7. **🧾 Change notes for versions.** Versioned BMC packages and shared modules keep `CHANGELOG.md`: newest first, version and date, one line per change a user would notice. Plain scripts don't; Git keeps their history.
8. **✂ Short and plain.** A script README fits on one page. Move longer material to `docs/` (for example `docs/runbook.md`) word for word, without rewording, and leave a one-line pointer where it was. Examples use fake data (`phi-safety`), and secrets appear only as placeholders such as `<ServerName>`.
9. **❓ Open items in one log.** Unanswered questions and known problems go in `docs/open-items.md`. Read `open-items.md` in this folder before adding, closing or reviewing one.

## Example
🛑 `To install, run the script. If it fails, check the logs.`
✅
```
## How to run
Dry run (changes nothing):
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Install-NotepadPP.ps1 -WhatIf
## Exit codes
| Code | Meaning | What to do |
|---|---|---|
| 0 | Installed | Confirm with the detection method |
| 3010 | Installed, restart needed | Let BMC schedule the restart |
| 70010 | Package file missing | Re-push the package |
```

## ✅ Self-check
Every command was run or is marked ⚠, the section order matches rule 1, every parameter in the code is in the help block, BMC packages name a detection method, and no member data or secrets appear.

## Guardrails
- Don't invent commands, parameters or codes; read the code, or ask.
