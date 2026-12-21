# 0008. AGENTS.md is the single onboarding source

- **Date:** 2026-12-20
- **Status:** Accepted
- **Replaces:** none

## Context
An assistant opening this repo needs to know to read the skill index first, keep governance and phi-safety on, and load few other skills. Until now that lived only in one Claude project's settings, which no other tool reads. Claude Code looks for `CLAUDE.md`, Copilot for `.github/copilot-instructions.md`, and many tools for `AGENTS.md`.

## Decision
`AGENTS.md` at the repo root holds the onboarding instructions. `CLAUDE.md` imports it, and `.github/copilot-instructions.md` points to it, each in one line. The README's starter prompt for chat tools tells the assistant to follow `AGENTS.md`. It doesn't restate the rules.

## Alternatives considered
- **Full instructions in each tool's file:** each works on its own, but the three copies drift apart.
- **README only:** people read it, but tools don't load it automatically.
- **Do nothing:** every tool and chat needs the instructions pasted in by hand.

## Consequences
- One file to change when onboarding changes.
- Tools that ignore `AGENTS.md` and imports depend on the one-line pointer being followed.
- Project settings in Claude can shrink to "Follow AGENTS.md in the SkillsAndMore repo".
