# 0001. Ship skill scripts in both PowerShell and Python

- **Date:** 2026-12-19
- **Status:** Accepted
- **Replaces:** none

## Context
Some skills benefit from a script for deterministic work, such as the skill checker. PowerShell 5.1 is the main language at work, but some environments can't run PowerShell, including Claude's cloud sandbox by default. Python 3.12 is available at work.

## Decision
A skill that bundles a script ships it twice: `Verb-Noun.ps1` and `verb_noun.py`. Both follow the contract in `skills/skill-authoring/scripts.md`, and a parity test checks that they give the same JSON.

## Alternatives considered
- **PowerShell only:** matches work, but can't run where PowerShell is missing.
- **Python only:** runs almost everywhere, but PowerShell is the team's standard and what the repo owner maintains.
- **Do nothing (no scripts):** every check stays manual and easy to miss. The `ach` name mismatch went unnoticed this way.

## Consequences
- Scripts run in more places, and either version can be used.
- Every change has to be made twice. This is a deliberate exception to the rule of three in `coding-principles`, so skill scripts must stay small.
- Parity tests catch drift only where PowerShell is installed.
