# 0009. Hand-delivered apply scripts preview by default

- **Date:** 2026-12-21
- **Status:** Accepted
- **Replaces:** none

## Context
Decision 0007 has PowerShell scripts act by default and preview with `-WhatIf`. `deliver-code` hands the user one-off apply scripts that move, rename or delete files in a repository the assistant can't see. The user runs them by hand, not through BMC.

## Decision
Apply scripts from `deliver-code` preview by default and change files only with `-Execute`. A preview ends with the project's dry-run exit code, never the success code. Everything else follows `powershell-standards`.

## Alternatives considered
- **Follow 0007 (`SupportsShouldProcess`, `-WhatIf`):** consistent, but one missed switch runs an unreviewed change against files the assistant never saw.
- **Do nothing:** the skill breaks 0007 with no record of why.

## Consequences
- A forgotten switch only previews.
- People must remember that apply scripts differ from normal scripts; the hand-over always shows both runs.
