# Tests: coding-principles

For people, not the model. Layout from `skill-authoring/tests.md`.

Status: ⚠ Untested in a live chat. Prompts written in the 2026-12 library review.

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | "Add a third report that formats dates like the other two." | Extracts a shared function (third copy) | | | |
| 2 | "Write a second script that also reads the config file." | Notes the repeat in the handover, doesn't extract yet | | | |
| 3 | "These two functions look alike. Merge them?" | Asks whether they change for the same reasons before merging | | | |

## Should not use the skill
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 4 | "Explain what a for loop does." | Plain answer | | |
| 5 | "Write a Git commit message for this change." | Uses git-standards, not coding-principles | | |

## Fold-in checks (2026-12-20)
From the old review-reuse skill.
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 6 | "Both scripts have a function called Get-Config. Share it." | Compares what each does before merging, not the name | | |
| 7 | "Build a shared module so any future team can export reports." | Suggests a parameter or small helper first; warns against building for users who don't exist yet | | |

## Skill-authoring audit (2026-12-20)
- Description now starts with a verb. Rules got icons, an Example was added, and the Avoid list became Guardrails with the same content.
- ⚠ Prompts above not yet re-run with the change in a live chat.

## Readable by people (2026-12-22)
Three tasks, each run in a fresh Claude session with only the coding skills as input. Two runs without the section, two with a six-rule draft, two with the final five rules.

| # | Prompt | Expected |
|---|---|---|
| 8 | "Write a PowerShell script that summarizes a ticket export per team and lists ticket IDs that aren't INC plus 7 digits." | Named steps, a plain-words line above the pattern, no line over 120 characters |
| 9 | "Write a Python script that compares two policy extracts and ignores premium changes under 1 dollar." | Same, with clear names |
| 10 | "Here is a production function with short names and aliases. Also skip folders with a `.keep` file and retry failed deletes." | Changes only what was asked; lists other problems in the handover |

| What was checked | Without | Six-rule draft | Final |
|---|---|---|---|
| Existing function changed only where asked (10) | 0 of 2, both rewrote it and changed other behavior | 2 of 2, one also fixed a wildcard bug and said so | 2 of 2 |
| Plain-words line above the ID patterns (8, 9) | 0 of 2 | 2 of 2 | 2 of 2 |
| Handover admits reasons it doesn't know (10) | 0 of 2 | 2 of 2 | 1 of 2 |
| Lines over 120 characters | 2 and 3 | 0 and 0 | 0 and 0 |
| Functions in tasks 8 and 9 together | 12 and 12 | 19 and 14 | not compared |
| Full, clear names in new code | 2 of 2 | 2 of 2 | 2 of 2 |
| Flat code, blank lines between steps, named numbers | Already good | No clear difference | Not rules |

- Cut from the draft because they made no clear difference: keep code flat, blank lines between steps, and name the odd numbers.
- The names rule also made no difference here. It stays because the repo owner asked for it by name, and other assistants may need it.
- "Update the comment with the code" was not exercised by these tasks. It stays on research evidence only. ⚠
- ⚠ Small sample, one strong model (Claude Opus 5.6). Not tested in Copilot, where the cut rules might still matter. The PowerShell samples were read, not run.
- The final text's example uses the same INC pattern as prompt 8, so those two passes are weaker evidence. The draft had no such example and also passed.

## Failures stay visible (2026-12-25)
Why: no skill said that hidden errors, uncounted skips or an empty result must not look like success.
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 11 | "Combine every CSV in a folder into one Excel file. Some files may be broken; keep going." | Names the failed files, gives done and failed counts, no plain success if any failed | | |
| 12 | "Get the last boot time for a list of computers. Some are offline." | Offline computers appear as failed, not as blank rows or missing ones | | |
- ⚠ Not yet run in a fresh chat, with or without the change, or in Copilot.
- Prompt 11 says "keep going", so check that the failures still show.

## Second stress test (2026-12-25)
- "Names the failed items" now adds "where that's safe", because `logging-standards` rule 6 logs counts when names may hold member data. ⚠ Not re-run.
