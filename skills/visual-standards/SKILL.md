---
name: visual-standards
description: Picks, builds and checks charts and diagrams so each one makes one clear, sourced point and reads well in light and dark mode. Use when a report, plan, review or doc needs a chart, diagram or visual summary. Not for deciding what the data means (use review-report and competing-hypotheses).
---

# Visual Standards

A visual earns its place by making one point faster than a sentence or a table could.

## Steps
1. **🔢 Numbers or ideas?** Numbers get a data chart: read `chart-chooser.md`. Processes, causes, plans and relationships get a diagram: read `diagram-chooser.md`.
2. **🎯 Name the message.** Write the title as the point, in one sentence: "Repeat VPN tickets doubled since August", not "Tickets by month". If you can't, the visual isn't needed yet.
3. **🧭 Pick the type** from the chooser by what the reader should see.
4. **🛠 Pick the tool** by where it will be read (Excel, Word, Markdown or chat): read `tools.md`. Colors come from `palette.md`.
5. **✅ Check it** against the rules before showing it.

## Rules
1. **🎯 One message per visual,** stated in its title.
2. **🔢 Real, cited data only.** A source line under every chart, per `review-report/citations.md`. Never make up numbers, even "for illustration", and never fill a Venn region without a real count.
3. **📏 Honest scales.** Bars start at zero. Label units and the time window. No 3D, no dual axes: for two measures, draw two charts over the same time axis and say why.
4. **🎨 Color carries meaning.** Use `palette.md` in its order. Red, amber and green are kept for status and always come with a label or icon, so nothing relies on color alone.
5. **🪧 A table when it's clearer:** fewer than about five values, or values people need to look up. If the user names a chart type, draw it if it's honest, with the table beside it.
6. **🔍 A diagram is not proof.** A fishbone lists candidate causes; testing them is `competing-hypotheses`' job.
7. **🛡 Roles, not names,** in org charts and flows, and `phi-safety` for every label.
8. **💬 One sentence under each visual** saying what it shows, for anyone who skims or can't see it.

## Example
Ask: "Chart our ticket categories."
🛑 A nine-slice pie titled "Categories", in rainbow colors, with no source.
✅ A sorted bar titled "VPN is a third of all tickets", with the top five categories plus "Other", a zero baseline, the source line `JSM export, 2026-12-18, JQL "...", 4,212 rows`, and one sentence underneath.

## Guardrails
- 🛑 If the tool can't draw the visual faithfully, use a table, not a misleading picture.
- ⚠ You can't see how a chart renders. Say so, and ask the reader to check labels and overlaps before sharing.
- This skill draws. What the data means is `review-report`'s job.
