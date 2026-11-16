#!/usr/bin/env python3
"""Exact algebra/count/packet audit for cyclic central-coefficient reduction.

No external symbolic package, AM-GM theorem or search code is imported.
The complete universal inequality is the accompanying elementary proof.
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
DEST = ROOT / "results/5columns/cyclic_quartic_center_reduction"


def utc():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def add(*polys):
    out = defaultdict(int)
    for poly in polys:
        for m, c in poly.items():
            out[m] += c
    return {m: c for m, c in out.items() if c}


def scale(c, poly):
    return {m: c * v for m, v in poly.items() if c * v}


def mul(left, right):
    out = defaultdict(int)
    for a, c in left.items():
        for b, d in right.items():
            out[tuple(i + j for i, j in zip(a, b))] += c * d
    return {m: c for m, c in out.items() if c}


def power(poly, n):
    answer = {(0,) * len(next(iter(poly))): 1}
    for _ in range(n):
        answer = mul(answer, poly)
    return answer


def rotate(m, moving=4):
    return (m[moving - 1],) + m[:moving - 1] + m[moving:]


def orbit_counts(variables):
    unseen = {m for m in product(range(5), repeat=variables) if sum(m) == 4}
    total = len(unseen)
    orbits = []
    while unseen:
        m = min(unseen)
        orbit, current = set(), m
        for _ in range(4):
            orbit.add(current)
            current = rotate(current)
        assert current == m
        unseen -= orbit
        orbits.append((m, len(orbit)))
    return total, orbits


def elevate(poly):
    out = defaultdict(int)
    for m, value in poly.items():
        for j in range(5):
            n = list(m)
            n[j] += 1
            out[tuple(n)] += value
    return dict(out)


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--write", action="store_true")
    ap.add_argument("--with-profiles", action="store_true")
    args = ap.parse_args()
    started = utc()
    x = [{tuple(int(i == j) for i in range(4)): 1} for j in range(4)]
    u, v, Sx = add(x[0], x[2]), add(x[1], x[3]), add(*x)
    lhs = add(power(Sx, 4), scale(-256, mul(mul(x[0], x[1]), mul(x[2], x[3]))))
    rhs = add(
        mul(power(add(u, scale(-1, v)), 2), add(power(Sx, 2), scale(4, mul(u, v)))),
        scale(16, mul(power(v, 2), power(add(x[0], scale(-1, x[2])), 2))),
        scale(64, mul(mul(x[0], x[2]), power(add(x[1], scale(-1, x[3])), 2))))
    assert lhs == rhs
    pure_count, pure_orbits = orbit_counts(4)
    full_count, full_orbits = orbit_counts(5)
    assert pure_count == 35 and len(pure_orbits) == 10
    assert sorted(d for _, d in pure_orbits) == [1, 2] + [4] * 8
    assert full_count == 70 and len(full_orbits) == 20
    for m in product(range(5), repeat=4):
        if sum(m) != 4:
            continue
        exponents, current = [0] * 4, m
        for _ in range(4):
            exponents = [a + b for a, b in zip(exponents, current)]
            current = rotate(current)
        assert exponents == [4] * 4

    packets = []
    for filename, pin in (
        ("witness.json", "3daea3f845d7553ba490036675da484d2479b3561161d42d801f2e6699ce1b0c"),
        ("strict_witness.json", "ccd9994b75da714f4472ba7a0c7f97ca6ecf25c1de41d69bb9e6628f70e30fd6")):
        path = ROOT / "results/5columns/boundary_profile_13_12_0_9" / filename
        assert hashlib.sha256(path.read_bytes()).hexdigest() == pin
        data = json.loads(path.read_text())
        assert data["q_exponents"] == [13, 12, 0, 9, 0]
        assert data["multiplier_degree"] == 1
        y = list(map(int, data["integer_separator"]))
        q = [Q(2) ** e for e in data["q_exponents"]]
        z = [q[(j + 1) % 4] ** 2 / q[(j + 2) % 4] for j in range(4)] + [Q(1)]
        Z = [512 * value for value in z]
        assert all(value.denominator == 1 for value in Z)
        Z = list(map(int, Z))
        base = defaultdict(int)
        for cols in product(range(5), repeat=4):
            m, factor = [0] * 5, 1
            for row, col in enumerate(cols):
                m[(col - row) % 4 if col < 4 else 4] += 1
                factor *= Z[col]
            base[tuple(m)] += factor * sum(y[j] for j in cols)
        G = elevate(base)
        assert len(G) == 126 and all(G[rotate(m)] == value for m, value in G.items())
        central = (1, 1, 1, 1, 1)
        assert G[central] < 0 and min(v for m, v in G.items() if m != central) >= 0
        S, A = sum(z[:4]), sum(y[j] * z[j] for j in range(4))
        assert S > 0 and A > 0 and y[4] >= 0
        uniform = [sum(value for m, value in G.items() if m[4] == k) for k in range(6)]
        # Exact independent univariate expression4*512^4*(4+t)*(S+t)^3*(A+y4*t).
        polynomial = {(0,): 1}
        for constant, linear in ((4, 1), (S, 1), (S, 1), (S, 1), (A, y[4])):
            polynomial = mul(polynomial, {(0,): constant, (1,): linear})
        expected = [4 * 512 ** 4 * polynomial.get((k,), 0) for k in range(6)]
        assert uniform == expected and min(uniform) >= 0 and uniform[1] > 0
        assert uniform[1] == 4 * 512 ** 4 * ((S ** 3 + 12 * S ** 2) * A + 4 * S ** 3 * y[4])
        c = [Q(1, 6)] * 4 + [Q(1, 3)]
        alpha = sum(a * b / d for a, b, d in zip(c, z, q))
        target = sum(yj * cj * zj / (alpha * qj) for yj, cj, zj, qj in zip(y, c, z, q))
        assert target == Q(data["target_dot"]) < 0
        packets.append({"path": str(path.relative_to(ROOT)), "sha256": pin,
                        "only_negative_monomial": list(central), "central_coefficient": str(G[central]),
                        "A": str(A), "y_fixed": str(y[4]), "uniform_quartic_slice_value": str(uniform[1]),
                        "target_dot": str(target), "all_slices_uniform_generating_identity": True})
    result = {
        "status": "PASS", "started_utc": started, "stopped_utc": utc(),
        "columns": 5, "period": 4, "solver": "none; exact finite polynomial identities",
        "solver_variables": 0, "solver_assertions": 0, "python": platform.python_version(),
        "arithmetic": "unbounded integer/Fraction; no rounding", "interval_precision": "not used",
        "four_term_AMGM_SOS_identity": True, "pure_quartic_monomials": pure_count,
        "pure_cyclic_orbits": len(pure_orbits), "five_variable_quartic_monomials": full_count,
        "five_variable_cyclic_orbits": len(full_orbits), "packets": packets,
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "verification": "Finite identities/counts/packet arithmetic PASS; general analytic proof submitted for audit and new Lean pending",
        "scope": "Direct polynomial separation reduction; no universal C4 exclusion or new periodic matrix",
    }
    if args.with_profiles:
        result["quartic_profiles"] = audit_quartic_profiles()
        result["stopped_utc"] = utc()
    if args.write:
        (DEST / "exact_check.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result), flush=True)


def audit_quartic_profiles():
    path = DEST / "profiles.json"
    raw = path.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == "03825001e2fc6dfb0d66a97ecbc32ef5606b8f88cbc95709f0614aa0777e5a2b"
    packets = json.loads(raw)["profiles"]
    assert len(packets) == 2
    checks = []
    for packet in packets:
        assert packet["q_exponents"] in ([14, 13, 0, 10, 0], [13, 12, 0, 9, 0])
        assert packet["permutation"] == [3, 0, 1, 2, 4] and packet["multiplier_degree"] == 0
        assert packet["c"] == ["1/6"] * 4 + ["1/3"]
        q = [Q(2) ** e for e in packet["q_exponents"]]
        z = [q[(j + 1) % 4] ** 2 / q[(j + 2) % 4] for j in range(4)] + [Q(1)]
        integer_scale = max(value.denominator for value in z)
        Z = [integer_scale * value for value in z]
        assert all(value.denominator == 1 for value in Z)
        Z = list(map(int, Z))
        y = list(map(int, packet["integer_separator"]))
        forms, numerators = [], []
        for row in range(4):
            L, N = {}, {}
            for j in range(5):
                index = (j - row) % 4 if j < 4 else 4
                power = tuple(int(k == index) for k in range(5))
                L[power] = Z[j]
                N[power] = y[j] * Z[j]
            forms.append(L)
            numerators.append(N)
        # Separate sparse convolution rather than625-choice enumeration.
        P = {}
        for row in range(4):
            term = numerators[row]
            for other in range(4):
                if other != row:
                    term = mul(term, forms[other])
            P = add(P, term)
        full = {m: P.get(m, 0) for m in product(range(5), repeat=5) if sum(m) == 4}
        assert len(full) == 70 and all(full[rotate(m)] == value for m, value in full.items())
        central = (1, 1, 1, 1, 0)
        assert full[central] < 0 and min(v for m, v in full.items() if m != central) >= 0
        uniform = sum(value for m, value in full.items() if m[4] == 0)
        S, A = sum(z[:4]), sum(y[j] * z[j] for j in range(4))
        assert uniform == 4 * integer_scale ** 4 * S ** 3 * A > 0
        slope = y[4] - A / S
        assert slope == Q(packet["source_fiber_slope"]) == 0
        c = [Q(1, 6)] * 4 + [Q(1, 3)]
        alpha = sum(a * b / d for a, b, d in zip(c, z, q))
        target = sum(yj * cj * zj / (alpha * qj) for yj, cj, zj, qj in zip(y, c, z, q))
        assert target == Q(packet["target_dot"]) < 0
        checks.append({"q_exponents": packet["q_exponents"], "integer_denominator_scale": integer_scale,
                       "positive_noncentral_coefficients": sum(v > 0 for m, v in full.items() if m != central),
                       "zero_noncentral_coefficients": sum(v == 0 for m, v in full.items() if m != central),
                       "negative_central_coefficient": str(full[central]), "uniform_moving_value": str(uniform),
                       "target_dot": str(target), "fiber_slope": str(slope),
                       "expansion": "independent sparse convolution of four linear forms"})
    return {"profiles_sha256": hashlib.sha256(raw).hexdigest(), "checks": checks}


if __name__ == "__main__":
    main()
