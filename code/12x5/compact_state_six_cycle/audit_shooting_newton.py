#!/usr/bin/env python3
"""Independent integer dyadic-center and rational Newton margin replay.

The exact physical p/w/A identities and posterior errors have their own
standalone audit. This source reconstructs every approximate Jacobian
entry and I-CJ integer entry without importing that audit or the exporter.
"""
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
OUT = ROOT / "results/12x5/compact_state_six_cycle"


def main():
    started = datetime.now(timezone.utc).isoformat()
    path = OUT / "shooting_packet.json"
    raw = path.read_bytes()
    data = json.loads(raw)
    assert data["shape"] == [12, 5] and data["period"] == 6 and data["unknowns"] == 24
    L = data["dyadic_scale"]
    assert L == 2 ** 64
    p, w = data["dyadic_row_posterior_numerators"], data["dyadic_column_posterior_numerators"]
    C = data["dyadic_inverse_numerators"]
    assert len(p) == len(w) == 6
    assert all(len(row) == 12 for row in p + w)
    assert all(len(row) == 5 and all(isinstance(x, int) and 0 <= x <= L for x in row)
               for phase in p + w for row in phase)
    assert len(C) == 24 and all(len(row) == 24 and all(isinstance(x, int) for x in row) for row in C)
    J = [[0] * 24 for _ in range(24)]
    for t in range(6):
        for j in range(4):
            row = 4 * t + j
            for h in range(4):
                dot = sum((w[t][i][j] - w[t][i][4]) * p[t][i][h] for i in range(12))
                J[row][4 * t + h] += 2 * dot
                J[row][4 * ((t + 5) % 6) + h] -= dot
            J[row][4 * ((t + 1) % 6) + j] -= L ** 2
    E = [[(L ** 3 if i == j else 0) - sum(C[i][k] * J[k][j] for k in range(24))
          for j in range(24)] for i in range(24)]
    norm_C = Q(max(sum(abs(x) for x in row) for row in C), L)
    norm_E = Q(max(sum(abs(x) for x in row) for row in E), L ** 3)
    delta, eps, radius = Q(1, 10 ** 38), Q(1, 2 * L), Q(1, 10 ** 20)
    assert Q(data["center_defect_upper"]) == delta
    assert Q(data["posterior_error_upper"]) == eps
    assert Q(data["normalized_shooting_radius"]) == radius
    N0, S0, e0, eta, B = Q(128), Q(1, 10 ** 6), Q(1, 10 ** 10), Q(1, 10 ** 30), Q(8000)
    exact_center_error_bound = 12 * delta + 432 * eps
    assert norm_C < 83 <= N0 and norm_E < Q(1, 10 ** 14) < S0
    assert exact_center_error_bound < e0 and N0 * delta < eta
    assert radius <= Q(1, 100)
    kappa = S0 + N0 * (e0 + B * 24 * radius)
    assert kappa < Q(1, 2) and eta + kappa * radius < radius
    result = {
        "status": "PASS", "started_utc": started,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "shooting_packet_sha256": hashlib.sha256(raw).hexdigest(),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "shape": [12, 5], "period": 6, "unknowns": 24,
        "dyadic_scale": L, "exact_C_infinity_norm": str(norm_C),
        "exact_I_minus_C_Jhat_infinity_norm": str(norm_E),
        "all_Jhat_and_E_integer_entries_reconstructed": True,
        "N0": str(N0), "S0": str(S0), "center_error_bound": str(exact_center_error_bound),
        "e0_upper": str(e0), "center_displacement_upper": str(eta),
        "entry_variation_constant": str(B), "radius": str(radius),
        "contraction_upper": str(kappa), "strict_self_map": True,
        "arithmetic": "Unbounded integer matrices and exact Fraction inequalities",
        "solver": None, "solver_variables": 0, "solver_assertions": 0,
        "scope": "Exact finite Newton margins; concrete existence follows by combining the separately audited probability model/error bounds and generic analytic contraction theorem. No interval library or numerical inverse premise",
    }
    (OUT / "AGENT2_SHOOTING_NEWTON_AUDIT.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({k: result[k] for k in ("status", "started_utc", "stopped_utc",
          "shooting_packet_sha256", "checker_sha256", "exact_C_infinity_norm",
          "exact_I_minus_C_Jhat_infinity_norm", "contraction_upper", "strict_self_map")}))


if __name__ == "__main__":
    main()
