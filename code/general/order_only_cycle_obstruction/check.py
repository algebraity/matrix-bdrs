#!/usr/bin/env python3
"""Exact finite data for an abstract scalar order-only seven-cycle."""
from datetime import datetime, timezone
from fractions import Fraction as Q
import json
from pathlib import Path
import platform

path = Path(__file__).resolve().parents[3] / "results/general/order_only_cycle_obstruction/certificate.json"
data = json.loads(path.read_text())
beta = Q(data["beta"])
states = list(map(Q, data["temporal_log_states"]))
values = [Q(v, 100) for v in data["g_temporal_numerators_over_100"]]
assert len(states) == len(set(states)) == 7
for k, (t, value) in enumerate(zip(states, values)):
    assert value + beta*(t-states[k-1]) == states[(k+1) % 7]
    assert -100 <= states[(k+1) % 7] <= 100
knots = sorted(list(zip(states, values)) + [(Q(x), Q(y)) for x, y in data["additional_knots"]])
slopes = [(y1-y0)/(x1-x0) for (x0, y0), (x1, y1) in zip(knots, knots[1:])]
assert slopes == list(map(Q, data["sorted_slopes"]))
assert all(0 < slope < 1 for slope in slopes)
assert 0 < Q(data["exterior_slope"]) < 1
assert dict(knots)[Q(-1)] == -beta and dict(knots)[Q(1)] == beta
assert 0 < beta < 1
# Near the origin the trace/determinant are 2*beta and beta.
assert (2*beta)**2 - 4*beta < 0
# Every differentiable unsaturated branch satisfies the strict Schur inequalities.
for slope in slopes + [Q(data["exterior_slope"])]:
    assert 1 - slope > 0
    assert 1 + slope + 2*beta > 0
print(json.dumps({
    "status": "PASS",
    "utc": datetime.now(timezone.utc).isoformat(),
    "python": platform.python_version(),
    "period": 7,
    "arithmetic": "unbounded integers and fractions.Fraction",
    "sorted_slopes": list(map(str, slopes)),
    "scope": data["scope"],
}, sort_keys=True))
