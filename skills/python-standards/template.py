"""TEMPLATE for a Python data script. Replace the example (counts by a column) with the real job.

Follows python-standards: argparse and pathlib, logging, explicit column checks,
never writes over the input, and only writes when --write is given (dry run by default).
Exit codes (logging-standards rule 8): 0 = done, 1 = finished with problems, 2 = could not run.

Usage:
    python summarize_extract.py --input extract.csv --group-by status
    python summarize_extract.py --input extract.xlsx --group-by status --output summary.csv --write

Requires Python 3.12 and pandas (openpyxl for .xlsx).
"""

from __future__ import annotations

import argparse
import logging
import sys
from pathlib import Path

import pandas as pd

log = logging.getLogger("summarize_extract")

READERS = {".csv": pd.read_csv, ".xlsx": pd.read_excel}


def load_extract(path: Path, required: list[str]) -> pd.DataFrame:
    """Read a .csv or .xlsx file as text and check the required columns exist."""
    reader = READERS.get(path.suffix.lower())
    if reader is None:
        raise ValueError(f"Unsupported file type: {path.suffix}. Use .csv or .xlsx.")
    if not path.is_file():
        raise FileNotFoundError(f"Input not found: {path}")

    frame = reader(path, dtype=str)  # Text keeps leading zeros in IDs.
    missing = [column for column in required if column not in frame.columns]
    if missing:
        raise ValueError(f"Missing columns: {', '.join(missing)}")
    return frame


def summarize(frame: pd.DataFrame, group_by: str) -> pd.DataFrame:
    """Count rows per value of one column. Blank values are counted as '(blank)'."""
    values = frame[group_by].fillna("(blank)").str.strip().replace("", "(blank)")
    counts = values.value_counts().rename_axis(group_by).reset_index(name="count")
    return counts.sort_values([group_by]).reset_index(drop=True)


def main(argv: list[str] | None = None) -> int:
    """Parse arguments, run the job and return the exit code."""
    parser = argparse.ArgumentParser(description="Count rows in an extract by one column.")
    parser.add_argument("--input", required=True, type=Path, help="The .csv or .xlsx extract to read.")
    parser.add_argument("--group-by", required=True, help="Column to count by.")
    parser.add_argument("--output", type=Path, help="Where to save the summary as .csv.")
    parser.add_argument("--write", action="store_true", help="Save the output. Without it, only report.")
    parser.add_argument("--verbose", action="store_true", help="Log progress to stderr.")
    args = parser.parse_args(argv)
    logging.basicConfig(
        level=logging.INFO if args.verbose else logging.WARNING, format="%(levelname)s: %(message)s", stream=sys.stderr
    )

    try:
        frame = load_extract(args.input, [args.group_by])
        summary = summarize(frame, args.group_by)
        log.info("Read %d rows, %d groups", len(frame), len(summary))

        if args.output and args.output.resolve() == args.input.resolve():
            raise ValueError("Output would overwrite the input. Choose another --output.")
        if args.output and args.write:
            summary.to_csv(args.output, index=False)
            log.info("Saved %s", args.output)
        elif args.output:
            log.warning("Dry run: would save %d rows to %s. Add --write to save.", len(summary), args.output)
    except (OSError, ValueError) as error:
        log.error("%s", error)
        return 2

    sys.stdout.write(summary.to_string(index=False) + "\n")
    return 1 if "(blank)" in summary[args.group_by].values else 0


if __name__ == "__main__":
    sys.exit(main())
