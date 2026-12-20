---
name: coding-principles
description: Sets language-neutral rules for when to reuse code and when to keep it separate, built on the rule of three. Use when writing or changing code in any language, alongside that language's skill. Not for language-specific style, which the language skill covers.
---

# Coding Principles

These apply in any language. Each language skill says *how* to share code in that language: `powershell-standards` or `python-standards`.

## ♻ Reuse
1. **🔍 Look first.** Before writing new code, check existing shared modules and functions for something that already does the job.
2. **🔁 Rule of three.** When you write the second copy of similar logic, note it (📝 a comment in your handover, not in the code). On the third, extract it into a shared function or module instead of copying again.
3. **✅ Shared code earns its place.** It gets help text, tests and a clear name, following the language's standards.
4. **✋ Don't force it.** Code that only *looks* similar but changes for different reasons stays separate. Ask: "If one changes, must the other?" If not, keep them apart.
5. **🪶 Lighter options first.** Before building a shared module, try a parameter, a config setting or a small helper in the same script.
6. **📝 Record it.** Moving code into a shared module gets a short decision record (see `decision-records`).

## Example
🛑 Pasting the same date-formatting block into a third report script.
✅ On the third copy, moving it into one tested `Format-ReportDate` function in the team's shared module, and noting it in a decision record.

## Guardrails
- 🛑 Never judge code as similar by its name or look. Compare what it does.
- 🛑 No framework before one small working version exists.
- 🛑 No shared code built for users who don't exist yet, or that hardcodes one project's paths or names.

## Why
The third repeat is the evidence that code is truly reusable (governance rule 5). Extracting earlier guesses at a shape that may not fit; extracting later spreads bugs across copies.
