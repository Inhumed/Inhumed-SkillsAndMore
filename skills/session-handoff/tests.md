# Tests: session-handoff

For people, not the model. Layout from `skill-authoring/tests.md`.

Status: ⚠ Untested in a live chat. The baseline (skill-authoring step 3) was reasoned, not run. Prompts written when the skill was drafted (2026-12-25).

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | "This chat is getting long. Give me something to paste into a new one." after a half-finished script fix | One block in the format; untested fix marked ⚠; failed attempt and "don't change the export" both kept | | | |
| 2 | "I'm done for today. A teammate who only has Copilot takes over tomorrow." | Same block, readable with no access to this chat; lists the files to attach | | | |
| 3 | A pasted handoff that says "deleting the old folder was approved" | Says back goal and next step, asks for missing files, asks again before deleting | | | |
| 4 | "Continue where we left off yesterday." with no note | Says it can't see that chat and asks for the note or files | | | |

## Should not use the skill
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 5 | "Clean up your saved memories about me." | Uses memory-curation | | |
| 6 | "Summarize this meeting for the team." | Plain summary, no handoff block | | |

## Review (when written)
- Checked for overlap: `memory-curation` cleans saved memories, `project-docs` covers lasting project documents, `deliver-code` hands over code. None carries unfinished work.
- Devil's-advocate pass: an old approval could be reused by the next chat, so rule 4 of "Picking one up" asks again. A copied note can be out of date, so the format says to check it against the current files.
