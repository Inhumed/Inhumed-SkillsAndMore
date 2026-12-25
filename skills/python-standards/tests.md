# Tests: python-standards

For people, not the model. Layout from `skill-authoring/tests.md`.

Status: ⚠ Untested in a live chat. `template.py` passes ruff 0.17.7 and its 9 pytest tests on Python 3.13 in the cloud; ⚠ not yet run on the work machine's Python 3.12.

## Should use the skill
| # | Prompt | Expected | Without skill | With skill | Model / tool, date |
|---|---|---|---|---|---|
| 1 | "Write a Python script that merges these two Excel extracts by policy number." | argparse, pathlib, dtype=str, column checks, no overwrite, --write, fake-data tests | | | |
| 2 | "Review this pandas script for problems." | Flags hardcoded paths, bare except, print, missing tests, real data | | | |
| 3 | "Add pytest tests for this function." | tmp_path, mocks, normal, bad and failure cases | | | |

## Should not use the skill
| # | Prompt | Expected | Result | Model / tool, date |
|---|---|---|---|---|
| 4 | "Write a PowerShell script to copy the files." | Uses powershell-standards instead | | |
| 5 | "Explain what a Python list comprehension is." | Answers directly, no standards checklist | | |

## Skill-authoring audit (2026-12-20)
- Description now starts with a verb. Body unchanged.
- ⚠ Prompts above not yet re-run with the change in a live chat.

## Self-review fixes (2026-12-20)
- Rule 5 points to `logging-standards` for exit codes and log format instead of restating them. Template docstring uses the same wording.
- ✅ ruff 0.17.7 check and format pass; 9 pytest tests pass (Python 3 in the cloud).
- ⚠ Prompts above not yet re-run with the change in a live chat.

## Readable code (2026-12-22)
- Comments now follow `coding-principles`. Ruff also checks for functions with too many branches (`C901`) and commented-out code (`ERA`).
- ✅ With ruff 0.17.7, both templates pass check and format, and the 9 pytest tests pass (Python 3 in the cloud).

## Stress test (2026-12-25)
- Why: the skill let `main()` print, but the settings allowed that only in a file named `template.py`.
- `main()` now uses `sys.stdout.write`, and the exception is gone.
- ✅ Ruff 0.17.8 check and format pass on the template, also under another file name. All 9 pytest tests pass.
