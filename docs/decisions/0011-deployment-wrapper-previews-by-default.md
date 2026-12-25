# 0011. The deployment wrapper previews by default

- **Date:** 2026-12-25
- **Status:** Accepted
- **Replaces:** none

## Context
Decision 0007 has PowerShell scripts act by default and preview with `-WhatIf`. The deployment wrapper installs, repairs and removes software, usually as SYSTEM. It already previews by default, but `powershell-standards` didn't say so.

## Decision
The deployment wrapper previews by default and makes changes only with `-Execute`. A preview ends with 70024, never a success code. The BMC and Intune commands that the wrapper's tooling generates always include `-Execute`. Decision 0007 still covers every other PowerShell script, and 0009 still covers hand-delivered apply scripts.

## Alternatives considered
- **Follow 0007 (`-WhatIf`):** consistent, but one missed switch makes real changes on a PC.
- **Preview by default in all PowerShell:** changes every existing script for one project's need.
- **Do nothing:** the skill and the wrapper keep disagreeing.

## Consequences
- A forgotten switch only previews.
- A deployment command typed by hand without `-Execute` installs nothing and returns 70024. Never add 70024 to a BMC or Intune success list.
- People must remember that the wrapper differs from other scripts.
