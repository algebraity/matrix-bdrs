#!/usr/bin/env python3
"""Exact finite orbit filters for four rotating and two fixed coordinates.

This checks necessary data only. No positive kernel or BDRS failure is
asserted. All logarithmic expressions are exact multiples of log(2).
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
from itertools import combinations, permutations
import json
from pathlib import Path
import platform

ROOT = Path(__file__).resolve().parents[3]


def rotate(v, k):
    return [v[(j-k) % 4] if j < 4 else v[j] for j in range(6)]


def dot(a, b):
    return sum((x*y for x, y in zip(a, b)), Q(0))


def utc():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def enc(x):
    if isinstance(x, Q):
        return str(x)
    if isinstance(x, list):
        return [enc(v) for v in x]
    if isinstance(x, dict):
        return {k: enc(v) for k, v in x.items()}
    return x


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    started = utc()
    x = [14, 13, 0, 9, 0, 0]
    q = [Q(2)**v for v in x]
    u = [2*a-b for a, b in zip(x, rotate(x, -1))]
    v = rotate(x, 1)
    raw_h = [Q(2)**(a-b) for a, b in zip(u, v)]
    H = sum(raw_h)
    alpha = H/6
    z = [Q(2)**a for a in u]
    D = [1/(H*Q(2)**a) for a in v]
    h = [a/H for a in raw_h]
    assert dot(D, z) == 1 and sum(h) == 1
    assert [Q(1, 6)/a for a in D] == [alpha*a for a in rotate(q, 1)]
    assert q[4:] == z[4:] == [1, 1]
    Z = [rotate(z, k) for k in range(4)]
    Ds = [rotate(D, k) for k in range(4)]
    hs = [rotate(h, k) for k in range(4)]
    U = [rotate(u, k) for k in range(4)]
    V = [rotate(v, k) for k in range(4)]
    C = [[dot(Ds[k], Z[l]) for l in range(4)] for k in range(4)]
    O = [[dot(hs[k], [a-b for a, b in zip(V[l], V[k])]) for l in range(4)] for k in range(4)]
    for k in range(4):
        assert rotate(q, k) != q or k == 0
        for l in range(4):
            if k == l:
                assert C[k][l] == 1 and O[k][l] == 0
                continue
            assert C[k][l] > 1 and O[k][l] < 0
            I = dot(hs[k], [a-b for a, b in zip(U[l], U[k])])
            assert I <= O[k][l]
            for j in range(6):
                d = [Ds[k][j]*Z[k][a]-Ds[l][j]*Z[l][a] for a in range(6)]
                assert min(d) < 0 < max(d)
    cycles = 0
    for size in range(2, 5):
        for vertices in combinations(range(4), size):
            for tail in permutations(vertices[1:]):
                cycle = (vertices[0],)+tail
                product = Q(1)
                for j in range(size):
                    product *= C[cycle[j]][cycle[(j+1) % size]]
                assert product > 1
                cycles += 1
    # The equivalent five-column target has one fixed marginal1/3.
    merged_z, merged_D = z[:4]+[Q(1)], D[:4]+[D[4]+D[5]]
    merged_c = [Q(1, 6)]*4+[Q(1, 3)]
    assert dot(merged_D, merged_z) == 1
    assert [merged_c[j]/merged_D[j] for j in range(5)] == [alpha*a for a in rotate(q, 1)[:4]+[Q(1)]]
    parent_z, parent_p = rotate(z, -1), rotate(h, -1)
    assert parent_p == [parent_z[j]/(6*alpha*q[j]) for j in range(6)]
    assert alpha == sum(parent_z[j]/q[j] for j in range(6))/6
    data = {"columns": 6, "period": 4,
            "column_permutation": "right rotation on0,1,2,3; fixes4,5",
            "q_exponents_base2": x, "q": q, "phase0_input_exponents_base2": u,
            "phase0_output_exponents_without_alpha": v,
            "phase0_gradient": D, "phase0_gradient_probability": h,
            "alpha": alpha, "column_marginal": [Q(1, 6)]*6,
            "parent_lp_input": parent_z,
            "parent_lp_target": parent_p,
            "concavity_ratios": C, "output_support_log2_coefficients": O,
            "merged_column_marginal": merged_c,
            "scope": "necessary data only; no kernel or matrix failure asserted"}
    summary = {"started_utc": started, "stopped_utc": utc(), "columns": 6, "period": 4,
               "solver": "none", "solver_variables": 0, "solver_assertions": 0,
               "arithmetic": "unbounded exact rationals; symbolic log2 factor",
               "python": platform.python_version(), "interval_precision": "not used",
               "ordered_support_pairs": 12, "strict_gradient_component_comparisons": 72,
               "elementary_multiplicative_cycles": cycles,
               "status": "PASS: fixed coordinates do not obstruct these finite necessary filters"}
    directory = ROOT/"results/6columns/four_rotating_two_fixed"
    if args.write:
        directory.mkdir(parents=True, exist_ok=True)
        (directory/"certificate.json").write_text(json.dumps(enc(data), indent=2)+"\n")
        (directory/"exact_check.json").write_text(json.dumps(summary, indent=2)+"\n")
    else:
        assert json.loads((directory/"certificate.json").read_text()) == enc(data)
    print(json.dumps(summary), flush=True)


if __name__ == "__main__":
    main()
