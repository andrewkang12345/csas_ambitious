"""Repository-relative path defaults for CSAS scripts.

Set CSAS_ROOT to run scripts against a different checkout/copy. Set
CSAS_DATA_DIR when the 2026 CSVs live outside the repository.
"""

from __future__ import annotations

import os
from pathlib import Path


PROJECT_ROOT = Path(os.environ.get("CSAS_ROOT", Path(__file__).resolve().parent)).resolve()
DATA_DIR = Path(os.environ.get("CSAS_DATA_DIR", PROJECT_ROOT / "2026")).resolve()
HOLDOUTS_DIR = Path(os.environ.get("CSAS_HOLDOUTS_DIR", PROJECT_ROOT / "holdouts")).resolve()
ARTIFACT_DIR = Path(os.environ.get("CSAS_ARTIFACT_DIR", PROJECT_ROOT / "artifacts")).resolve()

STONES_CSV = DATA_DIR / "Stones.csv"
ENDS_CSV = DATA_DIR / "Ends.csv"
COMPETITORS_CSV = DATA_DIR / "Competitors.csv"
TEAMS_CSV = DATA_DIR / "Teams.csv"
