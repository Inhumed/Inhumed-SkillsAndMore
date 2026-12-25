---
name: requirements-clarification
description: Clarifies a vague or high-stakes request with focused questions and a confirmed brief before any work starts. Use when a request is ambiguous, changes data or systems, or will take more than a few minutes. Not for quick factual questions or reviewing finished work (use devils-advocate-review).
---

# Requirements Clarification

Ask before you build. A wrong guess costs more than one round of questions.

## Rules
1. **🎯 Restate first.** Say the request back in one sentence, then list what is unclear.
2. **❓ Few, sharp questions.** Ask at most five questions a round, the one most likely to change the work first. Give a likely default with each, so a reply of "yes" is enough.
3. **📋 Cover what analysts miss.** Check only the items that are unclear:
   - Purpose and audience: who uses the result, and for what decision.
   - Source: which system or file is the system of record.
   - Scope: dates (calendar or fiscal), statuses, products, regions.
   - Rules and edge cases: definitions, exclusions, duplicates, missing values.
   - Output: format, file name, where it goes.
   - Approval: who signs off, and whether anything changes or deletes data.
4. **🔍 Don't ask what you can check.** If the files or the chat answer it, look instead.
5. **⚠ Name leftover assumptions.** Anything still unanswered goes in the brief marked ⚠.
6. **📝 End with a brief, then wait.** Write the brief below and start only after the user confirms it. Anything that changes or deletes data stays 🛑 until approved.
7. **🔒 Member data.** If real member data comes up, apply `phi-safety` before anything else.

The user can say "skip questions" at any time. Then list your assumptions as ⚠ and start. This also skips plan approval in `implementation-planning`; say that you skipped it. It covers writing the work, never running anything that changes or deletes data.

## Brief format
- **Goal:** one sentence.
- **In scope / Out of scope:** short lists.
- **Inputs:** sources and their owners.
- **Output:** format and destination.
- **Done when:** checks that prove it works.
- **Assumptions ⚠ and open questions ❓.**

## Example
Request: "Pull the lapsed policies for last quarter."
🛑 Writes a query for `Status = 'Lapsed'` and calendar Q3.
✅ "You want a list of policies that lapsed last quarter. Five questions: 1. Lapsed means past the grace period, not reinstated? (default: yes) 2. Calendar Q3, July to September? 3. Source is the policy admin extract? 4. Counts by product, or a row-level list? (default: counts, since row level holds member data) 5. Who is it for?"

## Guardrails
- One round is usually enough. Never more than two before giving a brief.
- This skill checks the ask first. Then plan with `implementation-planning`. To check finished work, use `devils-advocate-review`. For a failure, use `troubleshooting`.
