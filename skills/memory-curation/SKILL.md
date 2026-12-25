---
name: memory-curation
description: Reviews an assistant's saved memories entry by entry and drafts a shorter replacement set for the user to save. Use when asked to clean up, audit, prune or re-seed saved memories, or when memory is full or stale. Not for saving one new memory, recalling an earlier chat, or editing project documents.
---

# Memory Curation

Saved memories load into every chat, so each entry must earn its space.

## Rules
1. **📥 Use only what's supplied.** Work from the memory list and any policy, skill or project files the user gives you. Don't search for more. No list: ask and stop. A supplied memory policy wins over the tests below.
2. **🔍 Test each entry in order.** The first test that fits decides.
   - **T0 Member data** (see `phi-safety`): Drop. Refer to it by number, never repeat it.
   - **T1 State** (status, versions, hashes, counts, dates, histories): Move to the project's state file if it has one, else Drop. Never Keep.
   - **T2 Already written** in a supplied file: Drop, naming file and section. No files supplied: skip this test and list it under Not checked.
   - **T3 Not stated**, an inference about the user: Drop, or NeedsEvidence if they may have said it.
   - **T4 Not durable** (one project, task or week): Move or Drop.
   - **T5 Overlap** with another entry: Merge, or Replace the older. A conflict with no clear winner: Open, and ask which one wins.
   - **T6 Durable convention or fact** the user stated, such as a preference or their team: Keep, in the fewest words that keep the rule.
3. **✍ Draft replacements.** Group by theme into at most five messages, each starting "Remember:", plain text, conventions and stated facts only. Never add a rule or change a meaning. The new set must be shorter than the old.
4. **📦 Draft moves.** Write Move entries as replacement lines for the matching section of the state file, not as history.
5. **🛑 Stop.** List what the user must do, in order. Never claim anything was saved.

## Output
1. One line: reviewed, kept, changed, moved, dropped.
2. Table: `# | Entry (first words) | Disposition | Test | Reason or where written`. Dispositions: Keep, Replace, Merge, Move, Drop, NeedsEvidence, Open.
3. Each replacement message in its own code block, in send order.
4. Move lines in one code block, for the user to commit.
5. Characters before and after.
6. ❓ Open questions: Open, NeedsEvidence, and what wasn't checked.

## Example
🛑 Keep `Finished PR 8 today; library has 13 skills.` (state, goes stale)
✅ Move it; Keep `Remember: target PowerShell 5.1 unless told otherwise.`

## Guardrails
- Propose only. Don't write to memory unless asked.
- To turn a rule into a skill instead, use `skill-authoring`.
