#!/usr/bin/env python3
"""Exact symbolic and finite controls for the written three-class anchor.

No scalar inverse solve, logarithm approximation, solver, trajectory
search, quadrature or production import is performed.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path
import sympy as S


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    assert not args.output.exists()
    start = datetime.now(timezone.utc).isoformat()
    A, B, C, s, q, X, Y = S.symbols("A B C s q X Y", nonzero=True)
    lx, ly = q + s * X, q + s * Y
    H = q * Y + s * X ** 2
    D = C * Y * lx ** 2 + B * s * X ** 2 * ly
    weight = Y * lx ** 2 * (C * H + B * s * X ** 2) / (D * H)
    n = X ** 2 * (A * lx ** 2 + B * q * ly) / D
    W = X ** 2 / Y
    n0 = W * (q * (A + B) + A * s * W) / (C * q + s * (B + C) * W)
    w0 = C * q / (A * s)
    n0anchor = w0 * (q * (A + B) + A * s * w0) / (C * q + s * (B + C) * w0)
    ids = {
        "positive square mixing deficit": D * H - Y * lx ** 2 * (C * H + B * s * X ** 2) - B * s ** 2 * q * X ** 2 * (X - Y) ** 2,
        "exact inverse-mean arithmetic mixture": n - weight * n0 - (1 - weight) * q / s,
        "fixed anchor ordinary odds": n0anchor - q / s,
    }
    lo, hi, rho, nn = S.symbols("lo hi rho nn", positive=True)
    z = rho / (lo + (hi - lo) / (1 + nn))
    psi = ((lo + hi * rho) * nn + hi * (1 + rho)) / (lo * (1 + rho) * nn + hi + lo * rho)
    ids["same physical next endpoint"] = (1 + hi * z) / (1 + lo * z) - psi
    ids["positive output determinant"] = (lo + hi * rho) * (hi + lo * rho) - hi * lo * (1 + rho) ** 2 - rho * (hi - lo) ** 2
    for name, expr in ids.items():
        assert S.cancel(S.expand(expr)) == 0, name
    counts = {"models": 0, "state_pairs": 0, "strict_mixtures": 0,
              "diagonal_guards": 0, "anchor_guards": 0,
              "both_threshold_sides": [0, 0], "same_physical_output_controls": 0}
    fixtures = [
        (F(1, 2), [1, 1, 1]),
        (F(1, 10), [2, 7, 5]),
        (F(7, 9), [11, 3, 2]),
        (F(1, 2), [F(1, 2 ** 30), 1, 2]),
        (F(1, 3), [2, F(1, 2 ** 40), 3]),
    ]
    for sm, rawmass in fixtures:
        qm = 1 - sm
        mass = list(map(F, rawmass))
        aa, bb, cc = [v / sum(mass) for v in mass]
        anchor = cc * qm / (aa * sm)

        def diag(w):
            return w * (qm * (aa + bb) + aa * sm * w) / (cc * qm + sm * (bb + cc) * w)

        assert diag(anchor) == qm / sm
        pairs = [(xx, yy) for xx in [F(1, 7), F(1), F(13, 3)]
                 for yy in [F(1, 5), F(1), F(17, 2)]]
        pairs += [(F(1, 3), F(1, 3)), (F(7), F(7)),
                  (F(2), F(4) / anchor), (anchor, anchor)]
        for xx, yy in pairs:
            lxx, lyy = qm + sm * xx, qm + sm * yy
            hh = qm * yy + sm * xx ** 2
            dd = cc * yy * lxx ** 2 + bb * sm * xx ** 2 * lyy
            lam = yy * lxx ** 2 * (cc * hh + bb * sm * xx ** 2) / (dd * hh)
            deficit = bb * sm ** 2 * qm * xx ** 2 * (xx - yy) ** 2 / (dd * hh)
            actual = (aa + bb * qm * lyy / lxx ** 2) / (cc * yy / xx ** 2 + bb * sm * lyy / lxx ** 2)
            reflection = xx ** 2 / yy
            assert 0 < lam <= 1 and 1 - lam == deficit
            assert actual == lam * diag(reflection) + (1 - lam) * qm / sm
            assert min(diag(reflection), qm / sm) <= actual <= max(diag(reflection), qm / sm)
            if xx == yy:
                assert lam == 1 and actual == diag(xx)
                counts["diagonal_guards"] += 1
            else:
                assert lam < 1
                counts["strict_mixtures"] += 1
            if reflection == anchor:
                assert actual == qm / sm
                counts["anchor_guards"] += 1
            elif reflection < anchor:
                assert actual > diag(reflection) if xx != yy else actual == diag(reflection)
                counts["both_threshold_sides"][0] += 1
            else:
                assert actual < diag(reflection) if xx != yy else actual == diag(reflection)
                counts["both_threshold_sides"][1] += 1
            # Raw original positive two-row K, fixed c and rho. The
            # reference x=xx-1 can be signed; its column factors remain
            # positive and its actual output row factors are positive.
            low, high, rr = F(1, 4), F(9), F(3, 2)
            beta = [F(0), sm, F(1)]
            kvals = [low + (high - low) * v for v in beta]
            current = [F(1), lxx, xx]
            lag = [F(1), lyy, yy]
            extra = [m * u / v ** 2 for m, u, v in zip([aa, bb, cc], lag, current)]
            rawratio = rr * sum(extra) / sum(k * v for k, v in zip(kvals, extra))
            endpoint = (1 + high * rawratio) / (1 + low * rawratio)
            predicted = ((low + high * rr) * actual + high * (1 + rr)) / (low * (1 + rr) * actual + high + low * rr)
            assert endpoint == predicted > 0
            counts["same_physical_output_controls"] += 1
            counts["state_pairs"] += 1
        counts["models"] += 1
    assert min(counts["both_threshold_sides"]) > 0
    root = Path(__file__).resolve().parents[3]
    paths = [Path(__file__).resolve(), root / "proofs/2x3/effective_reflection_anchor/PROOF.md"]
    result = {
        "status": "PASS exact three-class reflection-anchor controls",
        "author": "agent2", "started_utc": start,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "universal_symbolic_identities": list(ids), "counts": counts,
        "source_hashes": {str(p.relative_to(root)): hashlib.sha256(p.read_bytes()).hexdigest() for p in paths},
        "arithmetic": "Exact symbolic rational identities and unbounded Fraction positive factors; no approximate inverse, root or logarithm",
        "sympy_version": S.__version__, "solver_calls": 0,
        "compiler_calls": 0, "quadrature_calls": 0,
        "scope": "Three-class fixed-anchor and actual SAME-kernel output identities. No global branch budget, energy descent, convergence, period or query assertion.",
    }
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
