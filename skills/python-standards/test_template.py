"""TEMPLATE pytest tests for template.py. Copy next to your script's tests/ folder and rename with it.

Run from this folder:  python -m pytest test_template.py
Fake data only, written to pytest's tmp_path.
"""

from __future__ import annotations

import sys
from pathlib import Path

import pandas as pd
import pytest

sys.path.insert(0, str(Path(__file__).resolve().parent))
import template  # noqa: E402


@pytest.fixture
def extract(tmp_path: Path) -> Path:
    """A fake extract with one blank status and an ID with leading zeros."""
    path = tmp_path / "extract.csv"
    pd.DataFrame(
        {
            "policy_id": ["POL-000001", "POL-000002", "POL-000003", "000004"],
            "status": ["Active", "Lapsed", "Active", ""],
        }
    ).to_csv(path, index=False)
    return path


class TestNormalInput:
    def test_counts_by_column(self, extract: Path) -> None:
        summary = template.summarize(template.load_extract(extract, ["status"]), "status")
        assert dict(zip(summary["status"], summary["count"], strict=True)) == {"(blank)": 1, "Active": 2, "Lapsed": 1}

    def test_keeps_leading_zeros(self, extract: Path) -> None:
        frame = template.load_extract(extract, ["policy_id"])
        assert "000004" in frame["policy_id"].values


class TestBadInput:
    def test_missing_column(self, extract: Path) -> None:
        with pytest.raises(ValueError, match="Missing columns: region"):
            template.load_extract(extract, ["region"])

    def test_unsupported_type(self, tmp_path: Path) -> None:
        with pytest.raises(ValueError, match="Unsupported"):
            template.load_extract(tmp_path / "data.json", ["status"])


class TestMain:
    def test_dry_run_writes_nothing(self, extract: Path, tmp_path: Path) -> None:
        output = tmp_path / "summary.csv"
        template.main(["--input", str(extract), "--group-by", "status", "--output", str(output)])
        assert not output.exists()

    def test_write_saves_output(self, extract: Path, tmp_path: Path) -> None:
        output = tmp_path / "summary.csv"
        template.main(["--input", str(extract), "--group-by", "status", "--output", str(output), "--write"])
        assert output.exists()

    def test_refuses_to_overwrite_input(self, extract: Path) -> None:
        code = template.main(["--input", str(extract), "--group-by", "status", "--output", str(extract), "--write"])
        assert code == 2

    def test_blank_values_exit_1(self, extract: Path) -> None:
        assert template.main(["--input", str(extract), "--group-by", "status"]) == 1

    def test_missing_file_exit_2(self, tmp_path: Path) -> None:
        assert template.main(["--input", str(tmp_path / "none.csv"), "--group-by", "status"]) == 2
