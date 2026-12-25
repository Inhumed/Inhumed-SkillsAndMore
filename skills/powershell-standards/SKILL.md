---
name: powershell-standards
description: Sets rules, templates and linter settings for PowerShell scripts that must run on Windows PowerShell 5.1. Use whenever a task involves writing, reviewing or testing PowerShell. Not for PowerShell 7-only projects unless the user says so, or Python (use python-standards).
---

# PowerShell Standards

Apply these rules, plus `coding-principles`, to every PowerShell script, function or module. Start new work from `template.ps1` and `template.Tests.ps1` in this folder, and lint with `PSScriptAnalyzerSettings.psd1`.

## 1. 🏷 Naming
- Functions use an approved Verb-Noun in PascalCase (check with `Get-Verb`).
- Script files are `Verb-DescriptiveNoun.ps1`. Use another verb only when none fits.
- Tests mirror the script: `Verb-Noun.Tests.ps1`. Modules are named for their contents, like `ClaimsReporting.psm1`.
- Write full cmdlet and parameter names. ✅ `Get-ChildItem -Path $LogFolder` 🛑 `gci $f`

## 2. 📏 Layout
- 4-space indent, opening brace on the same line. Splat a call too long for one line; no backticks.
- One job per function, about 50 lines at most.
- ♻ Share code as functions in a `.psm1` module loaded with `Import-Module`, never by copying or dot-sourcing scripts between projects (rule of three, `coding-principles`).

## 3. 🛡 Safety
- Start scripts with `Set-StrictMode -Version Latest` and `$ErrorActionPreference = 'Stop'`.
- Wrap risky calls (files, network, databases) in `try`/`catch` with a clear message.
- A failing `.exe` doesn't trigger `catch`. Check `$LASTEXITCODE` right after the call, or `.ExitCode` from `Start-Process -Wait -PassThru`, against that program's own success codes (robocopy 0 to 7; msiexec 0, 1641 and 3010).
- Use `-ErrorAction SilentlyContinue` only where a missing item is normal, and test the result.
- Anything that changes or deletes supports `-WhatIf`:
  ✅ `[CmdletBinding(SupportsShouldProcess)]` with `if ($PSCmdlet.ShouldProcess($Path, 'Remove')) { ... }`
- Exception: the deployment wrapper previews by default, acts only with `-Execute`, and ends a preview with 70024 (decision 0011). Other scripts act by default, except `deliver-code` apply scripts.

## 4. 🎛 Parameters
- Typed and validated; nothing hardcoded (paths, servers, dates).
  ✅ `[Parameter(Mandatory)][ValidateNotNullOrEmpty()][string]$Path` 🛑 `$path = 'C:\Reports'`

## 5. 🔑 Secrets
- Never in code, files or logs. Use `[PSCredential]` parameters or SecretManagement.
  🛑 `$password = 'P@ss'` ✅ `[PSCredential]$Credential`

## 6. 📤 Output
- Return objects, not formatted text. Use `Write-Verbose` for progress and `Write-Warning` for problems.
  ✅ `[PSCustomObject]@{ Name = $n; Status = 'Copied' }` 🛑 `Write-Host "Copied $n"`
- Exit codes and log files follow `logging-standards`; end a script with `exit` and its code. Write any file with `-Encoding UTF8` (5.1 defaults to UTF-16 or ANSI).

## 7. 🪟 PowerShell 5.1 compatibility
- Put `#Requires -Version 5.1` at the top.
- 🛑 No 7-only syntax: ternary `? :`, `??`, `??=`, `&&` / `||`, `ForEach-Object -Parallel`.
- Built-in cmdlets and .NET Framework features only.
- Save as UTF-8 with BOM when a file holds non-English characters.
- Never wrap a generic collection such as `List[object]` in `@()`; use `.ToArray()` or `foreach`. `@()` stays right for command and pipeline results.

## 8. 🧪 Testing (Pester 5)
- Every function has tests in `tests/`, covering normal input, bad input and failure paths.
- Mock every external system. Never touch real servers, shares or data. Use Pester's `TestDrive:` for any path.
- Mocks can't see provider parameters such as `Get-ChildItem -File`; filter with `Where-Object` in code you plan to mock.
- One-off scripts need smoke tests; reusable modules need full coverage.
- Windows ships Pester 3.4, which can't run Pester 5 files. Install 5 first (`-SkipPublisherCheck`).

## 💬 Comments
- Help block (`.SYNOPSIS`, `.PARAMETER`, `.EXAMPLE`) on every script and function.
- Inline comments follow `coding-principles`.
- 🛑 No change logs, dates, author names or commented-out code; Git keeps history.

## 🗂 Git and docs
- One repo per project with a README per `project-docs`.
- Follow `git-standards` and `decision-records`.

## ✅ Self-check before handover
Check every rule above. Run PSScriptAnalyzer and Pester, then report what passed, explain any warnings, and mark untested parts ⚠.
