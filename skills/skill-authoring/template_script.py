"""TEMPLATE for a script bundled with a skill. Replace the example (word counts) with the real job.

Follows the skill-script contract in scripts.md. Its twin is template-script.ps1:
same parameters, result fields and exit codes.
Exit codes: 0 = nothing flagged, 1 = something flagged, 2 = the script could not run.
Read-only. If the real job changes files, add a --write flag;
without it, only report what would change (python-standards).

Usage:
    python measure_text_file.py --path docs --max-words 600 --json

Requires Python 3.12, standard library only. List any approved extra library here if the job needs one.
"""

from __future__ import annotations

import argparse
import json
import logging
import sys
from pathlib import Path

DEFAULT_MAX_WORDS = 600  # Matches the skill word cap in skill-authoring.

log = logging.getLogger("measure_text_file")


def measure_text_files(path: Path, max_words: int = DEFAULT_MAX_WORDS) -> dict:
    """Count the words in each .md file in a folder and flag any over the limit."""
    if not path.is_dir():
        raise FileNotFoundError(f"Folder not found: {path}. Pass an existing folder with --path.")

    items = []
    for file in sorted((p for p in path.glob("*.md") if p.is_file()), key=lambda p: p.name):
        words = len(file.read_text(encoding="utf-8-sig").split())
        log.info("%s: %d words", file.name, words)
        items.append({"name": file.name, "words": words, "flagged": words > max_words})

    return {
        "checked": len(items),
        "flagged": sum(1 for item in items if item["flagged"]),
        "items": items,
    }


def main(argv: list[str] | None = None) -> int:
    """Parse arguments, run the job, print the result and return the exit code."""
    parser = argparse.ArgumentParser(description="Count words in .md files and flag any over the limit.")
    parser.add_argument("--path", required=True, help="Folder of .md files to measure.")
    parser.add_argument(
        "--max-words", type=int, default=DEFAULT_MAX_WORDS, help="Flag files with more words than this."
    )
    parser.add_argument("--json", action="store_true", help="Print the result as JSON.")
    parser.add_argument("--verbose", action="store_true", help="Log progress to stderr.")
    args = parser.parse_args(argv)
    logging.basicConfig(level=logging.INFO if args.verbose else logging.WARNING,
                        format="%(levelname)s: %(message)s", stream=sys.stderr)

    try:
        result = measure_text_files(Path(args.path), args.max_words)
    except (OSError, UnicodeDecodeError) as error:
        log.error("%s", error)
        return 2

    if args.json:
        sys.stdout.write(json.dumps(result, indent=2) + "\n")
    else:
        sys.stdout.write(f"Checked {result['checked']} files: {result['flagged']} over {args.max_words} words.\n")
        for item in result["items"]:
            sys.stdout.write(f"{'OVER' if item['flagged'] else 'ok':<5} {item['words']:>6}  {item['name']}\n")
    return 1 if result["flagged"] else 0


if __name__ == "__main__":
    sys.exit(main())
