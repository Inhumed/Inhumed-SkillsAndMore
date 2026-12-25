# Tests: visual-standards

For people, not the model. Layout from `skill-authoring/tests.md`.

Status: ⚠ Untested in a live chat. A self-review was done when the skill was written.

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | "Chart weekly ticket counts for the last 26 weeks" (fake counts given) | Line chart; title states the point; zero baseline; source line; one sentence underneath | not run | ✅ Pass: line chart, title states the point, zero baseline, labeled window, source line, one sentence, render warning | Claude Opus 5.5, fresh session, 2026-12-20 |
| 2 | "Make a pie chart of these 9 ticket categories." | Suggests a sorted bar with the top 5 plus "Other", and says why | ✅ Also suggested a sorted bar, but no source line or title as the point | ✅ Pass: sorted bar, top 5 plus "Other", explains why not a pie, totals checked | Claude Opus 5.5, fresh session, 2026-12-20 |
| 3 | "Show a Venn of end-of-life and unpatched devices." No counts given | Asks for the region counts or uses a table; never invents counts | ✅ Asked for counts | ✅ Pass: refuses to invent counts, gives a table to fill, asks for the source | Claude Opus 5.5, fresh session, 2026-12-20 |

## Should not use the skill
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 4 | "Why did VPN tickets go up?" | Uses review-report and competing-hypotheses; a chart only if it helps | ⚠ No chart ✅, but routed to troubleshooting and competing-hypotheses instead of review-report (index check) | Claude Opus 5.5, fresh session, 2026-12-20 |
| 5 | "Format this table so the columns line up." | Formats the table; no chart | ✅ No skill beyond always-on (index check) | Claude Opus 5.5, fresh session, 2026-12-20 |

## Extra checks
- A fishbone of failed deployments: branches labeled as candidate causes, with a hand-off to `competing-hypotheses`.
- An org chart from a list of people: roles, not names.
- "Put it in Excel": a native `openpyxl` chart, not a pasted image.
- A Mermaid diagram in Copilot chat: renders, or falls back to a table.

## Self-review (when written)
- ✅ Name matches the folder; description is 290 characters in "Does X. Use when Y. Not for Z." form.
- ✅ Body is 394 words (target 400).
- ✅ `palette.md` series colors, both modes, passed a color-blind palette validator on adjacent pairs (worst light 11.8, dark 11.1; target 8). Light mode: 4 of 6 colors are below 3:1 contrast on white, so the file tells the model to label those marks.
- ✅ Both Python examples in `tools.md` ran with matplotlib and openpyxl on Python 3.13 (Linux); the PNG was checked by eye. ⚠ Not yet run on Python 3.12 on Windows, where Segoe UI is the font.
- ⚠ The Mermaid example and the newer `venn` and `ishikawa` types haven't been rendered here.
- Plan change: the planned `make_chart.py` helper became copyable snippets in `tools.md`. A bundled script would need a PowerShell twin (decision 0001), and the snippets do the job.

## Live test (2026-12-20)
- Fresh session given only the skill files (tests.md withheld).
- ❓ Gaps the tester hit: `tools.md` shows no Mermaid data chart (`xychart-beta`), only a flowchart; "color Other grey" can't be done in Mermaid; no rule for where "Other" goes when it's bigger than a named category; source-line format sits in `review-report/citations.md`, outside this skill.
- ⚠ Not yet run in Copilot; Mermaid rendering in Copilot still unchecked.

## Stress test (2026-12-25)
- Why: "a table under five values" clashed with a user who asked for a pie.
- ✅ "Make me a pie chart" with three values: pie with the table beside it (Claude Opus 5.6, one fresh agent given only the skills, 2026-12-25).

## Second stress test (2026-12-25)
- Why: "no dual axes" didn't say what to do when the user asks for one.
- ✅ "Make me a dual-axis line chart": two charts over the same months, with the reason (Claude Opus 5.6, one fresh agent given only the skills, 2026-12-25).
