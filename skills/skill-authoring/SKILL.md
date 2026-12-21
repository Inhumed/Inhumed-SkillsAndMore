---
name: skill-authoring
description: Creates, revises or reviews a SkillsAndMore skill (SKILL.md) so it follows the shared format and works in any LLM. Use when asked to write a new skill, turn a repeated workflow into a skill, or fix a skill that isn't loaded or followed. Not for simply using an existing skill.
---

# Skill Authoring

Every skill must work when pasted into any chat, including Copilot. Write for that.

## Steps

1. **🎯 Capture intent.** Find out what task the skill covers, who uses it, what goes wrong today without it, and when it should and shouldn't load. Ask at most four questions. Mark unknowns ❓.
2. **🔍 Check it's needed.** If an existing skill covers it, extend that skill instead. If the model already does the task well without help, don't write one.
3. **🧪 Baseline.** Run three realistic prompts *without* the skill. Note what goes wrong. These failures are what the skill must fix, and nothing more.
4. **✍ Draft from `template.md`.**
   - `name`: lowercase letters, numbers and hyphens, up to 64 characters, and exactly the folder name. Tools skip a skill silently when they differ.
   - `description`: "Does X. Use when Y. Not for Z." Under 400 characters. Say *when*, never summarize the steps, or the model follows the summary and skips the body.
   - Body: short numbered rules with icons, one default instead of a menu of options, a short *why* where it isn't obvious, one example, and guardrails.
   - Budget: aim for 400 words, 600 at most. Move detail to separate files one level down, each with a "read when…" pointer.
   - Script: only for deterministic work, never required. Read `scripts.md`, then start from `template-script.ps1` and `template_script.py`, with tests `template-script.Tests.ps1` and `test_template_script.py`.
5. **✂ Trim and check portability.**
   - Deletion test: cut any line that wouldn't change what the model does.
   - Don't explain what the model already knows.
   - Use one term per idea throughout.
   - No tool-only features, no required scripts, forward slashes in paths.
   - No facts that go stale, such as versions or dates, unless pinned on purpose.
   - Fake data only (see `phi-safety`).
6. **✅ Test with it.** Run the same three prompts with the skill, plus two near misses that share words but shouldn't use it. Record prompts and results in the skill's `tests.md`. The skill stays ⚠ until it passes in a live chat. Test in Copilot when you can.
7. **😈 Review.** Run `devils-advocate-review` on the draft. Fix every 🛑.
8. **📝 Register.** Run `scripts/check_skill.py`, or `scripts/Test-Skill.ps1` where PowerShell is installed, or check step 4 by hand. A sandbox without PowerShell, such as Copilot's, uses the Python one. Add one line to `skill-index` and the README. Commit on a branch and open a pull request per `git-standards`. 🛑 The repo owner approves before merge.

**Revising a skill:** run steps 3 and 5 to 8 against the change, and update `tests.md`.

## Example description
🛑 `Helps with SQL. First checks the schema, then writes the query, then explains it.`
✅ `Writes and reviews T-SQL for SQL Server. Use when a task involves a query, stored procedure or schema change. Not for Excel formulas.`

## Guardrails
- One skill, one job. Split a skill that needs "and also" to describe it.
- Prefer rules the model can check itself against, over advice.
