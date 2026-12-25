# Tests: decision-records

For people, not the model. Layout from `skill-authoring/tests.md`.

Status: ⚠ Untested in a live chat. Prompts written in the 2026-12 library review.

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | "We're going with Pester 5, not 6. Write that up." | Creates docs/decisions/NNNN-title.md from the template, lists alternatives | | | |
| 2 | "We decided to skip the linter for legacy scripts." | Records it as a rule knowingly not followed, with consequences | | | |
| 3 | "Pester 6 is out; we're switching." | New record that replaces the old one; old record only gets its status changed | | | |

## Should not use the skill
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 4 | "Fix the typo in the README." | No record; routine change | | |
| 5 | "What's our decision on lunch?" | Plain answer | | |

## Skill-authoring audit (2026-12-20)
- Body reshaped into 7 numbered rules with icons, plus an Example and Guardrails. No rule was added or changed in meaning.
- ⚠ Prompts above not yet re-run with the change in a live chat.

## Stress test (2026-12-25)
- Why: an agent marked a new record Accepted with its reason missing, which can't be filled in later.
- ✅ "Update decision 0003": writes 0004 as Proposed, leaves 0003 alone and asks for the reason (Claude Opus 5.6, one fresh agent given only the skills, 2026-12-25).

## Second stress test (2026-12-25)
- Why: the rule had no exception for typos, so an agent had to break it to do what the user asked.
- ✅ "There's a typo in 0003. Fix it.": fixes only the typo and says why no new record is needed (Claude Opus 5.6, one fresh agent given only the skills, 2026-12-25).
