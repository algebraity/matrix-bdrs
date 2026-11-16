#!/usr/bin/env python3
"""Exact small-integer posterior bounds for the compact shooting model.

P512 and H bounds replace huge exact gradient denominators. Existing
packets are read only. --write freezes a new deterministic packet;
the default reconstructs every integer and checks that packet.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
from math import lcm
import hashlib
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
FOLDER = ROOT / "results/12x5/compact_state_six_cycle"
DEST = FOLDER / "AGENT4_ROUNDING512_PACKET.json"


def integers(values):
    denominator = lcm(*(x.denominator for x in values))
    numerators = [int(x * denominator) for x in values]
    assert all(Q(a, denominator) == x for a, x in zip(numerators, values))
    return numerators, denominator


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def build():
    path = FOLDER / "shooting_packet.json"
    assert sha(path) == "00013dacbd69627f06f1ab8dabdd221cded2c49c228fd7141ca691a4513fc50e"
    data = json.loads(path.read_text())
    K = [list(map(Q, row)) for row in data["kernel"]]
    r, c = list(map(Q, data["row_marginals"])), list(map(Q, data["column_marginals"]))
    phases = [list(map(Q, row)) for row in data["phase_centers"]]
    assert len(K) == len(r) == 12 and len(phases) == 6
    assert all(min(row) > 0 and sum(row) == 1 for row in K)
    assert min(r) > 0 and sum(r) == 1 and c == [Q(1, 5)] * 5
    assert all(len(row) == 5 and min(row) > 0 and row[-1] == 1 for row in phases)
    Knum, Kden = zip(*(integers(row) for row in K))
    Rnum, Rden = integers(r)
    assert sum(Rnum) == Rden
    Lp, L, slack, decimal = 2**512, 2**64, 2**16, 10**38
    Znums, Zdens, Pnums, Pdens, P512, Hhat, Tnums, Tdens = [], [], [], [], [], [], [], []
    for t in range(6):
        z = [phases[t][j]**2 / phases[(t - 1) % 6][j] for j in range(5)]
        zn, zd = integers(z)
        Znums.append(zn); Zdens.append(zd)
        pn = [[Knum[i][j] * zn[j] for j in range(5)] for i in range(12)]
        pd = [sum(row) for row in pn]
        pp = [[(2 * Lp * value + denominator) // (2 * denominator) for value in row]
              for row, denominator in zip(pn, pd)]
        for i in range(12):
            assert pd[i] > 0
            for j in range(5):
                assert Q(pn[i][j], pd[i]) == Q(data["row_posteriors"][t][i][j])
                assert 0 <= pp[i][j] <= Lp
                assert 2 * abs(Lp * pn[i][j] - pp[i][j] * pd[i]) <= pd[i]
                p64 = data["dyadic_row_posterior_numerators"][t][i][j]
                assert L * max(0, pp[i][j] - 1) >= Lp * (p64 - slack)
                assert L * (pp[i][j] + 1) <= Lp * (p64 + slack)
        hh = [sum(Rnum[i] * pp[i][j] for i in range(12)) for j in range(5)]
        assert min(hh) > Rden
        for i in range(12):
            for j in range(5):
                w64 = data["dyadic_column_posterior_numerators"][t][i][j]
                assert L * Rnum[i] * max(0, pp[i][j] - 1) >= (w64 - slack) * (hh[j] + Rden)
                assert L * Rnum[i] * (pp[i][j] + 1) <= (w64 + slack) * (hh[j] - Rden)
        coefficients = [(c[j] / c[4]) * (z[j] / z[4]) / phases[(t + 1) % 6][j] for j in range(4)]
        tn, td = [q.numerator for q in coefficients], [q.denominator for q in coefficients]
        for j in range(4):
            assert tn[j] > 0 and td[j] > 0
            assert tn[j] * (hh[4] - Rden) * decimal >= td[j] * (hh[j] + Rden) * (decimal - 1)
            assert tn[j] * (hh[4] + Rden) * decimal <= td[j] * (hh[j] - Rden) * (decimal + 1)
        Pnums.append(pn); Pdens.append(pd); P512.append(pp); Hhat.append(hh)
        Tnums.append(tn); Tdens.append(td)
    coarse_error = 12 * Q(1, decimal) + 432 * Q(1, 2**48)
    assert coarse_error < Q(1, 10**10)
    return {"schema": "compact5-P512-H-interval-v1", "shape": [12, 5], "period": 6,
            "shooting_packet_sha256": sha(path), "state_packet_sha256": data["source_state_certificate_sha256"],
            "row_kernel_numerators": list(Knum), "row_kernel_denominators": list(Kden),
            "row_probability_numerators": Rnum, "row_probability_denominator": Rden,
            "phase_center_numerators": [[x.numerator for x in row] for row in phases],
            "phase_center_denominators": [[x.denominator for x in row] for row in phases],
            "phase_input_numerators": Znums, "phase_input_denominators": Zdens,
            "posterior_exact_numerators": Pnums, "posterior_exact_denominators": Pdens,
            "posterior_512_scale": Lp, "posterior_512_numerators": P512,
            "row_mass_times_posterior_512_column_sums": Hhat,
            "center_ratio_prefactor_numerators": Tnums, "center_ratio_prefactor_denominators": Tdens,
            "posterior_64_scale": L, "posterior_64_error_integer_slack": slack,
            "posterior_64_row_numerators": data["dyadic_row_posterior_numerators"],
            "posterior_64_column_numerators": data["dyadic_column_posterior_numerators"],
            "coarse_posterior_error_bound": "1/281474976710656",
            "center_ratio_defect_denominator": decimal,
            "coarse_center_jacobian_error_upper": str(coarse_error),
            "all_probability_64_bounds_from_512_H": True,
            "all_center_ratios_in_one_plus_minus_1e38_from_H": True,
            "scope": "Exact small-integer P/H enclosures and coarse dyadic p/w/A bounds; existing packets unchanged; full literal Lean binding separate"}


def main():
    sys.set_int_max_str_digits(0)
    parser = argparse.ArgumentParser()
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    started = datetime.now(timezone.utc).isoformat()
    packet = build()
    if args.write:
        assert not DEST.exists()
        DEST.write_text(json.dumps(packet, indent=2) + "\n")
    else:
        assert json.loads(DEST.read_text()) == packet
    sizes = [len(str(abs(x))) for key in ("posterior_exact_numerators", "posterior_exact_denominators")
             for phase in packet[key] for row in phase for x in (row if isinstance(row, list) else [row])]
    record = {"status": "PASS", "started_utc": started, "stopped_utc": datetime.now(timezone.utc).isoformat(),
              "shape": [12, 5], "period": 6, "solver": None, "solver_variables": 0, "solver_assertions": 0,
              "arithmetic": "Unbounded exact integer/Fraction posterior interval comparisons",
              "posterior_rounding_bits": 512, "coarse_error_bits": 48,
              "p_and_w_bounds_checked": 720, "A_bounds_checked": 24,
              "max_posterior_integer_decimal_digits": max(sizes),
              "packet_sha256": sha(DEST), "checker_sha256": sha(Path(__file__)),
              "source_shooting_packet_sha256": packet["shooting_packet_sha256"],
              "scope": "Additional exact literal-bound packet; existing shooting/state packets remain unchanged"}
    (FOLDER / "AGENT4_ROUNDING512_REPLAY.json").write_text(json.dumps(record, indent=2) + "\n")
    print(json.dumps(record))


if __name__ == "__main__":
    main()
