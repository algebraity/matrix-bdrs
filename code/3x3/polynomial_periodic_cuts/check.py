#!/usr/bin/env python3
"""Exact finite calibration of the pre-use three-by-three polynomial cuts.

This imports no solver or production search code.  Universal validity is
proved in the matching PROOF.md; these rational checks verify its finite
formulas, indexing, boundary conventions, and intended SMT interpretation.
"""
from datetime import datetime, timezone
from fractions import Fraction as Q
from hashlib import sha256
import argparse
import json
from pathlib import Path


ROOT = Path(__file__).resolve().parents[3]


def stamp():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def matvec(k, z):
    return [sum((a * b for a, b in zip(row, z)), Q(0)) for row in k]


def transvec(k, z):
    return [sum((k[i][j] * z[i] for i in range(3)), Q(0)) for j in range(3)]


def sinkhorn(k, r, c, z):
    kz = matvec(k, z)
    d = transvec(k, [r[i] / kz[i] for i in range(3)])
    return [c[j] / d[j] for j in range(3)]


def product(values):
    out = Q(1)
    for value in values:
        out *= value
    return out


def normalized(v):
    return [x / v[-1] for x in v]


def spreads(k):
    row = [[max(k[l][j] * k[i][h] / (k[i][j] * k[l][h])
                for j in range(3) for h in range(3))
            for i in range(3)] for l in range(3)]
    col = [[max(k[i][h] * k[l][j] / (k[i][j] * k[l][h])
                for i in range(3) for l in range(3))
            for j in range(3)] for h in range(3)]
    return row, col


def canonical(k):
    return [[k[0][0] * k[i][j] / (k[i][0] * k[0][j])
             for j in range(3)] for i in range(3)]


def overlaps(k, r, c):
    row, col = spreads(k)
    tr = sum((r[i] / sum((r[l] * row[l][i] for l in range(3)), Q(0))
              for i in range(3)), Q(0))
    tc = sum((c[j] / sum((c[h] * col[h][j] ** 2 for h in range(3)), Q(0))
              for j in range(3)), Q(0))
    return tr, tc


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path,
                        default=ROOT / "results/3x3/polynomial_periodic_cuts/exact_check.json")
    args = parser.parse_args()
    started = stamp()
    counts = {"gauge_identities": 0, "positive_polynomial_transitions": 0,
              "original_update_identities": 0, "spread_lists": 0,
              "four_product_equivalences": 0, "family_threshold_cases": 0}
    matrices = [
        [[Q(1) for _ in range(3)] for _ in range(3)],
        [[Q(1), Q(1), Q(1)], [Q(5), Q(1), Q(1)], [Q(1), Q(5), Q(1)]],
        [[Q(2), Q(3), Q(5)], [Q(7), Q(11), Q(13)], [Q(17), Q(19), Q(23)]],
        [[Q(2, 3), Q(7, 5), Q(11, 2)],
         [Q(5, 7), Q(13, 3), Q(17, 11)],
         [Q(19, 2), Q(3, 17), Q(23, 5)]],
    ]
    masses = [[Q(1, 3)] * 3, [Q(1, 7), Q(2, 7), Q(4, 7)],
              [Q(1, 1000), Q(11, 1000), Q(247, 250)]]
    alpha, beta = [Q(2), Q(3, 5), Q(7)], [Q(5, 2), Q(11), Q(3, 7)]
    for k in matrices:
        kc = canonical(k)
        assert kc[0] == [Q(1)] * 3 and [row[0] for row in kc] == [Q(1)] * 3
        kr, kcol = spreads(k)
        assert spreads(kc) == (kr, kcol)
        kd = [[alpha[i] * k[i][j] * beta[j] for j in range(3)] for i in range(3)]
        assert spreads(kd) == (kr, kcol)
        a, b, c0, d = kc[1][1], kc[1][2], kc[2][1], kc[2][2]
        lists = [
            (kr[0][1], [a, 1/a, b, 1/b, a/b, b/a]),
            (kr[0][2], [c0, 1/c0, d, 1/d, c0/d, d/c0]),
            (kr[1][2], [c0/a, a/c0, d/b, b/d, b*c0/(a*d), a*d/(b*c0)]),
            (kcol[0][1], [a, 1/a, c0, 1/c0, a/c0, c0/a]),
            (kcol[0][2], [b, 1/b, d, 1/d, b/d, d/b]),
            (kcol[1][2], [b/a, a/b, d/c0, c0/d, b*c0/(a*d), a*d/(b*c0)]),
        ]
        for maximum, ratios in lists:
            assert maximum == max(ratios) and maximum >= 1
            assert all(maximum >= value for value in ratios) and maximum in ratios
            counts["spread_lists"] += 1
        assert max(max(row) for row in kr) == max(max(row) for row in kcol)
        for r in masses:
            for c in masses:
                assert overlaps(k, r, c) == overlaps(kd, r, c) == overlaps(kc, r, c)
                z = [Q(7, 3), Q(2, 5), Q(11)]
                lhs = sinkhorn(kd, r, c, z)
                rhs = sinkhorn(k, r, c, [beta[j] * z[j] for j in range(3)])
                assert lhs == [rhs[j] / beta[j] for j in range(3)]
                counts["gauge_identities"] += 1

                previous, current = [Q(3, 2), Q(7, 5), Q(1)], [Q(11, 4), Q(2, 3), Q(1)]
                x = [[k[i][j] * current[j] for j in range(3)] for i in range(3)]
                aux = [current[j] / previous[j] for j in range(3)]
                aprev = acur = Q(1)
                for _ in range(4):
                    raw = [current[j] ** 2 / previous[j] for j in range(3)]
                    ztilde = [current[j] ** 2 * product(previous[h] for h in range(3) if h != j)
                              for j in range(3)]
                    assert ztilde == [product(previous) * value for value in raw]
                    l = matvec(k, ztilde)
                    e = [sum((r[i] * k[i][j] * product(l[h] for h in range(3) if h != i)
                              for i in range(3)), Q(0)) for j in range(3)]
                    dvec = transvec(k, [r[i] / l[i] for i in range(3)])
                    assert e == [product(l) * value for value in dvec]
                    image = sinkhorn(k, r, c, raw)
                    nxt, lam = normalized(image), image[-1]
                    assert all(c[2] * nxt[j] * e[j] == c[j] * e[2] for j in range(2))
                    assert all(nxt[j] == c[j] * e[2] / (c[2] * e[j]) for j in range(3))
                    # A mismatching positive next direction cannot satisfy the exact system.
                    assert c[2] * (nxt[0] + 1) * e[0] != c[0] * e[2]
                    counts["positive_polynomial_transitions"] += 1

                    # Original algorithm, computed directly with its evolving matrix and auxiliary.
                    u = [r[i] / value for i, value in enumerate(matvec(x, aux))]
                    den = transvec(x, u)
                    aux = [c[j] / den[j] for j in range(3)]
                    x = [[u[i] * x[i][j] * aux[j] for j in range(3)] for i in range(3)]
                    kz = matvec(k, raw)
                    predicted = [[lam * r[i] * k[i][j] * nxt[j] / kz[i]
                                  for j in range(3)] for i in range(3)]
                    anext = lam * acur ** 2 / aprev
                    assert x == predicted
                    assert aux == [anext / acur * nxt[j] / current[j] for j in range(3)]
                    assert all(sum(x[i][j] for i in range(3)) == c[j] for j in range(3))
                    counts["original_update_identities"] += 1
                    previous, current = current, nxt
                    aprev, acur = acur, anext

    grid = [Q(0), Q(1, 9), Q(1, 3), Q(1, 2), Q(2, 3), Q(3, 4), Q(1)]
    for g in [Q(1), Q(3, 2), Q(2), Q(3), Q(5), Q(6), Q(10)]:
        chi = (g - 1) / (g + 1)
        for u in grid:
            for v in grid:
                kappa = min(chi, u) * min(chi, v)
                assert kappa == min(chi ** 2, chi*u, chi*v, u*v)
                cuts = [3*(g-1)**2 >= (g+1)**2, 3*(g-1)*u >= g+1,
                        3*(g-1)*v >= g+1, 3*u*v >= 1]
                assert (kappa >= Q(1, 3)) == all(cuts)
                counts["four_product_equivalences"] += 1
    g, u, v = Q(5), Q(1, 2), Q(2, 3)
    assert min((g-1)/(g+1), u) * min((g-1)/(g+1), v) == Q(1, 3)
    assert 3*u*v == 1  # A strict replacement would incorrectly discard the boundary.

    for lval in [Q(4), Q(9, 2), Q(5), Q(8), Q(16)]:
        k = [[Q(1)]*3, [lval, Q(1), Q(1)], [Q(1), lval, Q(1)]]
        kc = canonical(k)
        assert kc == [[Q(1)]*3, [Q(1), 1/lval, 1/lval], [Q(1), lval, Q(1)]]
        threshold = 4*lval**2*(lval-2)/(lval+1)
        for tval in [threshold - Q(1, 10), threshold, threshold + 7]:
            c = [1/(tval+2), 1/(tval+2), tval/(tval+2)]
            polynomial_threshold = c[2]*(lval+1) >= 4*c[0]*lval**2*(lval-2)
            assert polynomial_threshold == (tval >= threshold)
            if tval >= threshold:
                chi = (lval-1)/(lval+1)
                for r in masses:
                    tr, tc = overlaps(kc, r, c)
                    assert min(chi, 1-tr)*min(chi, 1-tc) < Q(1, 3)
            counts["family_threshold_cases"] += 1

    proof = ROOT / "proofs/3x3/polynomial_periodic_cuts/PROOF.md"
    report = {"agent": "Agent2", "started": started, "stopped": stamp(),
              "shape": [3, 3], "status": "PASS exact finite calibration",
              "solver": None, "worker_search": False, "precision": "exact Fraction rational arithmetic",
              "parameter_scope": "the explicitly listed positive rational calibrations, not a search box",
              "counts": counts,
              "boundary_example": {"g": "5", "u": "1/2", "v": "2/3", "kappa": "1/3"},
              "proof_sha256": sha256(proof.read_bytes()).hexdigest(),
              "checker_sha256": sha256(Path(__file__).read_bytes()).hexdigest(),
              "scope": "Universal assertions use the complete analytic proof; new formal polynomial client pending."}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps(report, indent=2), flush=True)


if __name__ == "__main__":
    main()
