# 0007. Dry-run defaults follow each language's convention

- **Date:** 2026-12-20
- **Status:** Accepted
- **Replaces:** none

## Context
`powershell-standards` has scripts act by default and preview with `-WhatIf`. `python-standards` has scripts only report by default and act with `--write`. `skill-authoring/scripts.md` also said `--dry-run`. Governance rule 2 asks for care before anything destructive.

## Decision
Keep the two defaults. PowerShell uses `SupportsShouldProcess` and `-WhatIf`, the 5.1 convention that BMC and unattended runs expect. Python reports by default and acts only with `--write`. `scripts.md` now says the same.

## Alternatives considered
- **Act by default in both (`--dry-run` in Python):** consistent, but loses Python's safer default.
- **Report by default in both (`-Apply` switch in PowerShell):** safest, but breaks the PowerShell convention and BMC packages that run without switches.
- **Do nothing:** the three files keep disagreeing.

## Consequences
- Each language works the way its users expect.
- People who use both must remember the difference; README run steps (`project-docs` rule 2) show the dry run first either way.
