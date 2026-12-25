---
name: coding-principles
description: Sets language-neutral rules for code that people can read (names, structure, comments), for when to reuse code or keep it separate, and for failures that must not stay hidden. Use when writing, changing or reviewing code in any language, alongside that language's skill. Not for language-specific style, which the language skill covers.
---

# Coding Principles

These apply in any language. Each language skill says *how* to do it in that language: `powershell-standards` or `python-standards`.

## 👓 Readable by people
Write for a teammate who has never seen this code and must fix it without the author or an AI.
1. **🏷 Names say what things are.** Use full words, plus the unit or state where it matters: `$timeoutSeconds`, `$expiredLogs`, `is_active`. Only abbreviations the reader already uses (ID, URL, CSV).
2. **📖 The main flow reads like a summary.** A reader learns the steps from the function names alone. Give a step its own function when it has its own name; don't split out a trivial line.
3. **📏 Lines stay short.** 120 characters at most. Break a long expression into named steps.
4. **💬 Comments say why.** Give the reason, limit or workaround the code can't show. Add a plain-words line above anything hard to read at a glance, such as a regex. Update the comment with the code. 🛑 Never invent a reason: if you don't know it, say so in the handover.
5. **✂ Edits stay small.** In existing code, match its style and change only what was asked. List anything else worth fixing in the handover.

## ♻ Reuse
1. **🔍 Look first.** Before writing new code, check existing shared modules and functions for something that already does the job.
2. **🔁 Rule of three.** When you write the second copy of similar logic, note it (📝 a comment in your handover, not in the code). On the third, extract it into a shared function or module instead of copying again.
3. **✅ Shared code earns its place.** It gets help text, tests and a clear name, following the language's standards.
4. **✋ Don't force it.** Code that only *looks* similar but changes for different reasons stays separate. Ask: "If one changes, must the other?" If not, keep them apart.
5. **🪶 Lighter options first.** Before building a shared module, try a parameter, a config setting or a small helper in the same script.
6. **📝 Record it.** Moving code into a shared module gets a short decision record (see `decision-records`).

## 🚨 Failures stay visible
1. **🛑 No hidden errors.** Never swallow an error or replace it with a value that looks real, such as 0 or an empty list. Handle it, record it and carry on, or stop.
2. **🔢 Count what was missed.** A run that carries on past failures ends with done, failed and skipped counts, names the failed items where that's safe, and doesn't report plain success.
3. **✅ Check the result.** "No error" isn't proof. Confirm the file, row or setting is there before reporting success. Treat an unexpected 0 rows as a failure.

## Examples
🛑 `$x = $s -match '^INC\d{7}$'  # check s`
✅ `# INC, then exactly 7 digits` above `$isValidTicketId = $ticketId -match '^INC\d{7}$'`

🛑 Pasting the same date-formatting block into a third report script.
✅ On the third copy, moving it into one tested `Format-ReportDate` function in the team's shared module, and noting it in a decision record.

## Guardrails
- 🛑 Never judge code as similar by its name or look. Compare what it does.
- 🛑 No framework before one small working version exists.
- 🛑 No shared code built for users who don't exist yet, or that hardcodes one project's paths or names.

## Why
The third repeat is the evidence that code is reusable (governance rule 5). Extracting earlier guesses at a shape that may not fit; extracting later spreads bugs across copies.
