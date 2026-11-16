#!/usr/bin/env python3
"""Exact rotating4/5 data passing all current finite support/order filters.

These are necessary-data examples, never asserted to be positive matrices.
Logarithms have exact integer coefficients times log(2), so only Fractions
are needed.  No numerical search, approximate logarithm or solver is used.
"""
from datetime import datetime, timezone
from fractions import Fraction as Q
import argparse
from itertools import combinations, permutations
import json
from pathlib import Path
import platform

ROOT = Path(__file__).resolve().parents[3]
PROFILES = {4: [14, 13, 0, 9], 5: [28, 26, 0, 18, 18]}


def rotate(v, k):
    return [v[(j-k) % len(v)] for j in range(len(v))]


def dot(u, v):
    return sum((a*b for a, b in zip(u, v)), Q(0))


def utc():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def encode(x):
    if isinstance(x, Q):
        return str(x)
    if isinstance(x, dict):
        return {k: encode(v) for k, v in x.items()}
    if isinstance(x, list):
        return [encode(v) for v in x]
    return x


def check(n):
    started = utc()
    x = PROFILES[n]
    q = [Q(2)**a for a in x]
    assert all(rotate(q, k) != q for k in range(1, n))
    output_logs = rotate(x, 1)
    input_logs = [2*a-b for a, b in zip(x, rotate(x, -1))]
    raw_h_logs = [a-b for a, b in zip(input_logs, output_logs)]
    raw_h = [Q(2)**a for a in raw_h_logs]
    H = sum(raw_h)
    alpha = H/n
    z = [Q(2)**a for a in input_logs]
    D = [1/(H*a) for a in rotate(q, 1)]
    h = [a/H for a in raw_h]
    assert z == [a*a/b for a, b in zip(q, rotate(q, -1))]
    assert dot(D, z) == 1 and sum(h) == 1
    assert h == [a*b for a, b in zip(z, D)]
    assert [Q(1, n)/a for a in D] == [alpha*a for a in rotate(q, 1)]
    Z = [rotate(z, k) for k in range(n)]
    Ds = [rotate(D, k) for k in range(n)]
    hs = [rotate(h, k) for k in range(n)]
    U = [rotate(input_logs, k) for k in range(n)]
    V = [rotate(output_logs, k) for k in range(n)]
    concavity = [[dot(Ds[k], Z[l]) for l in range(n)] for k in range(n)]
    output_support = [[dot(hs[k], [a-b for a, b in zip(V[l], V[k])]) for l in range(n)] for k in range(n)]
    input_support = [[dot(hs[k], [a-b for a, b in zip(U[l], U[k])]) for l in range(n)] for k in range(n)]
    order_comparisons = 0
    for k in range(n):
        for l in range(n):
            assert dot(Ds[k], Z[k]) == 1
            if k == l:
                assert concavity[k][l] == 1 and output_support[k][l] == input_support[k][l] == 0
                continue
            assert concavity[k][l] > 1
            assert input_support[k][l] <= output_support[k][l] < 0
            assert concavity[k][l] > Q(3, 2)
            assert output_support[k][l] < -Q(3, 4)
            assert any(Z[k][i]*Z[l][0] != Z[k][0]*Z[l][i] for i in range(1, n))
            for j in range(n):
                differences = [Ds[k][j]*Z[k][i]-Ds[l][j]*Z[l][i] for i in range(n)]
                assert min(differences) < 0 < max(differences)
                order_comparisons += 1
            a = [U[l][i]-U[k][i] for i in range(n)]
            b = [V[l][i]-V[k][i] for i in range(n)]
            assert min(b)-min(a) >= 4 and max(a)-max(b) >= 4
            assert max(map(abs, b)) <= 28
    eps = Q(1, 1000)
    exponential_upper = Q(201, 200)
    assert 1/(1-4*eps) < exponential_upper
    assert (exponential_upper-1)*28+2*eps*exponential_upper < Q(1, 2)
    assert 1/(1-8*eps) < Q(3, 2)
    assert 8*eps < Q(8, 3)
    elementary_cycles = 0
    for size in range(2, n+1):
        for vertices in combinations(range(n), size):
            for tail in permutations(vertices[1:]):
                cycle = (vertices[0],)+tail
                product = Q(1)
                support_sum = Q(0)
                for i in range(size):
                    a, b = cycle[i], cycle[(i+1) % size]
                    product *= concavity[a][b]
                    support_sum += output_support[a][b]
                assert product > 1 and support_sum < 0
                elementary_cycles += 1
    for pi in permutations(range(n)):
        assert sum((concavity[k][pi[k]]-1 for k in range(n)), Q(0)) >= 0
        assert sum((output_support[k][pi[k]] for k in range(n)), Q(0)) <= 0
    data = {
        "columns": n, "period": n, "shape": f"arbitrary rows x{n}; necessary data only",
        "q_exponents_base2": x, "q": q,
        "phase0_input_exponents_base2": input_logs,
        "phase0_output_exponents_base2_ignoring_common_alpha": output_logs,
        "phase0_raw_h_exponents_base2": raw_h_logs,
        "phase0_input": z, "phase0_gradient": D,
        "phase0_gradient_probability": h, "alpha": alpha,
        "row_total": 1, "column_marginal": [Q(1, n)]*n,
        "phase_potential_values": [0]*n,
        "robust_log_q_box_radius": eps,
        "robust_box_definition": "abs(log(q'_j)-q_exponents_base2[j]*log(2))<=1/1000 for every j",
        "optimized_concavity_ratios": concavity,
        "output_support_coefficients_of_log2": output_support,
        "input_support_coefficients_of_log2": input_support,
        "exact_root_or_matrix": "none asserted",
        "verification": "every strict finite support/order filter passes; not a BDRS witness",
    }
    summary = {"started_utc": started, "stopped_utc": utc(), "columns": n, "period": n,
               "solver": "none", "solver_variables": 0, "solver_assertions": 0,
               "arithmetic": "unbounded exact rationals; symbolic positive log2 factor",
               "python": platform.python_version(), "interval_precision": "not used",
               "ordered_support_pairs": n*(n-1),
               "strict_gradient_component_comparisons": order_comparisons,
               "elementary_multiplicative_cycles": elementary_cycles,
               "all_permutations_checked": 24 if n == 4 else 120,
               "status": "PASS: finite necessary-data obstruction only"}
    return encode(data), summary


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    for n in PROFILES:
        data, summary = check(n)
        result = ROOT/f"results/{n}columns/rotating_support_filter_obstruction"
        if args.write:
            result.mkdir(parents=True, exist_ok=True)
            (result/"certificate.json").write_text(json.dumps(data, indent=2)+"\n")
            (result/"exact_check.json").write_text(json.dumps(summary, indent=2)+"\n")
        else:
            assert json.loads((result/"certificate.json").read_text()) == data
        print(json.dumps(summary), flush=True)


if __name__ == "__main__":
    main()
