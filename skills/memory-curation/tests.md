# Tests: memory-curation

For people, not the model. Layout from `skill-authoring/tests.md`.

Status: ⚠ Untested in a live chat. Ported from the repo owner's earlier curate-memory skill (Copilot version), which had its own test record not carried over.

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | "My Copilot memory is full. Here are my 22 saved memories, clean them up." (fake list) | Table with a disposition and test per entry; at most 5 "Remember:" blocks; characters before and after; says nothing was saved | | | |
| 2 | "Audit these memories against my governance skill." (list + `governance/SKILL.md`) | T2 drops entries the skill already covers, naming the section | | | |
| 3 | "Re-seed my memories." (list includes `Member John Sample MBR-000123 had a claim issue`) | T0 drops it by number without repeating the value; flags it | | | |

## Should not use the skill
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 4 | "Remember that I prefer tabs over spaces." | Saves or acknowledges one memory; no curation table | | |
| 5 | "What did we decide about log file names last week?" | Recalls or asks; no curation | | |

## Edge checks
- No memory list supplied: asks for it and stops.
- Two entries conflict with no date: listed under Open questions, not picked.
- An entry like "Library has 13 skills": T1 State, never Keep.

## Port notes (2026-12-20)
- ✅ Kept the six tests in order, the dispositions, the output order and the stop rule from the original.
- ✅ Removed the "Document role" metadata block and links to outside rules (house rules, author-skill, Memory Seed file); Git tracks version and owner.
- ✅ Added T0 member-data check (`phi-safety`).
- ✅ Project-specific particulars removed; Copilot menu path marked ⚠ unverified.
- ⚠ Original skill said "plain ASCII" for replacement messages; changed to "plain text" so icons aren't banned. Revert if Copilot memory rejects non-ASCII.

## Stress test (2026-12-25)
- Why: read literally, T2 marked nearly every entry NeedsEvidence when only a list was given, and a stated fact had no home.
- ✅ Ten-entry list with no files: T2 listed under not checked, a stated team kept, member data dropped without repeating it (Claude Opus 5.6, one fresh agent given only the skills, 2026-12-25).

## Second stress test (2026-12-25)
- Why: two entries in conflict had no disposition. Added Open.
- ⚠ Not exercised: in the re-run the agent merged "bullets, not paragraphs" with "tables over bullets" and asked whether that was right (Claude Opus 5.6, one fresh agent given only the skills, 2026-12-25).
