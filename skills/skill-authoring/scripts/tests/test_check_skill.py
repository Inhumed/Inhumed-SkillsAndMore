"""Tests for check_skill.py, including a parity test against Test-Skill.ps1.

Run from the repo root:  python -m unittest discover -s skills/skill-authoring/scripts/tests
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

TESTS_DIR = Path(__file__).resolve().parent
SCRIPTS_DIR = TESTS_DIR.parent
REPO_ROOT = SCRIPTS_DIR.parents[2]
FIXTURE_SOURCE = TESTS_DIR / "fixtures" / "library"
EXPECTED = json.loads((TESTS_DIR / "fixtures" / "expected.json").read_text(encoding="utf-8"))

sys.path.insert(0, str(SCRIPTS_DIR))
import check_skill  # noqa: E402


def build_fixture(target: Path) -> Path:
    """Copy the fixture library, turning each SKILL.fixture.md into SKILL.md.

    The stored name differs because the Claude app imports every SKILL.md in the repo's skills as a real skill.
    """
    shutil.copytree(FIXTURE_SOURCE, target)
    for file in list(target.rglob("SKILL.fixture.md")):
        file.rename(file.with_name("SKILL.md"))
    return target


# Kept for the whole run and removed when Python exits.
FIXTURE_TEMP = tempfile.TemporaryDirectory()
FIXTURE = build_fixture(Path(FIXTURE_TEMP.name) / "library")


class FixtureLibraryTests(unittest.TestCase):
    def test_fixture_matches_expected_findings(self):
        self.assertEqual(check_skill.check_library(FIXTURE), EXPECTED)

    def test_one_skill_only(self):
        result = check_skill.check_library(FIXTURE, "good-skill")
        self.assertEqual((result["checked"], result["errors"]), (1, 0))


def run_main(*args: str) -> int:
    """Run main() without printing its output into the test log."""
    with contextlib.redirect_stdout(io.StringIO()), contextlib.redirect_stderr(io.StringIO()):
        return check_skill.main(list(args))


class ExitCodeTests(unittest.TestCase):
    def test_errors_exit_1(self):
        self.assertEqual(run_main("--path", str(FIXTURE), "--json"), 1)

    def test_clean_exit_0(self):
        self.assertEqual(run_main("--path", str(FIXTURE), "--skill", "good-skill"), 0)

    def test_missing_folder_exit_2(self):
        with tempfile.TemporaryDirectory() as empty:
            self.assertEqual(run_main("--path", empty), 2)

    def test_unknown_skill_exit_2(self):
        self.assertEqual(run_main("--path", str(FIXTURE), "--skill", "nope"), 2)


class RealDataTests(unittest.TestCase):
    def test_flags_real_looking_ssn_without_repeating_it(self):
        with tempfile.TemporaryDirectory() as temp:
            library = Path(temp) / "library"
            shutil.copytree(FIXTURE, library)
            # Built at run time so no real-looking value is ever stored in the repo.
            value = "-".join(["123", "45", "6789"])
            (library / "skills" / "good-skill" / "data.csv").write_text(f"id\n{value}\n000-12-3456\n", encoding="utf-8")

            findings = check_skill.check_library(library, "good-skill")["findings"]

        real = [f for f in findings if f["check"] == "real-data"]
        self.assertEqual(len(real), 1, "only the non-000 value is flagged")
        self.assertIn("data.csv line 2", real[0]["message"])
        self.assertNotIn(value, json.dumps(findings))


class DescriptionYamlTests(unittest.TestCase):
    def test_flags_text_that_breaks_the_header(self):
        for description in ("Does X: then Y.", "Does X #1.", "Ends with a colon:", "[Does] X.", "`Does` X."):
            with self.subTest(description=description):
                checks = [f["check"] for f in check_skill.check_description("sample", description)]
                self.assertEqual(checks, ["description-yaml"])

    def test_allows_harmless_colons_and_hashes(self):
        for description in ("Does X at 10:30.", "Writes C# code."):
            with self.subTest(description=description):
                self.assertEqual(check_skill.check_description("sample", description), [])


class NestedSkillTests(unittest.TestCase):
    def test_flags_a_skill_file_below_the_top_level(self):
        with tempfile.TemporaryDirectory() as temp:
            library = Path(temp) / "library"
            shutil.copytree(FIXTURE, library)
            nested = library / "skills" / "good-skill" / "samples" / "extra"
            nested.mkdir(parents=True)
            (nested / "SKILL.md").write_text("Sample.", encoding="utf-8")

            findings = check_skill.check_library(library, "good-skill")["findings"]

        self.assertEqual([f["check"] for f in findings], ["nested-skill"])
        self.assertIn("samples/extra/SKILL.md", findings[0]["message"])


class LibraryTests(unittest.TestCase):
    def test_skills_library_has_no_errors(self):
        result = check_skill.check_library(REPO_ROOT)
        self.assertEqual(result["errors"], 0, check_skill.format_text(result))


def find_powershell() -> str | None:
    """Prefer Windows PowerShell 5.1 (the target), else PowerShell 7."""
    return shutil.which("powershell") or shutil.which("pwsh")


@unittest.skipUnless(find_powershell(), "PowerShell is not installed")
class ParityTests(unittest.TestCase):
    def test_powershell_and_python_give_the_same_json(self):
        for path in (FIXTURE, REPO_ROOT):
            with self.subTest(path=path.name):
                script = str(SCRIPTS_DIR / "Test-Skill.ps1")
                completed = subprocess.run(
                    [find_powershell(), "-NoProfile", "-File", script, "-Path", str(path), "-AsJson"],
                    capture_output=True, text=True, encoding="utf-8", check=False,
                )
                self.assertEqual(json.loads(completed.stdout), check_skill.check_library(path))
                expected_code = 1 if path == FIXTURE else 0
                self.assertEqual(completed.returncode, expected_code, completed.stderr)


if __name__ == "__main__":
    unittest.main()
