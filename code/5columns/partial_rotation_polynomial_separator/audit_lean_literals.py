#!/usr/bin/env python3
"""Independently match all first-profile Lean polynomial literals to raw expansion.

This reads the complete Lean literal expressions, then reconstructs the
polynomial by625 denominator-column choices. It imports no generator.
Compiler/kernel verification of the semantic theorem is a separate check.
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
import re

ROOT = Path(__file__).resolve().parents[3]
SOURCE = ROOT / "lean/5columns/partial_rotation_polynomial_separator"
DEST = ROOT / "results/5columns/partial_rotation_polynomial_separator"


def utc():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def vector(source, name):
    expression = re.search(r"def " + name + r" : C → ℝ := !\[([^\]]+)\]", source).group(1)
    return [Q(value.strip().strip("()")) for value in expression.split(",")]


def polynomial(source, kind, degree):
    body = re.search(r"theorem polynomial_" + kind + r"_identity.*? =\n(.*?) := by", source, re.S).group(1)
    result = {}
    for term in body.split(" +\n"):
        match = re.fullmatch(r"\s*([0-9]+)((?:\*\(s [0-4]\)\^[0-9]+)+)\s*", term)
        assert match, term
        power = [0] * 5
        for variable, exponent in re.findall(r"\*\(s ([0-4])\)\^([0-9]+)", match.group(2)):
            assert power[int(variable)] == 0
            power[int(variable)] = int(exponent)
        assert sum(power) == degree and tuple(power) not in result
        result[tuple(power)] = int(match.group(1))
    return result


def expand(y, Z, multiplier):
    poly = defaultdict(int)
    for cols in product(range(5), repeat=4):
        power, factor = [0] * 5, 1
        for row, col in enumerate(cols):
            power[(col - row) % 4 if col < 4 else 4] += 1
            factor *= Z[col]
        poly[tuple(power)] += factor * sum(y[col] for col in cols)
    for _ in range(multiplier):
        next_poly = defaultdict(int)
        for power, value in poly.items():
            for j in range(5):
                new_power = list(power)
                new_power[j] += 1
                next_poly[tuple(new_power)] += value
        poly = next_poly
    return dict(poly)


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--out", type=Path)
    args = ap.parse_args()
    started = utc()
    basic = (SOURCE / "PartialRotation5.lean").read_text()
    q, c, z, Z = (vector(basic, name) for name in ("q", "c", "z", "Z"))
    assert q == [16384, 8192, 1, 1024, 1] and c == [Q(1, 6)] * 4 + [Q(1, 3)]
    assert z == [q[(j + 1) % 4] ** 2 / q[(j + 2) % 4] for j in range(4)] + [Q(1)]
    assert Z == [1024 * value for value in z] and all(value.denominator == 1 for value in Z)
    Z = list(map(int, Z))
    alpha = sum(a * b / d for a, b, d in zip(c, z, q))
    assert alpha == Q(re.search(r"def alpha : ℝ := ([0-9]+/[0-9]+)", basic).group(1))
    p = [a * b / (alpha * d) for a, b, d in zip(c, z, q)]
    match = re.search(r"def p : C → ℝ := fun j => \(!\[([^\]]+)\] j : ℝ\)/([0-9]+)", basic)
    assert p == [Q(value) / int(match.group(2)) for value in match.group(1).split(",")]
    checks = []
    paths = [SOURCE / "PartialRotation5.lean"]
    for kind, cap, multiplier, packet_file, count in (
            ("weak", "Weak", 1, "witness.json", 120),
            ("strict", "Strict", 2, "strict_witness.json", 210)):
        source_path = SOURCE / (cap + "Polynomial5.lean")
        source = source_path.read_text()
        packet_path = DEST / packet_file
        packet = json.loads(packet_path.read_text())
        y = vector(source, "y" + cap)
        assert y == list(map(Q, packet["integer_separator"]))
        y = list(map(int, y))
        full = expand(y, Z, multiplier)
        parsed = polynomial(source, kind, 4 + multiplier)
        nonzero = {power: value for power, value in full.items() if value}
        assert parsed == nonzero and len(parsed) == count
        assert min(parsed.values()) > 0 and min(full.values()) >= 0
        target = sum(a * b for a, b in zip(y, p))
        assert target == Q(packet["target_dot"])
        assert (target == 0) if kind == "weak" else (target < 0)
        checks.append({"kind": kind, "positive_terms": count, "zero_terms": len(full) - count,
                       "target_dot": str(target), "source_sha256": sha(source_path),
                       "packet_sha256": sha(packet_path)})
        paths.extend((source_path, packet_path))
    result = {
        "status": "PASS", "started_utc": started, "stopped_utc": utc(),
        "columns": 5, "period": 4, "solver": "none; exact raw625-term expansion and literal parsing",
        "solver_variables": 0, "solver_assertions": 0, "arithmetic": "unbounded integer/Fraction",
        "python": platform.python_version(), "interval_precision": "not used",
        "polynomial_checks": checks, "checked_positive_Lean_literal_terms": 330,
        "sha256": {str(path.relative_to(ROOT)): sha(path) for path in paths},
        "auditor_sha256": sha(Path(__file__)),
        "scope": "Literal finite arithmetic PASS; full semantic Lean chain/rebuild separately audited",
    }
    if args.out:
        args.out.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result), flush=True)


if __name__ == "__main__":
    main()
