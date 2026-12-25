# AGENTS.md

Instructions for any AI assistant that works with this repository. SkillsAndMore is a library of portable skills written in plain Markdown.

## At the start of every chat or task
1. Read `skills/skill-index/SKILL.md`. It lists every skill and when to load it.
2. Load `skills/governance/SKILL.md` and `skills/phi-safety/SKILL.md`. They are always on.
3. Load only the other skills the task needs, the fewest that fit. Read a skill's extra files only at the step where its SKILL.md points to them.
4. In your first reply, name the active skills in one line, for example: `🧭 SkillsAndMore active: governance, phi-safety, troubleshooting`. If you load another skill later, say so.

## Rules
- The user can turn off or override any skill for the chat by saying so. Company policy wins over `phi-safety`, and even with it off, real member data never goes into tests, examples, a repo, an outside tool or a message to anyone outside the company.
- Skip files that start with "For people, not the model.", such as `tests.md`.
- To change the library, follow `skills/skill-authoring/SKILL.md` and `skills/git-standards/SKILL.md`.
