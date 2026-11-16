#!/usr/bin/env python3
"""Exact denominator accounting for uniform duplication of frozen witnesses."""
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from math import lcm
from pathlib import Path
import platform

root = Path(__file__).resolve().parents[3]
records = []
for name, digits in [("rotating_six_cycle", 264), ("reduced_crossratio_six_cycle", 251)]:
    path = root / "results/24x6" / name / "witness.json"
    raw = path.read_bytes()
    data = json.loads(raw)
    masses = list(map(Q, data["r"]))
    assert len(masses) == 24 and all(v > 0 for v in masses) and sum(masses) == 1
    denominator = lcm(*(v.denominator for v in masses))
    assert len(str(denominator)) == digits
    counts = [denominator*v for v in masses]
    assert all(v.denominator == 1 and v > 0 for v in counts)
    assert sum(counts) == denominator
    requested = {str(m): all((m*v).denominator == 1 for v in masses) for m in [24, 30, 42, 44, 48]}
    assert not any(requested.values())
    records.append({
        "witness": str(path.relative_to(root)),
        "sha256": hashlib.sha256(raw).hexdigest(),
        "uniform_duplication_denominator_digits": digits,
        "small_requested_sizes_compatible": requested,
    })
print(json.dumps({
    "status": "PASS",
    "utc": datetime.now(timezone.utc).isoformat(),
    "python": platform.python_version(),
    "arithmetic": "unbounded integers and fractions.Fraction",
    "records": records,
    "scope": "Exact class-mass-preserving duplication only; no exclusion of other uniform-row instances.",
}, sort_keys=True))
