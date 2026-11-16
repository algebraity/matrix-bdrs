#!/usr/bin/env python3
"""Independent exact posterior-based reconstruction of the shooting model.

No exporter/search/checker imports. Column weights are reconstructed from
row posterior masses r_i*p_ij rather than the exporter's raw gradients.
This audits the model and the hypotheses of the generic derivative bound;
it does not prove a shooting root or a concrete Lean literal binding.
"""
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
OUT = ROOT / "results/12x5/compact_state_six_cycle"


def main():
    sys.set_int_max_str_digits(0)
    started = datetime.now(timezone.utc).isoformat()
    packet_path = OUT / "shooting_packet.json"
    source_path = OUT / "interval_certificate.json"
    raw = packet_path.read_bytes()
    data, source = json.loads(raw), json.loads(source_path.read_bytes())
    assert data["shape"] == [12, 5] and data["period"] == 6 and data["unknowns"] == 24
    assert data["source_state_certificate_sha256"] == hashlib.sha256(source_path.read_bytes()).hexdigest()
    for key in ("kernel", "row_marginals", "column_marginals"):
        assert data[key] == source[key]
    K = [list(map(Q, row)) for row in data["kernel"]]
    r, c = list(map(Q, data["row_marginals"])), list(map(Q, data["column_marginals"]))
    phases = [list(map(Q, row)) for row in data["phase_centers"]]
    assert len(K) == len(r) == 12 and all(len(row) == 5 and min(row) > 0 for row in K)
    assert min(r) > 0 and sum(r) == 1 and c == [Q(1, 5)] * 5
    assert len(phases) == 6 and all(len(row) == 5 and min(row) > 0 and row[-1] == 1 for row in phases)
    scale = data["dyadic_scale"]
    assert scale == 2 ** 64
    eps, defect = Q(data["posterior_error_upper"]), Q(data["center_defect_upper"])
    assert eps == Q(1, 2 * scale) and defect == Q(1, 10 ** 38)
    p_count = w_count = a_count = 0
    largest_defect = Q(0)
    for t in range(6):
        z = [phases[t][j] ** 2 / phases[(t - 1) % 6][j] for j in range(5)]
        row_mass = [[K[i][j] * z[j] for j in range(5)] for i in range(12)]
        p = [[x / sum(row) for x in row] for row in row_mass]
        H = [sum(r[i] * p[i][j] for i in range(12)) for j in range(5)]
        w = [[r[i] * p[i][j] / H[j] for j in range(5)] for i in range(12)]
        A = [(c[j] / c[-1]) * H[-1] * z[j] /
             (H[j] * z[-1] * phases[(t + 1) % 6][j]) for j in range(4)]
        assert all(sum(row) == 1 and min(row) > 0 for row in p)
        assert all(sum(w[i][j] for i in range(12)) == 1 for j in range(5))
        assert all(0 < x <= 2 for x in A)
        for i in range(12):
            for j in range(5):
                assert p[i][j] == Q(data["row_posteriors"][t][i][j])
                assert w[i][j] == Q(data["column_posteriors"][t][i][j])
                pi = data["dyadic_row_posterior_numerators"][t][i][j]
                wi = data["dyadic_column_posterior_numerators"][t][i][j]
                assert isinstance(pi, int) and isinstance(wi, int)
                assert 0 <= pi <= scale and 0 <= wi <= scale
                assert abs(p[i][j] - Q(pi, scale)) <= eps
                assert abs(w[i][j] - Q(wi, scale)) <= eps
                p_count += 1
                w_count += 1
        for j, Aij in enumerate(A):
            assert Aij == Q(data["one_step_center_ratios"][t][j])
            assert abs(Aij - 1) < defect
            largest_defect = max(largest_defect, abs(Aij - 1))
            a_count += 1
    assert largest_defect == Q(data["actual_max_center_defect"])
    radius = Q(data["normalized_shooting_radius"])
    assert radius == Q(1, 10 ** 20) and radius <= Q(1, 100)
    Cnums = data["dyadic_inverse_numerators"]
    assert len(Cnums) == 24 and all(len(row) == 24 and all(isinstance(x, int) for x in row) for row in Cnums)
    norm_C = max(sum(abs(Q(x, scale)) for x in row) for row in Cnums)
    assert norm_C < 83
    result = {
        "status": "PASS", "started_utc": started,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "shape": [12, 5], "period": 6, "unknowns": 24,
        "source_state_certificate_sha256": hashlib.sha256(source_path.read_bytes()).hexdigest(),
        "shooting_packet_sha256": hashlib.sha256(raw).hexdigest(),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "row_probabilities_exactly_reconstructed": p_count,
        "column_probabilities_exactly_reconstructed": w_count,
        "calibration_factors_exactly_reconstructed": a_count,
        "calibration_factors_in_zero_two": True,
        "calibration_center_defect_upper": str(defect),
        "dyadic_probability_errors_at_most": str(eps),
        "preconditioner_infinity_norm": str(norm_C),
        "preconditioner_infinity_norm_below_83": True,
        "uniform_entrywise_jacobian_variation_bound": "400*r (analytic), 8000*r (coarse formal-reuse variant), r<=1/100",
        "global_24_by_24_variation_bound": "9600*r (analytic), 192000*r (coarse variant)",
        "arithmetic": "Exact unbounded Fraction posterior formulas; no floating-point or exporter import",
        "solver": None, "solver_variables": 0, "solver_assertions": 0,
        "scope": "Exact model/calibration and generic derivative-bound hypotheses only. No preconditioner defect/root existence, literal Lean binding, old-root identity or stability transfer is asserted",
    }
    (OUT / "AGENT2_SHOOTING_DATA_AUDIT.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({k: result[k] for k in ("status", "started_utc", "stopped_utc",
          "shooting_packet_sha256", "source_state_certificate_sha256",
          "row_probabilities_exactly_reconstructed", "column_probabilities_exactly_reconstructed",
          "calibration_factors_exactly_reconstructed", "preconditioner_infinity_norm_below_83", "checker_sha256")}))


if __name__ == "__main__":
    main()
