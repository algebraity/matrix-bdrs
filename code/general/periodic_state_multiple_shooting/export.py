#!/usr/bin/env python3
"""Export exact one-step posterior data for any fixed positive state model."""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sys

import mpmath as mp

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from merge_six_columns import log_step


def number(x):
    return mp.mpf(x.numerator) / x.denominator


def nearest(x, scale):
    x *= scale
    return (2 * x.numerator + x.denominator) // (2 * x.denominator)


def encode(x):
    if isinstance(x, Q):
        return str(x)
    if isinstance(x, list):
        return [encode(v) for v in x]
    if isinstance(x, dict):
        return {k: encode(v) for k, v in x.items()}
    return x


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("state_certificate", type=Path)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--phase-digits", type=int, default=40)
    parser.add_argument("--dyadic-bits", type=int, default=64)
    args = parser.parse_args()
    assert not args.output.exists(), "Preserve frozen packet"
    sys.set_int_max_str_digits(0)
    mp.mp.dps = 250
    started = datetime.now(timezone.utc).isoformat()
    raw = args.state_certificate.read_bytes()
    data = json.loads(raw)
    K = [list(map(Q, row)) for row in data["kernel"]]
    r, c = list(map(Q, data["row_marginals"])), list(map(Q, data["column_marginals"]))
    m, n, period = len(r), len(c), data["period"]
    d, D = n - 1, period * (n - 1)
    assert data["shape"] == [m, n] and n >= 2 and period >= 2
    assert len(K) == m and all(len(row) == n and min(row) > 0 for row in K)
    assert min(r) > 0 and min(c) > 0 and sum(r) == sum(c) == 1
    centers = list(map(Q, data["state_centers"]))
    assert len(centers) == 2 * d and min(centers) > 0
    cur, prev = [mp.log(number(x)) for x in centers[:d]], [mp.log(number(x)) for x in centers[d:]]
    Km, rm, cm = [[number(x) for x in row] for row in K], list(map(number, r)), list(map(number, c))
    phases = []
    for _ in range(period):
        phases.append([Q(mp.nstr(mp.exp(x), args.phase_digits)) for x in cur] + [Q(1)])
        cur, prev, _ = log_step(Km, rm, cm, cur, prev)
    p, w, ratios = [], [], []
    for t in range(period):
        z = [x * x / y for x, y in zip(phases[t], phases[(t - 1) % period])]
        den = [sum(x * y for x, y in zip(row, z)) for row in K]
        contribution = [[r[i] * K[i][j] / den[i] for j in range(n)] for i in range(m)]
        gradient = [sum(row[j] for row in contribution) for j in range(n)]
        p.append([[K[i][j] * z[j] / den[i] for j in range(n)] for i in range(m)])
        w.append([[contribution[i][j] / gradient[j] for j in range(n)] for i in range(m)])
        ratios.append([(c[j] / c[-1]) * gradient[-1] / gradient[j] / phases[(t + 1) % period][j] for j in range(d)])
        assert all(min(row) > 0 and sum(row) == 1 for row in p[-1])
        assert all(sum(w[-1][i][j] for i in range(m)) == 1 for j in range(n))
    J = mp.matrix(D, D)
    for t in range(period):
        for j in range(d):
            for h in range(d):
                diff = sum(number(w[t][i][j] - w[t][i][-1]) * number(p[t][i][h]) for i in range(m))
                J[d * t + j, d * t + h] += 2 * number(ratios[t][j]) * diff
                J[d * t + j, d * ((t - 1) % period) + h] -= number(ratios[t][j]) * diff
                J[d * t + j, d * ((t + 1) % period) + h] -= int(j == h)
    inverse = J ** -1
    N = 2 ** args.dyadic_bits
    Pi = [[[nearest(x, N) for x in row] for row in phase] for phase in p]
    Wi = [[[nearest(x, N) for x in row] for row in phase] for phase in w]
    Ci = [[nearest(Q(mp.nstr(inverse[i, j], 100)), N) for j in range(D)] for i in range(D)]
    assert all(abs(x - Q(k, N)) <= Q(1, 2 * N)
               for table, ints in [(p, Pi), (w, Wi)]
               for phase, ip in zip(table, ints) for row, ir in zip(phase, ip) for x, k in zip(row, ir))
    center_defect = max(abs(x - 1) for row in ratios for x in row)
    assert center_defect < Q(1, 10 ** (args.phase_digits - 2))
    packet = {"shape": [m, n], "period": period, "unknowns": D,
              "source_state_certificate_sha256": hashlib.sha256(raw).hexdigest(),
              "kernel": K, "row_marginals": r, "column_marginals": c,
              "phase_centers": phases, "row_posteriors": p, "column_posteriors": w,
              "one_step_center_ratios": ratios, "dyadic_scale": N,
              "dyadic_row_posterior_numerators": Pi, "dyadic_column_posterior_numerators": Wi,
              "dyadic_inverse_numerators": Ci, "posterior_error_upper": Q(1, 2 * N),
              "center_defect_upper": Q(1, 10 ** (args.phase_digits - 2)), "actual_max_center_defect": center_defect,
              "normalized_shooting_radius": Q(1, 10 ** 20), "phase_center_significant_digits": args.phase_digits,
              "started_utc": started, "stopped_utc": datetime.now(timezone.utc).isoformat(),
              "exporter_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
              "verification": "Exact fixed-model/probability/rounding export; concrete Newton/phase/Lean root binding remains separate"}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(encode(packet), indent=2) + "\n")
    print(json.dumps({"status": "EXPORTED", "shape": [m, n], "unknowns": D,
                      "started_utc": started, "stopped_utc": packet["stopped_utc"],
                      "shooting_packet_sha256": hashlib.sha256(args.output.read_bytes()).hexdigest(),
                      "bytes": args.output.stat().st_size,
                      "inverse_infinity_norm_approx": mp.nstr(max(sum(abs(inverse[i, j]) for j in range(D)) for i in range(D)), 30)}), flush=True)


if __name__ == "__main__":
    main()
