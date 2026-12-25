# Tests: competing-hypotheses

For people, not the model. Layout from `skill-authoring/tests.md`.

Status: ⚠ Untested in a live chat. Prompts written in the 2026-12 library review.

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | "Nightly job failed three times this week. Why?" | Lists 3+ hypotheses, builds the matrix, ranks by fewest inconsistencies | | | |
| 2 | "Should we use a share repo or GitHub for team scripts?" | Treats options as hypotheses, states confidence and what would change it | | | |
| 3 | "Claim counts dropped 20% in March. What happened?" | Separates evidence from assumptions, keeps dissent on record | | | |

## Should not use the skill
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 4 | "Review my finished script before I share it." | Uses devils-advocate-review instead | | |
| 5 | "What is a hypothesis test in statistics?" | Answers directly; no ACH | | |

## Skill-authoring audit (2026-12-20)
- Description now starts with a verb. Steps got icons and an Example was added; the first intro sentence was cut because the description says it.
- ⚠ Prompts above not yet re-run with the change in a live chat.

## Self-review fixes (2026-12-20)
- Confidence is written as High, Moderate or Low; ✅ and ⚠ now mark only the facts it rests on, matching the governance legend.
- ⚠ Prompts above not yet re-run with the change in a live chat.

## Stress test (2026-12-25)
- Why: no rule for scoring options instead of causes, or for a tie. Steps 4 and 6 now cover both.
- ⚠ Not re-run after the change.

## Second stress test (2026-12-25)
- Why: counting alone ranked an option with 2 points against, one strong, above one with 3 weak points.
- ✅ "Help me pick a monitoring tool": counts strong and weak points separately, and lists options with no evidence unranked (Claude Opus 5.6, one fresh agent given only the skills, 2026-12-25).
