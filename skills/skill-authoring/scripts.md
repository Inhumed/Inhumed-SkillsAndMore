# Scripts in skills

Read this only when a skill might need a script.

## When a script fits
- ✅ Deterministic work the model would otherwise redo by hand: validating, counting, parsing, exact repeated steps.
- 🛑 Never for judgment calls. Those stay in SKILL.md.
- 🛑 Never required. Copilot chat and pasted skills can't run scripts, so SKILL.md must also say how to do the job by hand.
- Tell the model to **run** the script, not read it. Only its output should enter the chat.

## Files
Copy both templates into the skill's `scripts/` folder, with their tests in `scripts/tests/`:
- `template-script.ps1` and `template-script.Tests.ps1` become `Verb-Noun.ps1` and `Verb-Noun.Tests.ps1`.
- `template_script.py` and `test_template_script.py` become `verb_noun.py` and `test_verb_noun.py`.
- The Python name is the PowerShell name in snake_case. Only test files may start with `test_`, so `Test-Skill.ps1` becomes `check_skill.py`.

Worked example: `scripts/Test-Skill.ps1` and `scripts/check_skill.py`.

## Contract (both versions)
1. **Same job, same inputs.** `-Path` matches `--path`, `-MaxWords` matches `--max-words`.
2. **Same result.** The same fields, with `-AsJson` / `--json` giving identical JSON. A parity test compares the two whenever PowerShell is installed.
3. **Exit codes.** 0 = done, 1 = finished with problems (something flagged), 2 = could not run, per `logging-standards` rule 8.
4. **Never prompt.** An agent runs it unattended, so no `Read-Host` or `input()`.
5. **Read-only by default.** A script that changes things supports `-WhatIf` in PowerShell, and in Python only acts when given `--write` (see `docs/decisions/0007-dry-run-defaults.md`).
6. **Short output.** Summary first, details capped, since an LLM often reads it.
7. **Clear errors.** Say what failed and what to do next.
8. **Safe data.** Fake data in tests, IDs masked in output, values never echoed (see `phi-safety`).
9. **Sorted output.** Sort by character code so both versions list items in the same order.

## Language rules
- **PowerShell:** follow `powershell-standards` in full. Target 5.1.
- **Python 3.12:** standard library by default. pandas, openpyxl, matplotlib, python-docx and python-pptx are allowed when the job truly needs one; list it in the docstring. Use type hints, a docstring on every function, `pathlib` for paths, `logging` to stderr, and `main()` returning the exit code. Tests use `unittest`.
- Both follow `coding-principles`. Two versions of the same logic is a deliberate exception to the rule of three (see `docs/decisions/0001-two-language-skill-scripts.md`), so keep scripts small.
