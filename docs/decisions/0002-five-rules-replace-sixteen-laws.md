# 0002. Replace the 16 Copilot laws with 5 governance rules

- **Date:** 2026-12-18 (recorded 2026-12-20)
- **Status:** Accepted
- **Replaces:** none

## Context
The earlier Copilot setup had 16 laws (SEP, EDIR, GOV and others). They overlapped, cost tokens in every chat, and were hard to check against. SkillsAndMore skills must also work pasted into any LLM.

## Decision
Keep 5 concrete rules plus an icon legend in `skills/governance/SKILL.md`. `skills/governance/law-mapping.md` shows where each old law went. PEOPLE-LAW-01 (participant protection) is dropped for this project at the repo owner's request.

## Alternatives considered
- **Keep all 16 laws:** most complete, but long, overlapping and costly in every chat.
- **Rewrite as about 6 principles:** the first proposal; dropping the people rule left 5.
- **Do nothing (no governance skill):** the model falls back to its own habits on evidence, approval and testing.

## Consequences
- Always-on cost stays under 300 words, and each rule can be checked.
- Detail from the old laws is lost; law-mapping.md is the trail back.
- A team or company setting should bring back a people-protection policy.
