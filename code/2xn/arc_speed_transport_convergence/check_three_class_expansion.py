#!/usr/bin/env python3
"""ONE exact epsilon=1/16 diagonal-arc expansion control, after its proof.

This is a rational derivative/curvature guard, not an energy test,
orbit search, feasibility query or divergence example.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path


def moments(k, c, x):
    pvalues = [a * x / (1 + a * x) for a in k]
    p = sum(w * v for w, v in zip(c, pvalues))
    variance = sum(w * v * v for w, v in zip(c, pvalues)) - p * p
    pairs = sum(c[i] * c[j] * (pvalues[i] - pvalues[j]) ** 2
                for i in range(3) for j in range(i + 1, 3))
    assert variance == pairs > 0
    q = sum(w * a / (1 + a * x) for w, a in zip(c, k))
    ww = sum(w / (1 + a * x) for w, a in zip(c, k))
    gg = sum(w * (a / (1 + a * x)) ** 2 for w, a in zip(c, k)) - q * q
    assert p == x * q and ww == 1 - p and variance == x * x * gg
    return pvalues, p, variance, q, ww, gg


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--output", type=Path, required=True)
    args = ap.parse_args()
    assert not args.output.exists()
    start = datetime.now(timezone.utc).isoformat()
    e = F(1, 16)
    k = [e * e, F(1), 1 / (e * e)]
    c = [e, (1 - e) / 2, (1 - e) / 2]
    x, z = 1 / (e * e), e
    pp, p, vx, qx, wx, gx = moments(k, c, x)
    pz_values, pz, vz, qz, wz, gz = moments(k, c, z)
    rho = z * qx / wx
    assert rho == p / (4096 * (1 - p)) > 0
    assert pp == [F(1, 2), F(256, 257), F(65536, 65537)]
    assert pz_values == [F(1, 4097), F(1, 17), F(16, 17)]
    assert rho * wx / qx == z
    # Independently differentiate the two raw positive finite sums.
    wp = -sum(w * a / (1 + a * x) ** 2 for w, a in zip(c, k))
    qp = -sum(w * a * a / (1 + a * x) ** 2 for w, a in zip(c, k))
    raw_derivative = rho * (wp * qx - wx * qp) / qx ** 2
    assert raw_derivative == rho * gx / qx ** 2 > 0
    arc_squared = raw_derivative ** 2 * gz / gx
    assert arc_squared == vx * vz / (p * p * (1 - p) ** 2)
    assert pp[1] > F(63, 64) and pp[2] > F(63, 64)
    assert vx > F(14415, 1048576) > F(1, 75)
    assert vz >= F(50625, 295936) > F(1, 6)
    assert F(1, 257) + F(1, 65537) < F(257, 65536) < F(1, 250)
    assert 0 < 1 - p < F(53, 1600) < F(1, 30)
    assert 0 < p * p * (1 - p) ** 2 < F(1, 900)
    assert arc_squared > 2
    assert rho * wz / qz < z
    ss = (k[1] - k[0]) / (k[2] - k[0])
    assert ss == F(1, 257)
    anchor_x = c[-1] * (1 - ss) / (c[0] * ss)
    assert anchor_x == 1920
    raw_anchor = (anchor_x - 1) / (k[-1] - k[0] * anchor_x)
    assert raw_anchor == F(3838, 497) > z
    assert rho / k[-1] < z < rho / k[0]
    root = Path(__file__).resolve().parents[3]
    paths = [Path(__file__).resolve(), root / "proofs/2xn/arc_speed_transport_convergence/THREE_CLASS_EXPANSION.md"]
    result = {"status": "PASS ONE exact positive three-class diagonal-arc expansion control",
              "author": "agent2", "started_utc": start,
              "stopped_utc": datetime.now(timezone.utc).isoformat(),
              "epsilon": str(e), "ratios": list(map(str, k)), "c": list(map(str, c)),
              "rho": str(rho), "input": str(x), "ordinary_output": str(z),
              "arc_derivative_squared": str(arc_squared),
              "proved_lower_bound": "2", "physical_arc_minimum": str(raw_anchor),
              "source_hashes": {str(p.relative_to(root)): hashlib.sha256(p.read_bytes()).hexdigest() for p in paths},
              "arithmetic": "Unbounded exact Fraction positive moments and independently differentiated raw quotient; no square roots approximated",
              "solver_calls": 0, "compiler_calls": 0, "quadrature_calls": 0,
              "parameter_trials": 1,
              "scope": "Confirms nonconvex extended implicit potential for a genuine3class physical model. No actual pair-image membership, energy increase, periodic orbit, failure of convergence or unrestricted claim."}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
