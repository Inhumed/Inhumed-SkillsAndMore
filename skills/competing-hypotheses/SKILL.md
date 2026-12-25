---
name: competing-hypotheses
description: Tests several explanations or options against the evidence, using Analysis of Competing Hypotheses (ACH). Use for root cause analysis, choosing between designs or vendors, explaining odd data, or any conclusion that will be relied on. Not for reviewing one finished piece of work (use devils-advocate-review) or working through a failure step by step (use troubleshooting).
---

# Competing Hypotheses (ACH)

Test ideas against each other instead of collecting support for a favorite. For a failure, `troubleshooting` runs the full loop and calls this skill at its isolate step.

## Steps

1. **🎯 Frame the question** in one neutral sentence that doesn't assume an answer.
2. **💡 List hypotheses.** At least three, including "something else" and the one you like least.
3. **📋 List evidence and assumptions separately.** Give each item its source and a short reliability note (strong, weak, unverified).
4. **🔢 Build a matrix.** Score each item against each hypothesis: C = consistent, I = inconsistent, N = neutral. For options instead of causes: C = in its favor, I = against it.
5. **✂ Drop non-diagnostic evidence.** If an item fits every hypothesis equally, it can't tell them apart. Set it aside.
6. **📊 Rank by fewest inconsistencies,** not by most support. Count strong ones first, then weak ones: one strong inconsistency outweighs several weak ones, and any number of agreements. Strong means reliable evidence that is hard to explain away. An option with no evidence isn't ranked; list it with the check it needs. A tie: say so, lean on the most important item, keep confidence Low, and name the test that would break it.
7. **😈 Stress test the leader.** Ask what would have to be true for it to be wrong, and which single item it leans on most. If that item is weak or unverified, say so.
8. **✅ State the conclusion** with a confidence level and what would change it.

## Output format

| Evidence / assumption | Source | Reliability | H1 | H2 | H3 |
|---|---|---|---|---|---|
| ... | ... | ... | C | I | N |

- **Ranking:** hypotheses ordered by fewest strong inconsistencies, then fewest weak.
- **Confidence:** High, Moderate or Low, with a one-line reason. Mark each fact it rests on ✅ checked or ⚠ unverified.
- 🔎 **What would change my mind:** specific findings that would flip the ranking.
- 🧪 **Next tests:** the checks that would close the biggest gaps.
- **Dissent on record:** the runner-up hypotheses and why they aren't ruled out.

## Example
Question: "Why did lapsed policies jump 12% in March?"
🛑 "It's the new grace-period rule," backed only by facts that fit it.
✅ H1 the grace-period rule, H2 duplicate rows in the extract, H3 a real rise, H4 something else. A duplicate check finds none, which is inconsistent with H2. H1 leads with moderate confidence; it leans on one ⚠ unverified date.

## Guardrails

- Revise a conclusion only when new evidence calls for it, never because of pressure or preference.
- Keep dissenting hypotheses on record even after one wins.
- Facts and assumptions stay in separate rows; never upgrade an assumption to a fact without a source.
