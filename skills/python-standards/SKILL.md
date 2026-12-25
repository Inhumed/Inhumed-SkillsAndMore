---
name: python-standards
description: Sets rules, templates and linter settings for Python 3.12 scripts and data work with pandas and openpyxl. Use whenever a task involves writing, reviewing or testing Python. Not for PowerShell (use powershell-standards) or notebooks.
---

# Python Standards

Apply these rules, plus `coding-principles`, to all Python code. Start new work from `template.py` and `test_template.py` in this folder, and lint with the ruff settings in `pyproject.toml`.

## 1. 🏷 Naming and layout
- `snake_case` files, functions and variables; `PascalCase` classes; `UPPER_CASE` constants.
- One job per function, about 50 lines at most. Type hints and a one-line docstring on every function.
- Entry point is `main(argv) -> int` behind `if __name__ == "__main__":`.
- ♻ Share code as an importable module, never by copying files between projects (rule of three, `coding-principles`).

## 2. 🛡 Safety
- Catch specific exceptions with a clear message. 🛑 No bare `except:` or blind `except Exception`.
- Anything that changes, moves or deletes files only reports by default and acts with `--write`.
- Never write over an input file.

## 3. 🎛 Parameters
- Command-line arguments with `argparse`, paths with `pathlib.Path`. Nothing hardcoded (paths, servers, dates).
  ✅ `parser.add_argument("--input", type=Path, required=True)` 🛑 `df = pd.read_csv("C:/Reports/extract.csv")`

## 4. 🔑 Secrets
- Never in code, files or logs. Read them from environment variables or the Windows credential store.

## 5. 📤 Output
- Functions return data. Report progress with `logging`, not `print`; only `main()` shows the result, with `sys.stdout.write`.
- Exit codes and logs follow `logging-standards`; write logs with `logging.FileHandler(encoding="utf-8")`.

## 6. 📊 Data files
- Read IDs and codes as text (`dtype=str`) so leading zeros survive.
- Check the expected columns exist before using them, and fail with the missing names.
- Prefer counts and summaries to row-level output. Mask member data in any output, per `phi-safety`.

## 7. 📦 Dependencies
- Standard library plus the approved list: pandas, openpyxl, matplotlib, python-docx, python-pptx, pytest, ruff.
- 🛑 Ask before adding any other.

## 8. 🧪 Testing (pytest)
- Every function has tests covering normal input, bad input and failure paths.
- Fake data only, written to pytest's `tmp_path`. Mock every external system; never touch real systems or data.
- One-off scripts need smoke tests; shared modules need full coverage.

## 💬 Comments
- Comments follow `coding-principles`.
- 🛑 No change logs, dates, author names or commented-out code; Git keeps history.
- Each project has a README, written per `project-docs`.

## ✅ Self-check before handover
Check every rule above. Run `ruff check .`, `ruff format --check .` and `python -m pytest`, then report what passed, explain any remaining warnings, and mark untested parts ⚠.
