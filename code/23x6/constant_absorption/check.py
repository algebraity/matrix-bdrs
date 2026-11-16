#!/usr/bin/env python3
"""Check both 23x6 constant-absorption witnesses in exact quadratic arithmetic.

No numerical root or SMT solver is used.  The only new parameter is the
positive square root of a certified rational t in (0,1).  Every actual BDRS
update is recomputed in Q(sqrt(t)), independently of the generic induction.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
from math import isqrt
from pathlib import Path
import json
import platform

ROOT = Path(__file__).resolve().parents[3]
SOURCES = {
    "original": (
        "results/24x6/rotating_six_cycle/witness.json",
        "22d639197b45ac2eb0febae0856dad40719c92b8333b004ef823a1d84011bd12",
        "constant_absorption", 68, (11, 14, 4, 1)),
    "optimized": (
        "results/24x6/reduced_crossratio_six_cycle/witness.json",
        "9e4024812b74a5dfd2102105b3a8f5880f41030a3b7b4f501bc9461b34f87211",
        "reduced_crossratio_absorption", 64, (11, 13, 4, 0)),
}


def utc():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def enc(x):
    if isinstance(x, Q):
        return str(x)
    if isinstance(x, dict):
        return {k: enc(v) for k, v in x.items()}
    if isinstance(x, (tuple, list)):
        return [enc(v) for v in x]
    return x


def rotate(v, k):
    return [v[(j-k) % len(v)] for j in range(len(v))]


def quadratic_field(t):
    # The chosen radicands are nonsquares.  This also makes pair equality
    # equivalent to equality of the represented real algebraic numbers.
    assert isqrt(t.numerator)**2 != t.numerator or isqrt(t.denominator)**2 != t.denominator

    class E:
        __slots__ = ("a", "b")

        def __init__(self, a=0, b=0):
            if isinstance(a, E):
                self.a, self.b = a.a, a.b
                assert not b
            else:
                self.a, self.b = Q(a), Q(b)

        def __add__(self, other):
            o = E(other)
            return E(self.a+o.a, self.b+o.b)
        __radd__ = __add__

        def __neg__(self):
            return E(-self.a, -self.b)

        def __sub__(self, other):
            return self + (-E(other))

        def __rsub__(self, other):
            return E(other) - self

        def __mul__(self, other):
            o = E(other)
            return E(self.a*o.a+t*self.b*o.b, self.a*o.b+self.b*o.a)
        __rmul__ = __mul__

        def __truediv__(self, other):
            o = E(other)
            n = o.a*o.a-t*o.b*o.b
            assert n != 0
            return self * E(o.a/n, -o.b/n)

        def __rtruediv__(self, other):
            return E(other) / self

        def __eq__(self, other):
            o = E(other)
            return self.a == o.a and self.b == o.b

        def sign(self):
            if not self.b:
                return (self.a > 0)-(self.a < 0)
            if not self.a:
                return (self.b > 0)-(self.b < 0)
            if (self.a > 0) == (self.b > 0):
                return 1 if self.a > 0 else -1
            n = self.a*self.a-t*self.b*self.b
            return ((self.a > 0)-(self.a < 0))*((n > 0)-(n < 0))

        def __lt__(self, other):
            return (self-E(other)).sign() < 0

        def __gt__(self, other):
            return (self-E(other)).sign() > 0

    return E


def verify(which):
    started = utc()
    source, pinned_hash, result_name, bound_exp, attaining = SOURCES[which]
    raw = (ROOT/source).read_bytes()
    assert hashlib.sha256(raw).hexdigest() == pinned_hash
    old = json.loads(raw)
    seeds = old["seed_exponents"]
    assert list(map(len, seeds)) == [3, 6, 2, 6, 6, 1]
    q, z, weights = [[Q(x) for x in old[key]] for key in ("q", "z", "w")]
    alpha = Q(old["alpha"])
    p = [Q(x) for x in old["p"]]
    d, e = rotate(q, -1), rotate(q, -2)
    assert d == [Q(x) for x in old["initial_column_factor"]]
    vinit = [x/y for x, y in zip(d, e)]
    assert vinit == [Q(x) for x in old["initial_v"]]
    assert z == [x*x/y for x, y in zip(d, e)]
    assert alpha == sum((x/y for x, y in zip(z, q)), Q(0))/6
    assert p == [z[j]/(6*alpha*q[j]) for j in range(6)]
    assert all(w > 0 for w in weights) and sum(weights) == 1
    old_rows = [(l, i) for l, seed in enumerate(seeds) for i in range(len(seed))]
    old_exp = [[seeds[l][(j-i) % len(seeds[l])] for j in range(6)] for l, i in old_rows]
    old_K = [[Q(2)**x for x in row] for row in old_exp]
    old_r = [weights[l]/len(seeds[l]) for l, i in old_rows]
    assert old_r == [Q(x) for x in old["r"]]
    old_den = [sum((x*y for x, y in zip(row, z)), Q(0)) for row in old_K]
    old_grad = [sum((old_r[i]*old_K[i][j]/old_den[i] for i in range(24)), Q(0)) for j in range(6)]
    assert old_grad == [p[j]/z[j] for j in range(6)]

    U0, U1 = sum(z[::2]), sum(z[1::2])
    s, difference = U0+U1, U0-U1
    assert U0 > 0 and U1 > 0 and difference != 0
    a, b = (Q(2)**x for x in seeds[2])
    delta_old = abs(a-b)/(a+b)
    t_old = delta_old**2
    def eta(t):
        return t*(s*s-difference*difference)/(s*s-t*difference*difference)
    W = weights[2]+weights[5]
    eta_bar = weights[2]*eta(t_old)/W
    t = eta_bar*s*s/(s*s-(1-eta_bar)*difference*difference)
    assert 0 < t < t_old < 1
    assert eta(t) == eta_bar
    def parity_gradient(t):
        return [(s-t*difference)/(s*s-t*difference*difference),
                (s+t*difference)/(s*s-t*difference*difference)]
    G_old, G_new = parity_gradient(t_old), parity_gradient(t)
    assert all(W*G_new[k] == weights[2]*G_old[k]+weights[5]/s for k in range(2))

    E = quadratic_field(t)
    root = E(0, 1)
    assert root > 0 and root < delta_old and root < 1
    # Both new rows are strict positive convex combinations of the old
    # normalized two rows.  This is the independent cross-ratio upper bound.
    old_normalized = [E(1-delta_old), E(1+delta_old)]
    mixing = (E(1)+root/delta_old)/2
    assert mixing > 0 and mixing < 1
    assert mixing*old_normalized[0]+(1-mixing)*old_normalized[1] == 1-root
    assert mixing*old_normalized[1]+(1-mixing)*old_normalized[0] == 1+root

    new_seeds = [[E(Q(2)**x) for x in seed] for seed in seeds[:5]]
    new_seeds[2] = [1-root, 1+root]
    new_weights = weights[:5]
    new_weights[2] = W
    rows = [(l, i) for l, seed in enumerate(new_seeds) for i in range(len(seed))]
    K = [[new_seeds[l][(j-i) % len(new_seeds[l])] for j in range(6)] for l, i in rows]
    r = [new_weights[l]/len(new_seeds[l]) for l, i in rows]
    c = [Q(1, 6)]*6
    assert len(K) == 23 and sum(r) == 1 and min(r) > 0
    assert all(x > 0 for row in K for x in row)
    assert all(any(K[i][j]*K[h][0] != K[i][0]*K[h][j] for j in range(1, 6))
               for i in range(23) for h in range(i))
    assert all(rotate(q, k) != q for k in range(1, 6))
    def dot(row, v):
        return sum((x*y for x, y in zip(row, v)), E(0))
    phases = []
    for k in range(6):
        # Check covariance, invariant row masses and actual interpolation
        # at every phase, not just the two-coordinate merging formula.
        for i, (l, h) in enumerate(rows):
            prev = rows.index((l, (h-k) % len(new_seeds[l])))
            assert r[prev] == r[i]
            assert all(K[i][(j+k) % 6] == K[prev][j] for j in range(6))
        kz = [dot(row, rotate(z, k)) for row in K]
        grad = [sum((r[i]*K[i][j]/kz[i] for i in range(23)), E(0)) for j in range(6)]
        assert grad == [E(x) for x in rotate(old_grad, k)]
        Y = [[alpha*r[i]*K[i][j]*rotate(q, k)[j]/kz[i] for j in range(6)] for i in range(23)]
        assert all(sum((Y[i][j] for i in range(23)), E(0)) == c[j] for j in range(6))
        phases.append(Y)
    assert all(phases[i] != phases[h] for i in range(6) for h in range(i))

    M = [[K[i][j]*d[j] for j in range(6)] for i in range(23)]
    X, v = M, [E(x) for x in vinit]
    saved = []
    for k in range(8):
        u = [r[i]/dot(row, v) for i, row in enumerate(X)]
        v = [c[j]/sum((X[i][j]*u[i] for i in range(23)), E(0)) for j in range(6)]
        X = [[u[i]*X[i][j]*v[j] for j in range(6)] for i in range(23)]
        assert X == phases[k % 6]
        assert v == [E(alpha**(k+1)*a/b) for a, b in zip(rotate(q, k), rotate(q, k-1))]
        saved.append((X, v))
    assert saved[6][0] == saved[0][0]
    assert saved[6][1] == [alpha**6*x for x in saved[0][1]]

    maximum = max(max(row[j]-row[h] for row in old_exp)-min(row[j]-row[h] for row in old_exp)
                  for j in range(6) for h in range(6))
    assert maximum == bound_exp
    i, h, j, k = attaining
    assert i not in (9, 10, 23) and h not in (9, 10, 23)
    assert K[i] == [E(x) for x in old_K[i]] and K[h] == [E(x) for x in old_K[h]]
    assert K[i][j]*K[h][k] == Q(2)**bound_exp*K[i][k]*K[h][j]

    certificate = {
        "matrix_size": [23, 6], "period": 6,
        "source_witness": source, "source_sha256": pinned_hash,
        "removed_constant_block_index": 5, "replaced_period_two_block_index": 2,
        "block_lengths": [3, 6, 2, 6, 6],
        "unchanged_seed_exponents": {str(l): seeds[l] for l in (0, 1, 3, 4)},
        "new_period_two_seed": ["1-sqrt(t_star)", "1+sqrt(t_star)"],
        "U_even": U0, "U_odd": U1, "t_old": t_old, "eta_bar": eta_bar,
        "t_star": t, "block_weights": new_weights, "row_marginals": r,
        "q": q, "z": z, "alpha": alpha, "p": p,
        "initial_column_factor": d, "initial_v": vinit, "column_marginals": c,
        "kernel_formula": "K[(l,i),j]=seed[l][(j-i)%block_lengths[l]]",
        "actual_matrix_formula": "M[i,j]=K[i,j]*initial_column_factor[j]",
        "largest_crossratio": Q(2)**bound_exp, "largest_crossratio_exponent": bound_exp,
        "attaining_zero_based_rows_columns": attaining,
        "distinct_row_directions": 23,
        "root_definition": "the unique positive real square root of exact rational t_star",
        "root_constraints": "0<t_star<t_old<1; sqrt(t_star)^2=t_star",
    }
    summary = {
        "started_utc": started, "stopped_utc": utc(),
        "matrix_size": [23, 6], "period": 6, "source": which,
        "solver": "none; direct exact algebraic reconstruction",
        "solver_variables": 0, "solver_assertions": 0,
        "algebraic_parameters": 1,
        "arithmetic": "unbounded rational pairs a+b*sqrt(t_star); exact signs by squaring",
        "python": platform.python_version(), "interval_precision": "not used",
        "all_phase_interpolation": "PASS", "original_steps_checked": 8,
        "finite_return_and_auxiliary_scalar": "PASS", "six_distinct_phases": "PASS",
        "distinct_row_pairs_checked": 253, "positive_convex_row_replacement": "PASS",
        "crossratio_exact_upper_bound_and_attainment": "PASS",
        "source_sha256": pinned_hash,
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "verification": "exact algebraic checks PASS; full concrete Lean theorem pending",
    }
    return result_name, enc(certificate), enc(summary)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", choices=["original", "optimized", "both"], default="both")
    parser.add_argument("--write", action="store_true", help="write exact certificates and verification summaries")
    args = parser.parse_args()
    for which in SOURCES if args.source == "both" else [args.source]:
        result_name, certificate, summary = verify(which)
        directory = ROOT/"results/23x6"/result_name
        if args.write:
            directory.mkdir(parents=True, exist_ok=True)
            (directory/"witness.json").write_text(json.dumps(certificate, indent=2)+"\n")
            (directory/"exact_check.json").write_text(json.dumps(summary, indent=2)+"\n")
        else:
            assert json.loads((directory/"witness.json").read_text()) == certificate
        print(json.dumps(summary), flush=True)


if __name__ == "__main__":
    main()
