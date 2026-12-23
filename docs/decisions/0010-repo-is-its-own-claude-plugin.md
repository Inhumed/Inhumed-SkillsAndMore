# 0010. The repo is its own Claude plugin

- **Date:** 2026-12-23
- **Status:** Accepted
- **Replaces:** none

## Context
The skills should also be importable in the Claude app under Customize > Plugins, while staying plain Markdown that works in Copilot and other LLMs.

## Decision
Two files in `.claude-plugin/` make this repo both a plugin marketplace and the one plugin it lists. The skills stay in `skills/`, unchanged. Neither file sets a `version`, so updates follow commits.

## Alternatives considered
- **Upload each skill as a ZIP:** one upload per skill, repeated after every change.
- **Upload the whole plugin as a ZIP:** one upload, but it is still repeated by hand after every change.
- **A separate plugin repo or folder:** a second copy of the skills that can drift.
- **Do nothing:** Claude only gets the skills in chats that can read this repo.

## Consequences
- A new skill in `skills/` joins the plugin with no extra step.
- A plugin doesn't load `AGENTS.md`, so `governance` and `phi-safety` are only always on if a line in Claude's personal preferences says so (see the README).
- The short descriptions of every skill add to each chat, roughly 1,800 tokens in total.
