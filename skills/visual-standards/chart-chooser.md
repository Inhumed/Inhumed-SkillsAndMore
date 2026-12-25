# Chart chooser

Read when the visual shows numbers. Pick by what the reader should see (after the Financial Times Visual Vocabulary).

| The reader should see | Use | Avoid | Example |
|---|---|---|---|
| Change over time | Line; columns for 6 or fewer periods | Pie, area stacks with many series | Weekly ticket volume, last 26 weeks |
| Ranking | Bar sorted largest first, horizontal when labels are long | Unsorted bars, pie | Top 10 categories by repeat incidents |
| Size comparison | Bar or column from zero | Bubbles, 3D | Devices per Windows build |
| Part of a whole | Stacked bar; pie only for 2 or 3 parts | Pie with 4+ slices, donut with a hole of text | Share of tickets by channel |
| Above or below a target | Diverging bar around the target line | Two colors with no target line | Each queue's resolution time vs the SLA |
| Spread of values | Histogram or box plot | An average alone | Hours to first response |
| Two measures together | Scatter, labeled "not proof of cause" | Dual-axis line | Package age vs failure rate |
| One headline number | The number in large text with its comparison | A chart with one bar | "137 VPN tickets in Nov, up from 98" |

## Rules
- Fewer than about five values, or values people look up: a table instead, unless the user asked for a chart (`SKILL.md` rule 5).
- Two measures on different scales: two charts side by side, never two y-axes.
- Time runs left to right; label the window ("last 90 days to 2026-12-18").
- Label values directly when there are few; skip gridlines when values are labeled.
- Sort categories by value unless they have a natural order (months, tiers).
