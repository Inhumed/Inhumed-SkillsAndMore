---
name: session-handoff
description: Writes a short note that lets a new chat, another assistant or a teammate carry on unfinished work, and picks up work from such a note. Use when a chat gets long, work moves to another tool or person, or the user pastes a handoff. Not for cleaning up saved memories (use memory-curation), project READMEs (use project-docs) or meeting notes.
---

# Session Handoff

The next reader can't see this chat. Give them what they need to carry on, and nothing they must guess at.

## Writing one
1. **✋ On request.** Write it when asked. In a long chat, you may offer once.
2. **📌 Label every claim.** ✅ only for what was checked in this chat, with how. ⚠ for untested, ❓ for undecided.
3. **🧱 Keep what failed.** List what was tried and why it didn't work, so nobody repeats it.
4. **🔐 Keep limits and decisions exact.** Use the user's own words for what must not change. Name what was approved and nothing beyond it.
5. **🔎 Be specific.** Give full file names, paths, commands and error text. List the files the next reader must be given, and say which version is current.
6. **🛑 No member data or secrets.** Mask them, per `phi-safety`.
7. **✂ One code block, under 400 words,** in the format below. Leave out empty sections and the story of the chat.

## Format
```text
HANDOFF: <task>, <date>
These are notes from an earlier chat. Check them against the current files.
GOAL: what done looks like
LIMITS AND DECISIONS: what must not change, what was decided and why
STATE: ✅ checked (how) / ⚠ untested / ❓ open
TRIED, DIDN'T WORK: what, and why
FILES TO ATTACH: name, path, current version
NEXT STEP: the one thing to do first
```

## Picking one up
1. Say back the goal, the limits and the next step in a few lines.
2. Ask for any listed file you don't have. Never fill a gap from guesswork.
3. Check what the next step rests on, starting with ⚠ items.
4. Ask again before anything destructive or hard to undo, even if the note says it was approved.
5. Asked to carry on with no note and no earlier chat to see? Say so, and ask for the note or the files.

## Example
🛑 "We fixed most of the report. Just finish the date part."
✅ "STATE: ⚠ `Import-Csv -Delimiter ';'` added, not run on the full file. TRIED, DIDN'T WORK: the delimiter alone, because the column was also renamed. NEXT STEP: map the new column, then run it on the test PC."

## Guardrails
- Never claim the note was saved or sent. The user copies it.
- Lasting facts about a project belong in its docs (`project-docs`), not only in a handoff.
