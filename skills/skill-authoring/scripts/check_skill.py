"""Check SkillsAndMore skill folders against the skill-authoring rules.

Python twin of Test-Skill.ps1: same checks, same output fields, same exit codes.
Read-only: it never changes a file.

Usage:
    python check_skill.py --path <repo root> [--skill <name>] [--json]

Exit codes: 0 = no errors (warnings allowed), 1 = errors found, 2 = the script could not run.
Requires Python 3.12, standard library only.
"""

from __future__ import annotations

import argparse
import json
import logging
import re
import sys
from pathlib import Path

# Limits come from skills/skill-authoring/SKILL.md step 4.
NAME_PATTERN = re.compile(r"^[a-z0-9]+(-[a-z0-9]+)*$")
NAME_MAX_CHARS = 64  # Agent Skills standard limit.
DESCRIPTION_MAX_CHARS = 400  # SkillsAndMore rule; the standard allows 1024.
# Unquoted YAML breaks or gets cut short on these. Some tools forgive it; strict ones don't.
YAML_SAFE_START = re.compile(r"^[A-Za-z0-9]")
YAML_BREAKING = re.compile(r":(\s|$)|\s#")
BODY_TARGET_WORDS = 400
BODY_MAX_WORDS = 600
# A real-looking SSN. Fake ones start with 000 (see phi-safety), so they are skipped.
SSN_PATTERN = re.compile(r"\b(?!000)\d{3}-\d{2}-\d{4}\b")
SCANNED_SUFFIXES = {".md", ".ps1", ".psm1", ".psd1", ".py", ".template", ".csv", ".txt"}
NOT_MENTIONED_FILES = {"SKILL.md", "tests.md"}
# A file whose first lines carry this note is for people, so SKILL.md needn't point to it.
PEOPLE_ONLY_NOTE = "for people, not the model"
PEOPLE_ONLY_LINES = 5
MAX_TEXT_LINES = 50  # Keep text output short; it is often read by an LLM.

log = logging.getLogger("check_skill")


def new_finding(skill: str, check: str, level: str, message: str) -> dict:
    """Return one finding with the same fields as the PowerShell version."""
    return {"skill": skill, "check": check, "level": level, "message": message}


def read_frontmatter(text: str) -> tuple[dict, str] | None:
    """Split SKILL.md into its frontmatter fields and body. Return None if there is no frontmatter."""
    lines = text.splitlines()
    if not lines or lines[0].strip() != "---":
        return None
    for end in range(1, len(lines)):
        if lines[end].strip() == "---":
            fields = {}
            for line in lines[1:end]:
                match = re.match(r"^([A-Za-z0-9_-]+):\s*(.*)$", line)
                if match:
                    fields[match.group(1)] = match.group(2).strip()
            return fields, "\n".join(lines[end + 1:])
    return None


def is_people_only(file: Path) -> bool:
    """True when the file's first lines say it is for people, not the model."""
    head = file.read_text(encoding="utf-8-sig", errors="replace").splitlines()[:PEOPLE_ONLY_LINES]
    return any(PEOPLE_ONLY_NOTE in line.lower() for line in head)


def check_name(skill: str, name: str) -> list[dict]:
    """Check the frontmatter name is present, well formed and the same as the folder name."""
    if not name:
        return [new_finding(skill, "name", "error", "Frontmatter has no name.")]

    if not NAME_PATTERN.match(name) or len(name) > NAME_MAX_CHARS:
        message = f"Name '{name}' must be lowercase letters, numbers and hyphens, up to {NAME_MAX_CHARS} characters."
        return [new_finding(skill, "name", "error", message)]

    if name != skill:
        message = f"Name '{name}' does not match folder '{skill}'. Tools skip the skill silently."
        return [new_finding(skill, "name-matches-folder", "error", message)]
    return []


def check_description(skill: str, description: str) -> list[dict]:
    """Check the frontmatter description is present, within the limit and safe as unquoted YAML."""
    if not description:
        return [new_finding(skill, "description", "error", "Frontmatter has no description.")]

    findings = []
    if len(description) > DESCRIPTION_MAX_CHARS:
        message = f"Description is {len(description)} characters; the limit is {DESCRIPTION_MAX_CHARS}."
        findings.append(new_finding(skill, "description", "error", message))
    if not YAML_SAFE_START.match(description) or YAML_BREAKING.search(description):
        message = "Description must start with a letter or number and have no colon or # beside a space."
        findings.append(new_finding(skill, "description-yaml", "error", message))
    return findings


def check_word_budget(skill: str, body: str) -> list[dict]:
    """Check the body against the word target (warning) and the cap (error)."""
    words = len(body.split())
    if words > BODY_MAX_WORDS:
        return [new_finding(skill, "word-budget", "error", f"Body is {words} words; the cap is {BODY_MAX_WORDS}.")]
    if words > BODY_TARGET_WORDS:
        message = f"Body is {words} words; the target is {BODY_TARGET_WORDS}."
        return [new_finding(skill, "word-budget", "warning", message)]
    return []


def check_tests_file(folder: Path) -> list[dict]:
    """Check the skill has a tests.md."""
    if (folder / "tests.md").is_file():
        return []
    return [new_finding(folder.name, "tests-file", "error", "tests.md is missing.")]


def check_listed(skill: str, index_text: str, readme_text: str) -> list[dict]:
    """Check the skill has a line in skill-index and in the README."""
    findings = []
    if skill != "skill-index" and f"`{skill}`" not in index_text:
        findings.append(new_finding(skill, "index-line", "error", "No line for this skill in skill-index."))
    if f"skills/{skill}/" not in readme_text:
        findings.append(new_finding(skill, "readme-line", "error", "No line for this skill in the README."))
    return findings


def check_extra_files_mentioned(folder: Path, skill_text: str) -> list[dict]:
    """Check SKILL.md mentions every other file the model may need to read."""
    extra_files = [file for file in folder.iterdir() if file.is_file() and file.name not in NOT_MENTIONED_FILES]

    findings = []
    for file in sorted(extra_files, key=lambda file: file.name):
        if file.name in skill_text or is_people_only(file):
            continue
        message = f"{file.name} is not mentioned in SKILL.md, so the model won't know when to read it."
        findings.append(new_finding(folder.name, "file-mentioned", "warning", message))
    return findings


def check_nested_skills(folder: Path) -> list[dict]:
    """Check no SKILL.md sits deeper in the folder: the Claude app imports each one as a real skill."""
    nested_paths = [file.relative_to(folder).as_posix() for file in folder.rglob("SKILL.md") if file.parent != folder]
    return [
        new_finding(folder.name, "nested-skill", "error", f"{path} would be imported as a skill. Rename it.")
        for path in sorted(nested_paths)
    ]


def check_real_data(folder: Path) -> list[dict]:
    """Look for real-looking SSNs in every text file, including subfolders."""
    scanned_files = [file for file in folder.rglob("*") if file.is_file() and file.suffix in SCANNED_SUFFIXES]

    findings = []
    for file in sorted(scanned_files, key=lambda file: file.relative_to(folder).as_posix()):
        relative_path = file.relative_to(folder).as_posix()
        lines = file.read_text(encoding="utf-8-sig", errors="replace").splitlines()
        for line_number, line in enumerate(lines, start=1):
            if SSN_PATTERN.search(line):
                # The value is never repeated (phi-safety): only where it is.
                message = f"Possible real SSN in {relative_path} line {line_number}."
                findings.append(new_finding(folder.name, "real-data", "error", message))
    return findings


def check_skill(folder: Path, index_text: str, readme_text: str) -> list[dict]:
    """Run every check on one skill folder and return its findings."""
    skill = folder.name
    skill_file = folder / "SKILL.md"
    if not skill_file.is_file():
        return [new_finding(skill, "skill-file", "error", "SKILL.md is missing.")]

    skill_text = skill_file.read_text(encoding="utf-8-sig")
    parsed = read_frontmatter(skill_text)
    if parsed is None:
        return [new_finding(skill, "frontmatter", "error", "SKILL.md has no frontmatter between --- lines.")]
    fields, body = parsed

    # The PowerShell version runs the checks in the same order, so both list findings alike.
    return [
        *check_name(skill, fields.get("name", "")),
        *check_description(skill, fields.get("description", "")),
        *check_word_budget(skill, body),
        *check_tests_file(folder),
        *check_listed(skill, index_text, readme_text),
        *check_extra_files_mentioned(folder, skill_text),
        *check_nested_skills(folder),
        *check_real_data(folder),
    ]


def check_library(root: Path, only_skill: str | None = None) -> dict:
    """Check every skill under root/skills, or one named skill, and return the summary."""
    skills_dir = root / "skills"
    if not skills_dir.is_dir():
        raise FileNotFoundError(f"No skills folder under {root}. Pass the repo root with --path.")
    index_file = skills_dir / "skill-index" / "SKILL.md"
    index_text = index_file.read_text(encoding="utf-8-sig") if index_file.is_file() else ""
    readme_file = root / "README.md"
    readme_text = readme_file.read_text(encoding="utf-8-sig") if readme_file.is_file() else ""

    folders = sorted((p for p in skills_dir.iterdir() if p.is_dir()), key=lambda p: p.name)
    if only_skill:
        folders = [p for p in folders if p.name == only_skill]
        if not folders:
            raise FileNotFoundError(f"No skill folder named '{only_skill}' under {skills_dir}.")

    findings = []
    for folder in folders:
        findings.extend(check_skill(folder, index_text, readme_text))
    return {
        "checked": len(folders),
        "errors": sum(1 for f in findings if f["level"] == "error"),
        "warnings": sum(1 for f in findings if f["level"] == "warning"),
        "findings": findings,
    }


def format_text(result: dict) -> str:
    """Summary first, then up to MAX_TEXT_LINES findings."""
    lines = [f"Checked {result['checked']} skills: {result['errors']} errors, {result['warnings']} warnings."]
    for finding in result["findings"][:MAX_TEXT_LINES]:
        columns = f"{finding['level'].upper():<8} {finding['skill']:<24} {finding['check']:<20}"
        lines.append(f"{columns} {finding['message']}")
    hidden = len(result["findings"]) - MAX_TEXT_LINES
    if hidden > 0:
        lines.append(f"... {hidden} more. Use --json to see all.")
    return "\n".join(lines)


def main(argv: list[str] | None = None) -> int:
    """Parse arguments, run the checks, print the result and return the exit code."""
    parser = argparse.ArgumentParser(description="Check SkillsAndMore skills against the skill-authoring rules.")
    parser.add_argument("--path", default=".", help="Repo root that holds the skills folder. Default: current folder.")
    parser.add_argument("--skill", help="Check only this skill folder.")
    parser.add_argument("--json", action="store_true", help="Print the full result as JSON.")
    args = parser.parse_args(argv)
    logging.basicConfig(level=logging.WARNING, format="%(levelname)s: %(message)s", stream=sys.stderr)

    try:
        result = check_library(Path(args.path), args.skill)
    except (OSError, UnicodeDecodeError) as error:
        log.error("%s", error)
        return 2

    text = json.dumps(result, indent=2) if args.json else format_text(result)
    sys.stdout.write(text + "\n")
    return 1 if result["errors"] else 0


if __name__ == "__main__":
    sys.exit(main())
