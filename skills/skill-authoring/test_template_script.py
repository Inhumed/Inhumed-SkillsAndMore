"""TEMPLATE tests for template_script.py, with a parity test against template-script.ps1.

Run from the repo root:  python -m unittest discover -s skills/skill-authoring -p test_template_script.py
Copy into the skill's scripts/tests/ folder and rename with the script.
"""

from __future__ import annotations

import contextlib
import io
import json
import shutil
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import template_script  # noqa: E402


def make_folder(root: Path) -> Path:
    """Fake files only: one short, one long, one ignored."""
    (root / "short.md").write_text("one two three", encoding="utf-8")
    (root / "long.md").write_text("word " * 11, encoding="utf-8")
    (root / "ignored.txt").write_text("word " * 50, encoding="utf-8")
    return root


def run_main(*args: str) -> int:
    with contextlib.redirect_stdout(io.StringIO()), contextlib.redirect_stderr(io.StringIO()):
        return template_script.main(list(args))


class NormalInputTests(unittest.TestCase):
    def test_counts_and_flags(self):
        with tempfile.TemporaryDirectory() as temp:
            result = template_script.measure_text_files(make_folder(Path(temp)), max_words=10)
        self.assertEqual(result["checked"], 2)
        self.assertEqual(result["flagged"], 1)
        self.assertEqual([i["name"] for i in result["items"]], ["long.md", "short.md"])

    def test_empty_folder(self):
        with tempfile.TemporaryDirectory() as temp:
            self.assertEqual(template_script.measure_text_files(Path(temp))["checked"], 0)


class ExitCodeTests(unittest.TestCase):
    def test_flagged_exit_1(self):
        with tempfile.TemporaryDirectory() as temp:
            self.assertEqual(run_main("--path", str(make_folder(Path(temp))), "--max-words", "10"), 1)

    def test_clean_exit_0(self):
        with tempfile.TemporaryDirectory() as temp:
            self.assertEqual(run_main("--path", str(make_folder(Path(temp)))), 0)

    def test_missing_folder_exit_2(self):
        self.assertEqual(run_main("--path", str(HERE / "no-such-folder")), 2)


def find_powershell() -> str | None:
    """Prefer Windows PowerShell 5.1 (the target), else PowerShell 7."""
    return shutil.which("powershell") or shutil.which("pwsh")


@unittest.skipUnless(find_powershell(), "PowerShell is not installed")
class ParityTests(unittest.TestCase):
    def test_same_json_as_powershell(self):
        with tempfile.TemporaryDirectory() as temp:
            folder = make_folder(Path(temp))
            completed = subprocess.run(
                [find_powershell(), "-NoProfile", "-File", str(HERE / "template-script.ps1"),
                 "-Path", str(folder), "-MaxWords", "10", "-AsJson"],
                capture_output=True, text=True, encoding="utf-8", check=False,
            )
            self.assertEqual(json.loads(completed.stdout), template_script.measure_text_files(folder, 10))
            self.assertEqual(completed.returncode, 1, completed.stderr)


if __name__ == "__main__":
    unittest.main()
