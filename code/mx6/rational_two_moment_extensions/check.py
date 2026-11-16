#!/usr/bin/env python3
"""Exact rational/integer six-cycle witnesses with distinct rows, every m>=24.

The optimized24 source's period-two and constant rows are redistributed
using just two rational moments. No solver, floating point or root finder
is used. Recompute six gradients, eight original updates, all row pairs,
and cross-ratio bounds; write concrete requested-shape witnesses with --write.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from math import lcm
from pathlib import Path
import platform
import sys

sys.set_int_max_str_digits(0)
ROOT = Path(__file__).resolve().parents[3]
SOURCE = "results/24x6/reduced_crossratio_six_cycle/witness.json"
SOURCE_SHA256 = "9e4024812b74a5dfd2102105b3a8f5880f41030a3b7b4f501bc9461b34f87211"
NAME = "rational_two_moment_extensions"


def utc():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def encode(value):
    if isinstance(value, Q):
        return str(value)
    if isinstance(value, dict):
        return {key: encode(item) for key, item in value.items()}
    if isinstance(value, (list, tuple)):
        return [encode(item) for item in value]
    return value


def rotate(v, k):
    return [v[(j-k) % len(v)] for j in range(len(v))]


def dot(a, b):
    return sum((x*y for x, y in zip(a, b)), Q(0))


def expand(seeds, weights):
    labels = [(ell, i) for ell, seed in enumerate(seeds) for i in range(len(seed))]
    K = [[seeds[ell][(j-i) % len(seeds[ell])] for j in range(6)] for ell, i in labels]
    r = [weights[ell]/len(seeds[ell]) for ell, i in labels]
    return labels, K, r


def verify(m):
    started = utc()
    assert m >= 24
    raw = (ROOT/SOURCE).read_bytes()
    assert hashlib.sha256(raw).hexdigest() == SOURCE_SHA256
    old = json.loads(raw)
    old_seeds = [[Q(2)**e for e in exps] for exps in old["seed_exponents"]]
    old_w = [Q(x) for x in old["w"]]
    q, z, p = [[Q(x) for x in old[key]] for key in ("q", "z", "p")]
    alpha = Q(old["alpha"])
    d, e = rotate(q, -1), rotate(q, -2)
    vinit = [x/y for x, y in zip(d, e)]
    assert list(map(len, old_seeds)) == [3, 6, 2, 6, 6, 1]
    assert old_seeds[2] == [1, 128] and old_seeds[5] == [1]
    assert d == [Q(x) for x in old["initial_column_factor"]]
    assert vinit == [Q(x) for x in old["initial_v"]]
    assert z == [x*x/y for x, y in zip(d, e)]
    assert alpha == sum((x/y for x, y in zip(z, q)), Q(0))/6
    assert p == [z[j]/(6*alpha*q[j]) for j in range(6)]
    old_labels, old_K, old_r = expand(old_seeds, old_w)
    assert len(old_K) == 24 and min(old_w) > 0 and sum(old_w) == 1
    old_den = [dot(row, z) for row in old_K]
    old_grad = [sum((old_r[i]*old_K[i][j]/old_den[i] for i in range(24)), Q(0)) for j in range(6)]
    assert old_grad == [p[j]/z[j] for j in range(6)]

    U0, U1 = sum(z[::2]), sum(z[1::2])
    s, h = U0+U1, U0-U1
    assert U0 > 0 and U1 > 0
    def eta(t):
        return t*(s*s-h*h)/(s*s-t*h*h)
    def eta_inverse(y):
        return y*s*s/(s*s-(1-y)*h*h)
    def parity_gradient(t):
        return [(s-t*h)/(s*s-t*h*h), (s+t*h)/(s*s-t*h*h)]
    t_high = Q(127, 129)**2
    eta_high = eta(t_high)
    high_old, constant_old = old_w[2], old_w[5]
    W = high_old+constant_old
    eta_bar = high_old*eta_high/W
    t_bar = eta_inverse(eta_bar)
    assert 0 < t_bar < t_high < 1 and eta(t_bar) == eta_bar
    g0, gd = [1/s, 1/s], [1/(2*U0), 1/(2*U1)]
    assert all(parity_gradient(t_high)[j] == g0[j]+eta_high*(gd[j]-g0[j]) for j in range(2))

    # Retain the source's 21 proper-period-three/six rows unchanged.
    retained = (0, 1, 3, 4)
    seeds = [old_seeds[ell] for ell in retained]
    weights = [old_w[ell] for ell in retained]
    block_source = [str(ell) for ell in retained]
    low_seeds = []
    low_etas = []
    eta_average = Q(0)
    if m == 24:
        high_mass, low_mass, constant_mass = high_old, Q(0), constant_old
    else:
        low_count = (m-23)//2
        assert low_count >= 1
        low_seeds = [[Q(1), 1+t_bar/(i+2)] for i in range(low_count)]
        for seed in low_seeds:
            b = seed[1]
            t_low = ((b-1)/(b+1))**2
            eta_low = eta(t_low)
            assert 1 < b < Q(3, 2) and 0 < t_low < t_bar
            assert 0 < eta_low < eta_bar
            assert all(parity_gradient(t_low)[j] == g0[j]+eta_low*(gd[j]-g0[j]) for j in range(2))
            low_etas.append(eta_low)
        eta_average = sum(low_etas)/low_count
        constant_mass = Q(0) if m % 2 else constant_old/2
        two_mass = W-constant_mass
        assert eta_average < W*eta_bar/two_mass < eta_high
        high_mass = (W*eta_bar-two_mass*eta_average)/(eta_high-eta_average)
        low_mass = (two_mass-high_mass)/low_count
        assert high_mass > 0 and low_mass > 0
    seeds.append(old_seeds[2])
    weights.append(high_mass)
    block_source.append("2")
    for i, seed in enumerate(low_seeds):
        seeds.append(seed)
        weights.append(low_mass)
        block_source.append(f"new-low-two-{i}")
    if constant_mass:
        seeds.append([Q(1)])
        weights.append(constant_mass)
        block_source.append("constant")
    assert high_mass+len(low_seeds)*low_mass+constant_mass == W
    assert high_mass*eta_high+low_mass*sum(low_etas) == high_old*eta_high
    for j in range(2):
        new_g = high_mass*parity_gradient(t_high)[j]+constant_mass/s
        new_g += sum((low_mass*parity_gradient(((b-1)/(b+1))**2)[j] for a, b in low_seeds), Q(0))
        assert new_g == high_old*parity_gradient(t_high)[j]+constant_old/s

    labels, K, r = expand(seeds, weights)
    c = [Q(1, 6)]*6
    assert len(K) == m and sum(r) == 1 and min(r) > 0
    assert all(x > 0 for row in K for x in row)
    for i in range(m):
        for b in range(i):
            assert any(K[i][j]*K[b][0] != K[i][0]*K[b][j] for j in range(1, 6))
    assert all(rotate(q, k) != q for k in range(1, 6))

    phases = []
    for k in range(6):
        for i, (ell, a) in enumerate(labels):
            b = labels.index((ell, (a-k) % len(seeds[ell])))
            assert r[b] == r[i]
            assert all(K[i][(j+k) % 6] == K[b][j] for j in range(6))
        kz = [dot(row, rotate(z, k)) for row in K]
        gradient = [sum((r[i]*K[i][j]/kz[i] for i in range(m)), Q(0)) for j in range(6)]
        assert gradient == rotate(old_grad, k)
        Y = [[alpha*r[i]*K[i][j]*rotate(q, k)[j]/kz[i] for j in range(6)] for i in range(m)]
        assert all(sum(Y[i][j] for i in range(m)) == c[j] for j in range(6))
        phases.append(Y)
    assert all(phases[i] != phases[b] for i in range(6) for b in range(i))

    # Exact source envelopes independently bound every new four-entry contrast.
    for j in range(6):
        for b in range(6):
            old_ratios = [row[j]/row[b] for row in old_K]
            lower, upper = min(old_ratios), max(old_ratios)
            if j != b:
                assert lower <= Q(1, 4) and upper >= 4
            assert upper/lower <= 2**64
            assert all(lower <= row[j]/row[b] <= upper for row in K)
    i = labels.index((2, 0))  # retained old block3, shift0: source row11
    b = labels.index((2, 2))  # retained old block3, shift2: source row13
    assert K[i][4]*K[b][0] == 2**64*K[i][0]*K[b][4]

    M = [[K[i][j]*d[j] for j in range(6)] for i in range(m)]
    integer_scalar = lcm(*(x.denominator for row in M for x in row))
    integer_M = [[integer_scalar*x for x in row] for row in M]
    assert all(x.denominator == 1 and x > 0 for row in integer_M for x in row)
    saved = []
    for name, input_matrix in (("rational", M), ("integer", integer_M)):
        X, v = input_matrix, list(vinit)
        for k in range(8):
            u = [r[i]/dot(row, v) for i, row in enumerate(X)]
            v = [c[j]/sum((X[i][j]*u[i] for i in range(m)), Q(0)) for j in range(6)]
            X = [[u[i]*X[i][j]*v[j] for j in range(6)] for i in range(m)]
            assert X == phases[k % 6]
            assert v == [alpha**(k+1)*a/b for a, b in zip(rotate(q, k), rotate(q, k-1))]
            if name == "rational":
                saved.append((X, v))
        assert X == saved[7][0] and v == saved[7][1]
    assert saved[6][0] == saved[0][0]
    assert saved[6][1] == [alpha**6*x for x in saved[0][1]]

    certificate = {
        "matrix_size": [m, 6], "period": 6,
        "source_witness": SOURCE, "source_sha256": SOURCE_SHA256,
        "retained_source_block_indices": retained,
        "block_lengths": [len(seed) for seed in seeds],
        "block_source_labels": block_source, "rational_seeds": seeds,
        "block_masses": weights,
        "row_marginal_formula": "r[(ell,i)]=block_masses[ell]/block_lengths[ell]",
        "column_marginals": c, "q": q, "z": z, "alpha": alpha,
        "initial_column_factor": d, "initial_v": vinit,
        "U_even": U0, "U_odd": U1, "t_high": t_high,
        "eta_high": eta_high, "eta_bar": eta_bar, "t_bar": t_bar,
        "eta_low_average": eta_average,
        "kernel_formula": "K[(ell,i),j]=rational_seeds[ell][(j-i)%block_lengths[ell]]",
        "rational_input_formula": "M[i,j]=K[i,j]*initial_column_factor[j]",
        "integer_scalar": integer_scalar,
        "integer_input": [[int(x) for x in row] for row in integer_M],
        "integer_input_same_initial_v": True,
        "distinct_row_directions": m,
        "largest_crossratio": str(2**64), "largest_crossratio_exponent": 64,
        "attaining_zero_based_rows_columns": [i, b, 4, 0],
        "construction": "two rational moments of the source period-two/constant gradient",
    }
    summary = {
        "started_utc": started, "stopped_utc": utc(), "matrix_size": [m, 6],
        "period": 6, "solver": "none; explicit rational algebra",
        "solver_variables": 0, "solver_assertions": 0,
        "arithmetic": "unbounded exact rational/integer", "interval_precision": "not used",
        "python": platform.python_version(), "all_six_gradient_phases": "PASS",
        "original_steps_checked_per_input": 8, "input_types_checked": ["rational", "integer"],
        "same_original_start_and_identical_updated_matrices": "PASS",
        "six_distinct_matrix_phases": "PASS", "distinct_row_pairs_checked": m*(m-1)//2,
        "crossratio_upper_envelopes_and_attainment": "PASS", "largest_crossratio_exponent": 64,
        "source_sha256": SOURCE_SHA256,
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "verification": "exact arithmetic PASS; full new family Lean binding pending",
    }
    return encode(certificate), summary


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rows", nargs="+", type=int, default=[30, 42, 44, 48])
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    for m in args.rows:
        certificate, summary = verify(m)
        target = ROOT/"results"/f"{m}x6"/NAME
        if args.write:
            target.mkdir(parents=True, exist_ok=True)
            (target/"witness.json").write_text(json.dumps(certificate, indent=2)+"\n")
            (target/"exact_check.json").write_text(json.dumps(summary, indent=2)+"\n")
        elif (target/"witness.json").exists():
            assert json.loads((target/"witness.json").read_text()) == certificate
        print(json.dumps(summary), flush=True)


if __name__ == "__main__":
    main()
