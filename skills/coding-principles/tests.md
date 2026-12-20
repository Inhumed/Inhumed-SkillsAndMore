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
