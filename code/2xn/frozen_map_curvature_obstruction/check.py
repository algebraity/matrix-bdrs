#!/usr/bin/env python3
"""Exact rational jets for a frozen two-row current-state map."""
from datetime import datetime, timezone
from fractions import Fraction as Q
from math import comb, factorial
import json
from pathlib import Path
import platform

path = Path(__file__).resolve().parents[3] / "results/2xn/frozen_map_curvature_obstruction/certificate.json"
data = json.loads(path.read_text())
x0, y = Q(data["current"]), Q(data["previous"])
n, d = data["numerator_ascending"], data["denominator_ascending"]

# Reconstruct the entire numerator and denominator polynomials from the
# actual two-column moments, not merely their value at the test point.
assert data["kernel"][1] == [1, 1] and Q(data["rho"]) == 1
ratios = [Q(v) for v in data["kernel"][0]]
c = [Q(v) for v in data["probability_marginals"]]
weights = [cj*(1+kj*y) for cj, kj in zip(c, ratios)]
actual_n = [sum((weights[i]*comb(2, power)*ratios[1-i]**power for i in range(2)), Q(0)) for power in range(3)]
actual_d = [sum((weights[i]*ratios[i]*comb(2, power)*ratios[1-i]**power for i in range(2)), Q(0)) for power in range(3)]
factor = actual_n[0]/n[0]
assert factor > 0
assert actual_n == [factor*v for v in n]
assert actual_d == [factor*v for v in d]

def jet(poly):
    return [sum((Q(a)*comb(i, j)*x0**(i-j) for i, a in enumerate(poly) if i >= j), Q(0)) for j in range(4)]

nj, dj = jet(n), jet(d)
f = [Q(0)] * 4
for order in range(4):
    f[order] = (nj[order]-sum((dj[j]*f[order-j] for j in range(1, order+1)), Q(0))) / dj[0]
derivatives = [factorial(j)*f[j] for j in range(4)]
schwarzian = derivatives[3]/derivatives[1] - Q(3, 2)*(derivatives[2]/derivatives[1])**2
assert derivatives[0] == Q(data["value"])
assert derivatives[1] == Q(data["first_derivative"]) > 0
assert derivatives[2] == Q(data["second_derivative"]) > 0
assert schwarzian == Q(data["schwarzian"]) < 0

# Reconstruct the actual positive row-response value independently.
num = sum((w/(1+k*x0)**2 for w, k in zip(weights, ratios)), Q(0))
den = sum((w*k/(1+k*x0)**2 for w, k in zip(weights, ratios)), Q(0))
assert num/den == derivatives[0]
assert Q(1, 16) < x0 < 1 and Q(1, 16) < y < 1
print(json.dumps({
    "status": "PASS",
    "utc": datetime.now(timezone.utc).isoformat(),
    "python": platform.python_version(),
    "arithmetic": "fractions.Fraction rational Taylor jets",
    "value": str(derivatives[0]),
    "first_derivative": str(derivatives[1]),
    "second_derivative": str(derivatives[2]),
    "schwarzian": str(schwarzian),
    "scope": data["scope"],
}, sort_keys=True))
