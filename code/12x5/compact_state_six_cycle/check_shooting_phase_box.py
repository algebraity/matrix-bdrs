#!/usr/bin/env python3
"""Exact positive phase separation on the entire 24-variable shooting cube."""
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
OUT = ROOT / "results/12x5/compact_state_six_cycle"


def main():
    started = datetime.now(timezone.utc).isoformat()
    path = OUT / "shooting_packet.json"
    raw = path.read_bytes()
    data = json.loads(raw)
    phases = [list(map(Q, row)) for row in data["phase_centers"]]
    radius = Q(data["normalized_shooting_radius"])
    assert data["period"] == 6 and data["unknowns"] == 24
    assert len(phases) == 6 and 0 < radius < 1
    assert all(len(row) == 5 and min(row) > 0 and row[-1] == 1 for row in phases)
    boxes = [[[value * (1 - radius), value * (1 + radius)] for value in row[:-1]]
             + [[Q(1), Q(1)]] for row in phases]
    gaps = []
    for t in range(6):
        for s in range(t):
            lo, hi = boxes[t][0][0] - boxes[s][0][1], boxes[t][0][1] - boxes[s][0][0]
            assert lo > 0 or hi < 0
            gaps.append({"phases": [t, s], "coordinate": 0,
                         "difference_interval": [str(lo), str(hi)]})
    assert len(gaps) == 15
    result = {
        "status": "PASS", "started_utc": started,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "shooting_packet_sha256": hashlib.sha256(raw).hexdigest(),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "shape": [12, 5], "period": 6, "unknowns": 24,
        "positive_phases_on_entire_cube": True,
        "normalized_anchor": 4, "phase_pairs_separated": 15,
        "all_phase_pairs_separated_by_coordinate_zero": True,
        "witnesses": gaps, "arithmetic": "Exact Fraction endpoints",
        "scope": "All shooting-cube phase profiles are positive and projectively distinct; no shooting root existence or old-root identity is claimed",
    }
    (OUT / "AGENT2_SHOOTING_PHASE_CHECK.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({k: result[k] for k in ("status", "started_utc", "stopped_utc",
          "shooting_packet_sha256", "checker_sha256", "phase_pairs_separated")}))


if __name__ == "__main__":
    main()
