#!/usr/bin/env python3
"""Exact rational interval box for the strict partial-rotation separator.

Vary four direction coordinates relatively and the common moving-column
mass a near1/6; the fixed direction is1 and its mass is1-4a. Propagate
intervals through all625 quartic terms and210 sextic coefficients.
Failure at a coarser box is only an inconclusive interval bound.
"""
import argparse
from collections import defaultdict
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
from itertools import product
import json
from pathlib import Path
import platform

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT/"results/5columns/partial_rotation_polynomial_separator"
STRICT_SHA = "ab24927d3efc4cc33065b02035e5cc231c9dfba4fefe1d85b4d317ce79bd3a98"


def utc():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


class Interval:
    def __init__(self, lo=0, hi=None):
        self.lo = Q(lo)
        self.hi = Q(lo if hi is None else hi)
        assert self.lo <= self.hi

    def __add__(self, other):
        other = other if isinstance(other, Interval) else Interval(other)
        return Interval(self.lo+other.lo, self.hi+other.hi)

    __radd__ = __add__

    def __mul__(self, other):
        other = other if isinstance(other, Interval) else Interval(other)
        values = [a*b for a in (self.lo, self.hi) for b in (other.lo, other.hi)]
        return Interval(min(values), max(values))

    __rmul__ = __mul__

    def __truediv__(self, other):
        other = other if isinstance(other, Interval) else Interval(other)
        assert other.lo > 0
        return self*Interval(1/other.hi, 1/other.lo)

    def encode(self):
        return [str(self.lo), str(self.hi)]


def elevate(polynomial):
    result = defaultdict(Interval)
    for monomial, value in polynomial.items():
        for j in range(5):
            power = list(monomial)
            power[j] += 1
            key = tuple(power)
            result[key] = result[key]+value
    return result


def bounds(data, delta):
    centers = [Q(2)**e for e in data["q_exponents"]]
    q = [Interval(v*(1-delta), v*(1+delta)) for v in centers[:4]]+[Interval(1)]
    a = Interval(Q(1, 6)*(1-delta), Q(1, 6)*(1+delta))
    c = [a]*4+[Interval(1-4*a.hi, 1-4*a.lo)]
    assert min(v.lo for v in q+c)>0
    z = [q[(j+1)%4]*q[(j+1)%4]/q[(j+2)%4] for j in range(4)]+[Interval(1)]
    y = list(map(int, data["integer_separator"]))
    target_numerator = sum((y[j]*c[j]*z[j]/q[j] for j in range(5)), Interval())
    alpha = sum((c[j]*z[j]/q[j] for j in range(5)), Interval())
    assert alpha.lo > 0
    iz = [1024*v for v in z]
    base = defaultdict(Interval)
    for columns in product(range(5), repeat=4):
        monomial = [0]*5
        value = Interval(1)
        for row, j in enumerate(columns):
            monomial[(j-row)%4 if j < 4 else 4] += 1
            value = value*iz[j]
        scalar = sum(y[j]*columns.count(j) for j in range(5))
        key = tuple(monomial)
        base[key] = base[key]+scalar*value
    assert len(base) == 70
    polynomial = elevate(elevate(base))
    assert len(polynomial) == 210
    if delta == 0:
        assert target_numerator.lo == target_numerator.hi
        assert target_numerator.lo/alpha.lo == Q(data["target_dot"])
        assert all(v.lo == v.hi and v.lo > 0 for v in polynomial.values())
        old_check = json.loads((DEST/"strict_exact_check.json").read_text())
        assert min(v.lo for v in polynomial.values()) == Q(old_check["minimum_integer_polynomial_coefficient"])
    passed = min(v.lo for v in polynomial.values()) > 0 and target_numerator.hi < 0
    return passed, q, c, polynomial, target_numerator


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    started = utc()
    raw = (DEST/"strict_witness.json").read_bytes()
    assert hashlib.sha256(raw).hexdigest() == STRICT_SHA
    data = json.loads(raw)
    assert data["q_exponents"] == [14, 13, 0, 10, 0]
    assert data["permutation"] == [3, 0, 1, 2, 4]
    assert bounds(data, Q(0))[0]
    path = DEST/"box_certificate.json"
    if path.exists() and not args.write:
        exponents = [json.loads(path.read_text())["relative_radius_exponent"]]
    else:
        exponents = range(2, 81)
    for k in exponents:
        delta = Q(1, 2**k)
        passed, q, c, polynomial, numerator = bounds(data, delta)
        if passed:
            break
    else:
        raise RuntimeError("No strict interval certificate found; no exclusion inferred")
    certificate = {
        "columns": 5, "period": 4, "permutation": data["permutation"],
        "center_q_exponents": data["q_exponents"],
        "relative_radius_exponent": k, "relative_halfwidth": str(delta),
        "q_intervals": [v.encode() for v in q],
        "column_marginal_intervals": [v.encode() for v in c],
        "column_marginal_constraint": "c0=c1=c2=c3=a; c4=1-4a",
        "strict_witness_sha256": STRICT_SHA,
        "target_numerator_interval": numerator.encode(),
        "all_degree6_coefficients_strictly_positive": True,
        "polynomial_coefficient_intervals": [
            {"monomial": list(m), "interval": v.encode()} for m, v in sorted(polynomial.items())],
        "scope": "All positive row seeds and row counts, restricted rotating q and invariant c box; no universal C4 or matrix convergence theorem",
    }
    if args.write:
        path.write_text(json.dumps(certificate, indent=2)+"\n")
    else:
        assert json.loads(path.read_text()) == certificate
    summary = {
        "started_utc": started, "stopped_utc": utc(), "columns": 5, "period": 4,
        "relative_halfwidth": str(delta), "relative_radius_exponent": k,
        "positive_degree6_coefficient_intervals": len(polynomial),
        "minimum_coefficient_lower_bound": str(min(v.lo for v in polynomial.values())),
        "target_numerator_upper_bound": str(numerator.hi),
        "solver": "none; exact interval arithmetic", "solver_variables": 0,
        "solver_assertions": 0, "arithmetic": "unbounded rational interval endpoints; no rounding",
        "python": platform.python_version(), "verification": "PASS; full semantic Lean pending",
        "strict_witness_sha256": STRICT_SHA,
        "certificate_sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
    }
    if args.write:
        (DEST/"box_exact_check.json").write_text(json.dumps(summary, indent=2)+"\n")
    print(json.dumps(summary), flush=True)


if __name__ == "__main__":
    main()
