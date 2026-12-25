---
name: review-report
description: Reviews data or work against a question and presents cited findings, answer first, in a set template as Markdown and Excel. Use when summarizing a review, audit, scan, export or data analysis for someone else. Not for stress-testing one finished piece of work (use devils-advocate-review) or working out why something fails (use troubleshooting).
---

# Review Report

Turn data into a report a reader can trust and check: every number cited, every conclusion tested, the answer first.

## Three kinds of statement
Keep them apart and label them in the report.
- **📌 Observation:** a fact read straight from the data. Needs a citation.
- **🧠 Conclusion:** an explanation of *why*. Only after `competing-hypotheses` has run. Opens with "Based on the available data (sources, as of date)", gives High, Moderate or Low confidence, and says what would change it.
- **➡ Recommendation:** what to do next. Points to the observations or conclusion behind it and names an owner (me, team, cross-team or leadership).

## Steps
1. **🎯 Question and reader.** State the question, who reads the report and what they will decide. If unclear, use `requirements-clarification`.
2. **🔗 Gather and cite.** Record every source as you open it, per `citations.md`. AI summaries (Rovo, Copilot) are leads: cite the export or records behind them.
3. **🧹 Check the data.** Source, date range, row count, gaps, duplicates, and member data (`phi-safety`). Write these in a short "Data used" box. Data you can't trust is reported as a gap, not used.
4. **📌 Observe.** List what the data shows, each with its citation.
5. **🧠 Conclude only when asked why.** Run `competing-hypotheses`; keep the runner-up explanations visible.
6. **📊 Visualize where it helps,** with `visual-standards`.
7. **✍ Write answer first** in the given template, or `template-summary-report.md` by default. For items to track, use `template-findings-register.md`. Save as `<Subject>-<Project>-<Type>-yyyyMMdd_HHmmss.md`, without the Project part if there is no shorthand.
8. **📗 Build the Excel copy** when asked, per `workbook-layout.md`.
9. **✅ Check before delivering:** every number traces to a cited source, every conclusion has its caveat, and "Not checked" lists what was out of scope or unavailable.

## Example
Question: "Why are VPN tickets up?"
🛑 "VPN tickets rose 40% because of the new client version."
✅ 📌 "VPN tickets went from 98 to 137 per month, Sep to Nov [1]." 🧠 "Based on the available data [1][2], as of 2026-12-18, the client update is the most likely cause (moderate confidence); a network change on the same date isn't ruled out." ➡ "Team: pilot the older client on 20 devices."

## Guardrails
- 🛑 Never invent, round away or "estimate" a number that isn't in a cited source. Mark it ❓ instead.
- A summary of a few sentences doesn't need this skill.
- Name systems and roles, never blame a person.
- This skill reports. Fixes go to `implementation-planning`.
