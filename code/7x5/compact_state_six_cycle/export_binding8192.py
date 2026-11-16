#!/usr/bin/env python3
"""Audit a fixed shooting model and export independent integer binding packets.

This NEW 8192-bit weighted-column variant preserves every frozen auditor.
No search, exporter, Lean generator or other checker is imported. Exact
physical posteriors and the complete dyadic center derivative are rebuilt.
Existing state/shooting packets are read only; output packets are immutable.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from math import lcm
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def integral(values):
    denominator = lcm(*(value.denominator for value in values))
    numerators = [int(value * denominator) for value in values]
    assert all(Q(a, denominator) == b for a, b in zip(numerators, values))
    return numerators, denominator


def immutable(path, value):
    if path.exists():
        assert json.loads(path.read_text()) == value, f"existing packet differs: {path}"
    else:
        path.write_text(json.dumps(value, indent=2) + "\n")


def main():
    sys.set_int_max_str_digits(0)
    parser = argparse.ArgumentParser()
    parser.add_argument("folder", type=Path)
    parser.add_argument("--shooting-sha", required=True)
    parser.add_argument("--state-sha", required=True)
    parser.add_argument("--norm-bound", type=int, required=True)
    args = parser.parse_args()
    norm_bound = args.norm_bound
    assert norm_bound > 0
    start = datetime.now(timezone.utc).isoformat()
    folder = args.folder.resolve()
    sp, st = folder / "shooting_packet.json", folder / "interval_certificate.json"
    assert sha(sp) == args.shooting_sha and sha(st) == args.state_sha
    data, state = json.loads(sp.read_text()), json.loads(st.read_text())
    m, n = data["shape"]
    p, d = data["period"], data["unknowns"]
    assert p >= 2 and n >= 2 and d == p * (n - 1)
    assert data["source_state_certificate_sha256"] == sha(st)
    for key in ("kernel", "row_marginals", "column_marginals"):
        assert data[key] == state[key]
    K = [list(map(Q, row)) for row in data["kernel"]]
    r, c = list(map(Q, data["row_marginals"])), list(map(Q, data["column_marginals"]))
    q = [list(map(Q, row)) for row in data["phase_centers"]]
    assert len(K) == len(r) == m and len(c) == n and len(q) == p
    assert all(len(row) == n and min(row) > 0 and sum(row) == 1 for row in K)
    assert min(r) > 0 and sum(r) == 1 and min(c) > 0 and sum(c) == 1
    assert all(len(row) == n and min(row) > 0 and row[-1] == 1 for row in q)
    L, Lp, slack, decimal = data["dyadic_scale"], 2**8192, 2**16, 10**38
    assert L == 2**64
    pi, wi, Cnum = (data[key] for key in ("dyadic_row_posterior_numerators",
                                           "dyadic_column_posterior_numerators",
                                           "dyadic_inverse_numerators"))
    kn, kd = zip(*(integral(row) for row in K))
    rn, rd = integral(r)
    cn, cd = integral(c)
    zn, zd, pn, pd, pp, hh, tn, td = [], [], [], [], [], [], [], []
    defect = Q(0)
    probability_count = 0
    for t in range(p):
        z = [q[t][j]**2 / q[(t - 1) % p][j] for j in range(n)]
        zz, dd = integral(z); zn.append(zz); zd.append(dd)
        numerators = [[kn[i][j] * zz[j] for j in range(n)] for i in range(m)]
        denominators = [sum(row) for row in numerators]
        P = [[Q(a, b) for a in row] for row, b in zip(numerators, denominators)]
        H = [sum(r[i] * P[i][j] for i in range(m)) for j in range(n)]
        W = [[r[i] * P[i][j] / H[j] for j in range(n)] for i in range(m)]
        prefactors = [(c[j] / c[-1]) * z[j] / z[-1] / q[(t + 1) % p][j] for j in range(n - 1)]
        A = [prefactors[j] * H[-1] / H[j] for j in range(n - 1)]
        assert P == [list(map(Q, row)) for row in data["row_posteriors"][t]]
        assert W == [list(map(Q, row)) for row in data["column_posteriors"][t]]
        assert A == list(map(Q, data["one_step_center_ratios"][t]))
        assert all(min(row) > 0 and sum(row) == 1 for row in P)
        assert all(sum(W[i][j] for i in range(m)) == 1 for j in range(n))
        assert all(0 < a <= 2 for a in A)
        defect = max(defect, max(abs(a - 1) for a in A))
        p512 = [[(2 * Lp * a + b) // (2 * b) for a in row]
                for row, b in zip(numerators, denominators)]
        hhat = [sum(rn[i] * p512[i][j] for i in range(m)) for j in range(n)]
        assert min(hhat) > rd
        for i in range(m):
            for j in range(n):
                assert 1 <= p512[i][j] <= Lp
                assert 2 * abs(Lp * numerators[i][j] - p512[i][j] * denominators[i]) <= denominators[i]
                assert 0 <= pi[t][i][j] <= L and 0 <= wi[t][i][j] <= L
                assert abs(P[i][j] - Q(pi[t][i][j], L)) <= Q(1, 2 * L)
                assert abs(W[i][j] - Q(wi[t][i][j], L)) <= Q(1, 2 * L)
                assert L * (p512[i][j] - 1) >= Lp * (pi[t][i][j] - slack)
                assert L * (p512[i][j] + 1) <= Lp * (pi[t][i][j] + slack)
                assert L * rn[i] * (p512[i][j] - 1) >= (wi[t][i][j] - slack) * (hhat[j] + rd)
                assert L * rn[i] * (p512[i][j] + 1) <= (wi[t][i][j] + slack) * (hhat[j] - rd)
                probability_count += 2
        tnum, tden = [x.numerator for x in prefactors], [x.denominator for x in prefactors]
        for j in range(n - 1):
            assert tnum[j] * (hhat[-1] - rd) * decimal >= tden[j] * (hhat[j] + rd) * (decimal - 1)
            assert tnum[j] * (hhat[-1] + rd) * decimal <= tden[j] * (hhat[j] - rd) * (decimal + 1)
        pn.append(numerators); pd.append(denominators); pp.append(p512); hh.append(hhat)
        tn.append(tnum); td.append(tden)
    assert defect == Q(data["actual_max_center_defect"]) and defect < Q(1, decimal)

    J = [[0] * d for _ in range(d)]
    for t in range(p):
        for j in range(n - 1):
            o = (n - 1) * t + j
            for h in range(n - 1):
                value = sum((wi[t][i][j] - wi[t][i][-1]) * pi[t][i][h] for i in range(m))
                J[o][(n - 1) * t + h] += 2 * value
                J[o][(n - 1) * ((t - 1) % p) + h] -= value
                J[o][(n - 1) * ((t + 1) % p) + h] -= int(h == j) * L**2
    assert len(Cnum) == d and all(len(row) == d for row in Cnum)
    E = [[int(i == h) * L**3 - sum(Cnum[i][a] * J[a][h] for a in range(d))
          for h in range(d)] for i in range(d)]
    cnorm = max(Q(sum(map(abs, row)), L) for row in Cnum)
    enorm = max(Q(sum(map(abs, row)), L**3) for row in E)
    assert cnorm < norm_bound and enorm < Q(1, 10**6)
    epsilon = Q(1, 2**48)
    entry_error = 4 * Q(1, decimal) + 2 * m * (2 + 2 * n) * epsilon
    assert entry_error < Q(1, 10**10)
    radius, eta = Q(1, 10**20), Q(1, 10**30)
    assert Q(data["normalized_shooting_radius"]) == radius
    contraction = Q(1, 10**6) + norm_bound * d * (Q(1, 10**10) + 8000 * radius)
    assert contraction < Q(1, 2) and norm_bound * Q(1, decimal) < eta
    assert eta + contraction * radius < radius
    pairs = []
    for a in range(p):
        for b in range(a):
            coordinates = [j for j in range(n - 1) if
                q[a][j] * (1 - radius) > q[b][j] * (1 + radius) or
                q[b][j] * (1 - radius) > q[a][j] * (1 + radius)]
            assert coordinates
            pairs.append([a, b, coordinates[0]])
    common = {"shape": [m, n], "period": p, "shooting_packet_sha256": sha(sp), "state_packet_sha256": sha(st)}
    center = {**common, "schema": "independent-dyadic-shooting-center-v1", "unknowns": d,
              "preconditioner_scale": L, "jacobian_scale": L**2, "defect_scale": L**3,
              "preconditioner_numerators": Cnum, "jacobian_numerators": J, "defect_numerators": E,
              "actual_preconditioner_infinity_norm": str(cnorm), "actual_approximate_jacobian_error": str(enorm),
              "actual_center_jacobian_entry_error_upper": str(entry_error),
              "norm_bound": str(norm_bound), "approximate_jacobian_error_bound": "1/1000000",
              "actual_center_jacobian_entry_error_bound": "1/10000000000",
              "center_displacement_bound": str(eta), "normalized_radius": str(radius),
              "jacobian_entry_variation_constant": 8000, "contraction_upper_from_loose_bounds": str(contraction),
              "strict_self_map": True, "all_phase_pairs_separated_on_full_shooting_cube": pairs,
              "scope": "Exact independent center calibration; concrete Lean root and old-state root identity separate"}
    rounding = {**common, "schema": "weighted-P8192-H-interval-v1",
        "row_kernel_numerators": list(kn), "row_kernel_denominators": list(kd),
        "row_probability_numerators": rn, "row_probability_denominator": rd,
        "column_probability_numerators": cn, "column_probability_denominator": cd,
        "phase_center_numerators": [[x.numerator for x in row] for row in q],
        "phase_center_denominators": [[x.denominator for x in row] for row in q],
        "phase_input_numerators": zn, "phase_input_denominators": zd,
        "posterior_exact_numerators": pn, "posterior_exact_denominators": pd,
        "posterior_512_scale": Lp, "posterior_512_numerators": pp,
        "posterior_rounding_bits": 8192, "posterior_rounding_mode": "nearest",
        "row_mass_times_posterior_512_column_sums": hh,
        "center_ratio_prefactor_numerators": tn, "center_ratio_prefactor_denominators": td,
        "posterior_64_scale": L, "posterior_64_error_integer_slack": slack,
        "posterior_64_row_numerators": pi, "posterior_64_column_numerators": wi,
        "coarse_posterior_error_bound": str(epsilon), "center_ratio_defect_denominator": decimal,
        "coarse_center_jacobian_entry_error_upper": str(entry_error),
        "all_probability_64_bounds_from_512_H": True,
        "all_center_ratios_in_one_plus_minus_1e38_from_H": True,
        "scope": "Exact weighted integer P/H enclosures at8192bits; legacy p512 field names only, original shooting/state and old auditors unchanged"}
    cp, rp = folder / "AGENT4_DYADIC_CENTER_PACKET.json", folder / "AGENT4_ROUNDING512_PACKET.json"
    immutable(cp, center); immutable(rp, rounding)
    result = {**common, "status": "PASS", "started_utc": start,
        "stopped_utc": datetime.now(timezone.utc).isoformat(), "checker_sha256": sha(Path(__file__)),
        "unknowns": d, "probability_entries_checked": probability_count,
        "exact_center_ratios_checked": p * (n - 1), "center_matrix_entries_checked": d * d,
        "preconditioner_infinity_norm_below": str(norm_bound), "actual_preconditioner_infinity_norm": str(cnorm),
        "approximate_jacobian_error_below": "1/1000000", "coarse_entry_error_below": "1/10000000000",
        "strict_self_map": True, "contraction_upper_from_loose_bounds": str(contraction),
        "phase_pairs_separated": len(pairs), "rounding_packet_sha256": sha(rp), "center_packet_sha256": sha(cp),
        "solver": None, "solver_variables": 0, "solver_assertions": 0,
        "arithmetic": "Unbounded exact integers and Fractions; no production/exporter imports"}
    (folder / "AGENT4_SHOOTING_PACKET_REPLAY.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result))


if __name__ == "__main__":
    main()
