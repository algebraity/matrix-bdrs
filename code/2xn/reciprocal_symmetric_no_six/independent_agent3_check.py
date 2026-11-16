#!/usr/bin/env python3
"""Exact independent polynomial and physical controls; no solver imports."""
from fractions import Fraction as F
from pathlib import Path
import argparse
import datetime
import hashlib
import json


def add(a, b):
    r = dict(a)
    for k, v in b.items():
        r[k] = r.get(k, F(0)) + v
        if not r[k]:
            del r[k]
    return r


def neg(a):
    return {k: -v for k, v in a.items()}


def sub(a, b):
    return add(a, neg(b))


def mul(a, b):
    r = {}
    for u, v in a.items():
        for w, z in b.items():
            k = tuple(i + j for i, j in zip(u, w))
            r[k] = r.get(k, F(0)) + v * z
    return {k: v for k, v in r.items() if v}


def power(a, n):
    r = {(0,) * 5: F(1)}
    for _ in range(n):
        r = mul(r, a)
    return r


def transition(support, x, y):
    a = sum(c / (1 + k*x)**2 for k, c in support)
    b = sum(c*k / (1 + k*x)**2 for k, c in support)
    d = sum(c*k*k / (1 + k*x)**2 for k, c in support)
    return (a + y*b) / (b + y*d)


def run():
    one = {(0,) * 5: F(1)}
    var = [{tuple(int(i == j) for i in range(5)): F(1)} for j in range(5)]
    k, x, v, a, b = var
    paired = sub(
        mul(add(one, mul(k, power(x, 2))), power(add(k, x), 2)),
        mul(add(k, power(x, 2)), power(add(one, mul(k, x)), 2)))
    rhs = mul(mul(k, sub(k, one)), mul(power(sub(one, x), 3), add(one, x)))
    assert sub(paired, rhs) == {}

    # Multiply the H interpolation by x^2 to avoid any polynomial division.
    c = k
    h0 = mul(power(x, 2), b)
    hx2 = add(h0, sub(mul(power(x, 2), sub(mul(power(x, 2), c), a)),
                      mul(b, power(x, 4))))
    hv = add(h0, sub(mul(v, sub(mul(power(x, 2), c), a)), mul(b, power(v, 2))))
    interp = add(mul(sub(power(x, 2), v), h0), mul(v, hx2))
    interp = add(interp, mul(power(x, 2), mul(mul(b, v), sub(power(x, 2), v))))
    assert sub(mul(power(x, 2), hv), interp) == {}

    supports = [
        [(F(2), F(3)), (F(1, 2), F(3))],
        [(F(5), F(2)), (F(1, 5), F(2)), (F(1), F(7))],
        [(F(3), F(2)), (F(1, 3), F(2)), (F(11), F(5)), (F(1, 11), F(5))],
        [(F(7, 2), F(4, 3)), (F(2, 7), F(4, 3)), (F(1), F(2, 5))],
    ]
    reciprocals = strict_diagonals = crossings = 0
    for support in supports:
        for x0 in [F(1, 8), F(1, 3), F(3, 4), F(7, 8)]:
            assert transition(support, x0, x0*x0) < 1
            strict_diagonals += 1
            for y in [F(1, 100), F(1, 4), F(2), F(9)]:
                z = transition(support, x0, y)
                assert transition(support, 1/x0, 1/y) == 1/z
                reciprocals += 1
                if z > 1:
                    assert y < x0*x0 and z*y < x0*x0
                    assert transition(support, 1/x0, 1/y)*(1/y) > (1/x0)**2
                    crossings += 1
    return {
        "status": "PASS",
        "universal_polynomial_identities": 2,
        "physical_supports": len(supports),
        "strict_bare_extrapolation_controls": strict_diagonals,
        "reciprocal_controls": reciprocals,
        "conditional_up_and_down_crossings": crossings,
        "solver_checks": 0,
        "source_imports": "standard library only; no production or other checker imports",
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[3]
    proof = root / "proofs/2xn/reciprocal_symmetric_no_six/PROOF.md"
    started = datetime.datetime.now(datetime.timezone.utc).isoformat()
    result = run()
    result.update(started_utc=started,
                  stopped_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),
                  proof_sha256=hashlib.sha256(proof.read_bytes()).hexdigest(),
                  checker_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
