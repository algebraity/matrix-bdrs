#!/usr/bin/env python3
"""Exact shooting-table binding and dyadic integer Newton calibration.

No exporter, search or other auditor is imported. Actual center tables
are reconstructed from the fixed rational physical model. The approximate
Jacobian sets A=1; its exact error is bounded analytically.
"""
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
FOLDER = ROOT / "results/12x5/compact_state_six_cycle"


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    sys.set_int_max_str_digits(0)
    started = datetime.now(timezone.utc).isoformat()
    path = FOLDER / "shooting_packet.json"
    assert sha(path) == "00013dacbd69627f06f1ab8dabdd221cded2c49c228fd7141ca691a4513fc50e"
    data = json.loads(path.read_text())
    source = FOLDER / "interval_certificate.json"
    state_packet = json.loads(source.read_text())
    assert sha(source) == data["source_state_certificate_sha256"] == "a9829ab021a72d1dd700498fe79c0276e535ada54d2f61cb517996c88d270061"
    assert data["shape"] == [12, 5] and data["period"] == 6 and data["unknowns"] == 24
    for key in ("kernel", "row_marginals", "column_marginals"):
        assert data[key] == state_packet[key]
    K = [list(map(Q, row)) for row in data["kernel"]]
    r, c = list(map(Q, data["row_marginals"])), list(map(Q, data["column_marginals"]))
    centers = [list(map(Q, row)) for row in data["phase_centers"]]
    assert all(min(row) > 0 and row[-1] == 1 and len(row) == 5 for row in centers)
    assert min(r) > 0 and sum(r) == 1 and c == [Q(1, 5)] * 5
    assert all(min(row) > 0 and len(row) == 5 for row in K)
    P, W, A = [], [], []
    for t in range(6):
        z = [centers[t][j]**2 / centers[(t - 1) % 6][j] for j in range(5)]
        row_den = [sum(K[i][j] * z[j] for j in range(5)) for i in range(12)]
        grad = [sum(r[i] * K[i][j] / row_den[i] for i in range(12)) for j in range(5)]
        pp = [[K[i][j] * z[j] / row_den[i] for j in range(5)] for i in range(12)]
        ww = [[r[i] * K[i][j] / row_den[i] / grad[j] for j in range(5)] for i in range(12)]
        aa = [(c[j] / c[-1]) * grad[-1] / grad[j] / centers[(t + 1) % 6][j] for j in range(4)]
        assert pp == [list(map(Q, row)) for row in data["row_posteriors"][t]]
        assert ww == [list(map(Q, row)) for row in data["column_posteriors"][t]]
        assert aa == list(map(Q, data["one_step_center_ratios"][t]))
        assert all(min(row) > 0 and sum(row) == 1 for row in pp)
        assert all(sum(ww[i][j] for i in range(12)) == 1 for j in range(5))
        assert all(0 < value <= 2 for value in aa)
        P.append(pp); W.append(ww); A.append(aa)
    L = data["dyadic_scale"]
    assert L == 2**64
    epsilon, delta, radius = Q(1, 2 * L), Q(1, 10**38), Q(1, 10**20)
    pi, wi = data["dyadic_row_posterior_numerators"], data["dyadic_column_posterior_numerators"]
    for tables, integers in ((P, pi), (W, wi)):
        for phase, phase_int in zip(tables, integers):
            for row, row_int in zip(phase, phase_int):
                assert len(row) == len(row_int) == 5
                for value, integer in zip(row, row_int):
                    assert isinstance(integer, int) and 0 <= integer <= L
                    assert abs(value - Q(integer, L)) <= epsilon
    defect = max(abs(a - 1) for row in A for a in row)
    assert defect == Q(data["actual_max_center_defect"]) and defect < delta
    assert Q(data["normalized_shooting_radius"]) == radius
    Jnum = [[0] * 24 for _ in range(24)]
    for t in range(6):
        for j in range(4):
            row = 4 * t + j
            for h in range(4):
                difference = sum((wi[t][i][j] - wi[t][i][4]) * pi[t][i][h] for i in range(12))
                Jnum[row][4 * t + h] += 2 * difference
                Jnum[row][4 * ((t - 1) % 6) + h] -= difference
                Jnum[row][4 * ((t + 1) % 6) + h] -= int(j == h) * L**2
    Cnum = data["dyadic_inverse_numerators"]
    assert len(Cnum) == 24 and all(len(row) == 24 and all(isinstance(x, int) for x in row) for row in Cnum)
    Enum = [[int(i == h) * L**3 - sum(Cnum[i][j] * Jnum[j][h] for j in range(24))
             for h in range(24)] for i in range(24)]
    Cnorm = max(Q(sum(abs(x) for x in row), L) for row in Cnum)
    residual_norm = max(Q(sum(abs(x) for x in row), L**3) for row in Enum)
    posterior_jacobian_error = 12 * delta + 432 * epsilon
    assert Cnorm < 83 < 128 and residual_norm < Q(1, 10**14) < Q(1, 10**6)
    assert posterior_jacobian_error < Q(1, 10**10)
    Bc, S0, e0, eta = Q(128), Q(1, 10**6), Q(1, 10**10), Q(1, 10**30)
    assert Bc * delta < eta
    contraction = S0 + Bc * (e0 + 8000 * 24 * radius)
    assert contraction < Q(1, 2) and eta + contraction * radius < radius
    phase_pairs = []
    for a in range(6):
        for b in range(a):
            j = next((j for j in range(4) if centers[a][j] * (1 - radius) > centers[b][j] * (1 + radius)
                      or centers[b][j] * (1 - radius) > centers[a][j] * (1 + radius)), None)
            assert j is not None
            phase_pairs.append([a, b, j])
    output = {"schema": "compact5-independent-dyadic-center-v1", "status": "PASS",
              "started_utc": started, "stopped_utc": datetime.now(timezone.utc).isoformat(),
              "shape": [12, 5], "period": 6, "unknowns": 24,
              "shooting_packet_sha256": sha(path), "state_packet_sha256": sha(source),
              "checker_sha256": sha(Path(__file__)), "probability_entries_checked": 720,
              "exact_center_ratios_checked": 24, "all_probability_normalizations_exact": True,
              "preconditioner_scale": L, "jacobian_scale": L**2, "defect_scale": L**3,
              "preconditioner_numerators": Cnum, "jacobian_numerators": Jnum, "defect_numerators": Enum,
              "actual_preconditioner_infinity_norm": str(Cnorm), "actual_approximate_jacobian_error": str(residual_norm),
              "actual_center_to_dyadic_error_upper": str(posterior_jacobian_error),
              "norm_bound": str(Bc), "approximate_jacobian_error_bound": str(S0),
              "actual_center_jacobian_error_bound": str(e0), "center_displacement_bound": str(eta),
              "normalized_radius": str(radius), "jacobian_entry_variation_constant": 8000,
              "contraction_upper_from_loose_bounds": str(contraction), "strict_self_map": True,
              "all_phase_pairs_separated_on_full_shooting_cube": phase_pairs,
              "solver": None, "solver_variables": 0, "solver_assertions": 0,
              "arithmetic": "Unbounded exact Fraction model association and integer dyadic Jacobian products",
              "scope": "Exact finite calibration for generic analytic Newton proof; concrete full Lean root binding and original realization are separate; no inverse or older-root identity presumed"}
    (FOLDER / "AGENT4_DYADIC_CENTER_PACKET.json").write_text(json.dumps(output, indent=2) + "\n")
    print(json.dumps({k: output[k] for k in ("status", "started_utc", "stopped_utc", "unknowns", "probability_entries_checked", "exact_center_ratios_checked", "actual_preconditioner_infinity_norm", "actual_approximate_jacobian_error", "strict_self_map")}))


if __name__ == "__main__":
    main()
