#!/usr/bin/env python3
"""Exact fixed controls after the complete arc-speed transport proof.

Only positive rational sums and squared rates are compared. There is
no inverse/root solve, logarithm approximation, trajectory search,
quadrature, solver or production import.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path


def variance(c, p):
    mean = sum(w * v for w, v in zip(c, p))
    result = sum(w * v * v for w, v in zip(c, p)) - mean * mean
    pairs = sum(c[i] * c[j] * (p[i] - p[j]) ** 2
                for i in range(len(c)) for j in range(i + 1, len(c)))
    assert result == pairs
    return result


def fixed_rho(k, c, star):
    return star * sum(w * a / (1 + a * star) for w, a in zip(c, k)) / sum(w / (1 + a * star) for w, a in zip(c, k))


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--output", type=Path, required=True)
    args = ap.parse_args()
    assert not args.output.exists()
    start = datetime.now(timezone.utc).isoformat()
    fixtures = []
    for gamma in map(F, [2, 17, 2 ** 40]):
        lo = F(1, 3)
        beta = list(map(F, [0, F(1, 7), F(1, 2), F(5, 6), 1]))
        k = [lo * (1 + (gamma - 1) * v) for v in beta]
        mass = 1 / (2 * gamma)
        c = [(1 - mass) / 2, mass / 6, mass / 3, mass / 2, (1 - mass) / 2]
        for rho in map(F, [F(1, 9), 1, 37]):
            fixtures.append(("endpoint", k, c, rho, None))
    for gamma in map(F, [2, 97]):
        lo = F(2)
        k = [lo * (1 + (gamma - 1) * v) for v in map(F, [0, F(1, 11), F(4, 5), 1])]
        mass = 1 / (100 * gamma)
        c = [(1 - mass) / 7, mass / 3, 2 * mass / 3, 6 * (1 - mass) / 7]
        fixtures.append(("endpoint", k, c, F(5, 2), None))
    for gamma in map(F, [2, 99, 2 ** 80]):
        fixtures.append(("two_class", [F(1), gamma], [F(1, 13), F(12, 13)], F(3), None))
    for mm in map(F, [2, 10, 2 ** 20]):
        for eta in map(F, [F(1, 4), 7]):
            k = [1 / mm, F(1), mm]
            c = [1 / (2 + eta), eta / (2 + eta), 1 / (2 + eta)]
            for sign in [-1, 1]:
                star = 1 + sign / (100 * mm * mm)
                fixtures.append(("off_anchor", k, c, fixed_rho(k, c, star), star))
    for k, c in [([F(1, 4), F(19, 6), F(9)], [F(1, 10), F(7, 10), F(1, 5)]),
                 ([F(1), F(3), F(25)], [F(1, 4), F(1, 2), F(1, 4)]),
                 ([F(1, 2), F(7, 2), F(19, 2)], [F(1, 8), F(5, 8), F(1, 4)])]:
        lo, mid, hi = k
        s = (mid - lo) / (hi - lo)
        anchor = c[-1] * (1 - s) / (c[0] * s)
        aligned = (anchor - 1) / (hi - lo * anchor)
        assert aligned > 0
        for sign in [-1, 1]:
            star = aligned * (1 + sign * lo / (100 * hi))
            fixtures.append(("off_anchor", k, c, fixed_rho(k, c, star), star))
    counts = {"models": 0, "endpoint_models": 0, "two_class_guards": 0,
              "genuine_off_anchor_models": 0, "global_input_controls": 0,
              "variance_bounds": 0, "speed_transport_bounds": 0,
              "squared_arc_derivative_bounds": 0,
              "output_localization_controls": 0, "speed_increase_controls": 0,
              "zero_root_solves": 0}
    parameters = []
    for label, k, c, rho, star in fixtures:
        assert sum(c) == 1 and min(k + c + [rho]) > 0
        lo, hi = min(k), max(k)
        beta = [(a - lo) / (hi - lo) for a in k]
        A = sum(w for w, b in zip(c, beta) if b == 0)
        C = sum(w for w, b in zip(c, beta) if b == 1)
        B = 1 - A - C
        cap = 1 - lo / hi
        upper = A * C + B * max(A, C) + B * B / 4
        Xstar = anchor = None
        samples = list(map(F, [F(1, 97), F(1, 2), 1, 2, 11, 2 ** 30]))
        if label == "off_anchor":
            assert len(k) == 3 and star is not None
            s = beta[1]
            anchor = C * (1 - s) / (A * s)
            Xstar = (1 + hi * star) / (1 + lo * star)
            assert Xstar != anchor
            pstar = s * Xstar / (1 - s + s * Xstar)
            ratio2 = 1 + B * (A + C) ** 2 / (A * C) * (pstar - C / (A + C)) ** 2
            assert sum(w * a * star / (1 + a * star) for w, a in zip(c, k)) == rho / (1 + rho)
            counts["genuine_off_anchor_models"] += 1
            samples += [Xstar, anchor, (Xstar + anchor) / 2, Xstar / 2, 2 * Xstar]
        else:
            ratio2 = upper / (A * C)
            if label == "endpoint":
                counts["endpoint_models"] += 1
            else:
                assert B == 0 and ratio2 == 1
                counts["two_class_guards"] += 1
        rate2 = cap * cap * ratio2
        assert 1 <= ratio2 and 0 < rate2 < 1

        def speed2(xx):
            pp = [b * xx / (1 - b + b * xx) for b in beta]
            out = variance(c, pp)
            assert A * C <= out <= min(F(1, 4), upper)
            return out

        for xx in samples:
            forms = [1 - b + b * xx for b in beta]
            pp = [b * xx / f for b, f in zip(beta, forms)]
            ordinary = [w / f for w, f in zip(c, forms)]
            W = sum(ordinary)
            Q = sum(a * w for a, w in zip(k, ordinary))
            raw = rho * W / Q
            outx = (1 + hi * raw) / (1 + lo * raw)
            v0 = sum(a * w * p for a, w, p in zip(k, ordinary, pp)) / Q
            v1 = sum(w * p for w, p in zip(ordinary, pp)) / W
            slope = (hi * raw / (1 + hi * raw) - lo * raw / (1 + lo * raw)) * (v0 - v1)
            ain, aout = speed2(xx), speed2(outx)
            assert 0 < slope <= cap
            assert aout <= ratio2 * ain
            assert slope * slope * aout <= rate2 * ain
            if Xstar is not None:
                if outx <= min(Xstar, anchor) or outx >= max(Xstar, anchor):
                    assert aout <= ain
                    counts["output_localization_controls"] += 1
                if aout > ain:
                    assert min(Xstar, anchor) < outx < max(Xstar, anchor)
                    counts["speed_increase_controls"] += 1
            counts["global_input_controls"] += 1
            counts["variance_bounds"] += 2
            counts["speed_transport_bounds"] += 1
            counts["squared_arc_derivative_bounds"] += 1
        parameters.append({"type": label, "ratios": list(map(str, k)),
                           "c": list(map(str, c)), "rho": str(rho),
                           "balanced_scalar": None if star is None else str(star),
                           "speed_ratio_bound_squared": str(ratio2),
                           "energy_factor_squared_bound": str(rate2)})
        counts["models"] += 1
    assert counts["genuine_off_anchor_models"] == 18 and counts["speed_increase_controls"] >= 18
    root = Path(__file__).resolve().parents[3]
    paths = [Path(__file__).resolve(), root / "proofs/2xn/arc_speed_transport_convergence/PROOF.md"]
    result = {"status": "PASS exact arc-speed transport sufficient-class controls",
              "author": "agent2", "started_utc": start,
              "stopped_utc": datetime.now(timezone.utc).isoformat(),
              "counts": counts, "parameters": parameters,
              "source_hashes": {str(p.relative_to(root)): hashlib.sha256(p.read_bytes()).hexdigest() for p in paths},
              "arithmetic": "Unbounded exact Fraction probabilities, variances, physical positive updates and squared real-rate bounds",
              "solver_calls": 0, "compiler_calls": 0, "quadrature_calls": 0,
              "scope": "Finite controls after the full analytic sufficient theorem. Genuine off-anchor and arbitrary-column endpoint-mass classes only; no unrestricted convergence, energy-sign experiment, period or query assertion."}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({k: v for k, v in result.items() if k != "parameters"}, indent=2))


if __name__ == "__main__":
    main()
