#!/usr/bin/env python3
"""An exact full-period image from short row orbits; not a cycle."""
from datetime import datetime, timezone
from fractions import Fraction as Q
import json
import platform

seeds = [[1, 2], [1, 2, 4]]
rows = [[Q(seed[(j-i) % len(seed)]) for j in range(6)]
        for seed in seeds for i in range(len(seed))]
z = list(map(Q, [1, 2, 4, 8, 16, 32]))
r = [Q(1, 5)] * 5
c = [Q(1, 6)] * 6
assert all(value > 0 for row in rows for value in row)
for row in rows:
    assert row[1:]+row[:1] in rows
    assert any(all(row[j] == row[(j+d) % 6] for j in range(6)) for d in [1, 2, 3])
den = [sum(kj*zj for kj, zj in zip(row, z)) for row in rows]
gradient = [sum((r[i]*row[j]/den[i] for i, row in enumerate(rows)), Q(0)) for j in range(6)]
output = [cj/dj for cj, dj in zip(c, gradient)]
assert gradient == list(map(Q, ["163/9450", "307/18900", "74/4725", "317/18900", "79/4725", "41/2700"]))
assert output == list(map(Q, ["1575/163", "3150/307", "1575/148", "3150/317", "1575/158", "450/41"]))
assert sum(zj*dj for zj, dj in zip(z, gradient)) == 1
assert all(any(output[j] != output[(j+d) % 6] for j in range(6)) for d in [1, 2, 3])
print(json.dumps({
    "status": "PASS",
    "utc": datetime.now(timezone.utc).isoformat(),
    "python": platform.python_version(),
    "shape": [5, 6],
    "row_orbit_lengths": [2, 3],
    "output_spatial_period": 6,
    "arithmetic": "unbounded fractions.Fraction",
    "scope": "Single Sinkhorn image only; no BDRS cycle or failure is asserted.",
}, sort_keys=True))
