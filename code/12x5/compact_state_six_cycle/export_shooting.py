#!/usr/bin/env python3
"""Export a separate24-variable one-step shooting packet for the compact5 model.

All fixed physical data remain the compact certificate's rationals.
Six direction centers use40 significant digits; exact posterior tables
and common-denominator dyadic approximations are exported for Lean.
"""
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sys

import mpmath as mp

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "code/general"))
from merge_six_columns import log_step


def number(q):
    return mp.mpf(q.numerator) / q.denominator


def nearest(q, scale):
    q = q * scale
    return (2 * q.numerator + q.denominator) // (2 * q.denominator)


def encode(value):
    if isinstance(value, Q):
        return str(value)
    if isinstance(value, list):
        return [encode(x) for x in value]
    if isinstance(value, dict):
        return {k: encode(v) for k, v in value.items()}
    return value


def main():
    sys.set_int_max_str_digits(0)
    mp.mp.dps = 250
    started = datetime.now(timezone.utc).isoformat()
    directory = ROOT / "results/12x5/compact_state_six_cycle"
    source = directory / "interval_certificate.json"
    output = directory / "shooting_packet.json"
    assert not output.exists(), "Preserve frozen shooting data"
    data = json.loads(source.read_text())
    K = [list(map(Q, row)) for row in data["kernel"]]
    r, c = list(map(Q, data["row_marginals"])), list(map(Q, data["column_marginals"]))
    centers = list(map(Q, data["state_centers"]))
    cur, prev = [mp.log(number(x)) for x in centers[:4]], [mp.log(number(x)) for x in centers[4:]]
    Km, rm, cm = [[number(x) for x in row] for row in K], list(map(number, r)), list(map(number, c))
    phases = []
    for _ in range(6):
        phases.append([Q(mp.nstr(mp.exp(x), 40)) for x in cur] + [Q(1)])
        cur, prev, _ = log_step(Km, rm, cm, cur, prev)
    p, w, A = [], [], []
    for t in range(6):
        z = [a * a / b for a, b in zip(phases[t], phases[(t - 1) % 6])]
        den = [sum(x * y for x, y in zip(row, z)) for row in K]
        contribution = [[r[i] * K[i][j] / den[i] for j in range(5)] for i in range(12)]
        gradient = [sum(row[j] for row in contribution) for j in range(5)]
        p.append([[K[i][j] * z[j] / den[i] for j in range(5)] for i in range(12)])
        w.append([[contribution[i][j] / gradient[j] for j in range(5)] for i in range(12)])
        A.append([(c[j] / c[-1]) * gradient[-1] / gradient[j] / phases[(t + 1) % 6][j] for j in range(4)])
        assert all(sum(row) == 1 and min(row) > 0 for row in p[-1])
        assert all(sum(w[-1][i][j] for i in range(12)) == 1 for j in range(5))
    J = mp.matrix(24, 24)
    for t in range(6):
        for j in range(4):
            row = 4 * t + j
            for h in range(4):
                difference = sum(number(w[t][i][j] - w[t][i][-1]) * number(p[t][i][h]) for i in range(12))
                J[row, 4 * t + h] += 2 * number(A[t][j]) * difference
                J[row, 4 * ((t - 1) % 6) + h] -= number(A[t][j]) * difference
                J[row, 4 * ((t + 1) % 6) + h] -= int(h == j)
    inverse = J ** -1
    scale = 2 ** 64
    pi = [[[nearest(x, scale) for x in row] for row in phase] for phase in p]
    wi = [[[nearest(x, scale) for x in row] for row in phase] for phase in w]
    Ci = [[nearest(Q(mp.nstr(inverse[i, j], 80)), scale) for j in range(24)] for i in range(24)]
    assert all(abs(x - Q(k, scale)) <= Q(1, 2 * scale)
               for phase, ints in zip(p, pi) for row, nums in zip(phase, ints) for x, k in zip(row, nums))
    assert all(abs(x - Q(k, scale)) <= Q(1, 2 * scale)
               for phase, ints in zip(w, wi) for row, nums in zip(phase, ints) for x, k in zip(row, nums))
    max_defect = max(abs(x - 1) for phase in A for x in phase)
    assert max_defect < Q(1, 10 ** 38)
    packet = {"shape": [12, 5], "period": 6, "unknowns": 24,
              "fixed_model": "Separate compact40 rational kernel/marginals; six phase centers rounded to40 significant digits",
              "source_state_certificate_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
              "kernel": K, "row_marginals": r, "column_marginals": c,
              "phase_centers": phases, "row_posteriors": p, "column_posteriors": w,
              "one_step_center_ratios": A, "dyadic_scale": scale,
              "dyadic_row_posterior_numerators": pi, "dyadic_column_posterior_numerators": wi,
              "dyadic_inverse_numerators": Ci, "posterior_error_upper": Q(1, 2 * scale),
              "center_defect_upper": Q(1, 10 ** 38), "actual_max_center_defect": max_defect,
              "normalized_shooting_radius": Q(1, 10 ** 20),
              "residual_formula": "F_tj=A_tj*(G_t,last/G_tj)-u_(t+1),j; G_tj=sum_i w_itj/sum_l p_itl*u_tl^2/u_(t-1),l; last multiplier=1",
              "started_utc": started, "stopped_utc": datetime.now(timezone.utc).isoformat(),
              "exporter_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
              "verification": "Exact posterior/model/center-defect export; full24-variable interval certificate and literal Lean binding are separate"}
    output.write_text(json.dumps(encode(packet), indent=2) + "\n")
    print(json.dumps({"status": "EXPORTED", "started_utc": started, "stopped_utc": packet["stopped_utc"],
                      "shooting_packet_sha256": hashlib.sha256(output.read_bytes()).hexdigest(),
                      "bytes": output.stat().st_size, "unknowns": 24,
                      "inverse_infinity_norm_approx": mp.nstr(max(sum(abs(inverse[i, j]) for j in range(24)) for i in range(24)), 30)}), flush=True)


if __name__ == "__main__":
    main()
