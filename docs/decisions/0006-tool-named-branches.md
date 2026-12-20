# 0006. Allow tool-named branches in this repo

- **Date:** 2026-12-20
- **Status:** Accepted
- **Replaces:** none

## Context
`git-standards` rule 3 says branches are named `type/short-description`. Claude's cloud sessions must push to a branch the tool names, such as `claude/project-thread-6psdjk`, so most branches in this repo break the rule.

## Decision
Allow `claude/...` branch names in this repo as an exception to rule 3. The pull request title and commits still follow rules 1 and 3 (`type: summary`). Merged branches are flagged for deletion and deleted once the repo owner agrees.

## Alternatives considered
- **Rename branches after pushing:** extra steps, and the session can't push to other names.
- **Change rule 3 for everyone:** the rule fits normal work; only this tool can't follow it.
- **Do nothing:** the repo keeps breaking its own rule with no record of why.

## Consequences
- The exception is visible instead of silent.
- Branch names don't say what changed, so the PR title must.
