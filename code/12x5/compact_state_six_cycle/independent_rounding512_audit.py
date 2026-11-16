#!/usr/bin/env python3
"""Different-method Fraction-interval replay of the P512/H integer packet."""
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
    pp, sp = OUT / "AGENT4_ROUNDING512_PACKET.json", OUT / "shooting_packet.json"
    data, source = json.loads(pp.read_bytes()), json.loads(sp.read_bytes())
    assert data["shooting_packet_sha256"] == hashlib.sha256(sp.read_bytes()).hexdigest()
    K = [list(map(Q, row)) for row in source["kernel"]]
    r, c = list(map(Q, source["row_marginals"])), list(map(Q, source["column_marginals"]))
    phases = [list(map(Q, row)) for row in source["phase_centers"]]
    kn, kd = data["row_kernel_numerators"], data["row_kernel_denominators"]
    rn, rd = data["row_probability_numerators"], data["row_probability_denominator"]
    assert all(Q(kn[i][j], kd[i]) == K[i][j] for i in range(12) for j in range(5))
    assert [Q(v, rd) for v in rn] == r and sum(rn) == rd
    assert sum(r) == 1 and min(r) > 0 and c == [Q(1, 5)] * 5
    Lp, L = data["posterior_512_scale"], data["posterior_64_scale"]
    assert Lp == 2 ** 512 and L == 2 ** 64
    eps, delta = Q(1, 2 ** 48), Q(1, 10 ** 38)
    p_count = w_count = a_count = 0
    for t in range(6):
        z = [phases[t][j] ** 2 / phases[(t - 1) % 6][j] for j in range(5)]
        zn, zd = data["phase_input_numerators"][t], data["phase_input_denominators"][t]
        assert [Q(x, zd) for x in zn] == z
        q512 = data["posterior_512_numerators"][t]
        hh = [sum(rn[i] * q512[i][j] for i in range(12)) for j in range(5)]
        assert hh == data["row_mass_times_posterior_512_column_sums"][t]
        assert min(hh) > rd
        for i in range(12):
            row_mass = [K[i][j] * z[j] for j in range(5)]
            denominator = sum(row_mass)
            exact_int_den = sum(kn[i][j] * zn[j] for j in range(5))
            assert exact_int_den == data["posterior_exact_denominators"][t][i]
            for j in range(5):
                exact_int_num = kn[i][j] * zn[j]
                assert exact_int_num == data["posterior_exact_numerators"][t][i][j]
                P = row_mass[j] / denominator
                q = q512[i][j]
                assert 0 <= q <= Lp and abs(P - Q(q, Lp)) <= Q(1, 2 * Lp)
                p64 = data["posterior_64_row_numerators"][t][i][j]
                w64 = data["posterior_64_column_numerators"][t][i][j]
                assert p64 == source["dyadic_row_posterior_numerators"][t][i][j]
                assert w64 == source["dyadic_column_posterior_numerators"][t][i][j]
                assert 0 <= p64 <= L and 0 <= w64 <= L
                low, high = Q(max(0, q - 1), Lp), Q(q + 1, Lp)
                assert Q(p64, L) - eps <= low <= P <= high <= Q(p64, L) + eps
                wlow = Q(rn[i] * max(0, q - 1), hh[j] + rd)
                whigh = Q(rn[i] * (q + 1), hh[j] - rd)
                assert Q(w64, L) - eps <= wlow <= whigh <= Q(w64, L) + eps
                p_count += 1
                w_count += 1
        for j in range(4):
            T = (c[j] / c[4]) * (z[j] / z[4]) / phases[(t + 1) % 6][j]
            assert T == Q(data["center_ratio_prefactor_numerators"][t][j], data["center_ratio_prefactor_denominators"][t][j])
            alow, ahigh = T * Q(hh[4] - rd, hh[j] + rd), T * Q(hh[4] + rd, hh[j] - rd)
            assert 1 - delta <= alow <= ahigh <= 1 + delta
            a_count += 1
    assert 12 * delta + 432 * eps < Q(1, 10 ** 10)
    result = {
        "status": "PASS", "started_utc": started,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "packet_sha256": hashlib.sha256(pp.read_bytes()).hexdigest(),
        "shooting_packet_sha256": hashlib.sha256(sp.read_bytes()).hexdigest(),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "exact_row_probability_rounding_checks": p_count,
        "frozen_row_table_error_checks": p_count,
        "frozen_column_table_error_checks": w_count,
        "calibration_interval_checks": a_count,
        "posterior_error_upper": str(eps), "center_ratio_error_upper": str(delta),
        "center_jacobian_error_below_1e_minus_10": True,
        "arithmetic": "Exact Fraction intervals, independently of exporter's cross-multiplied integer comparisons",
        "scope": "Complete P512/H finite interface and source association; separate analytic rounding/Newton proofs give its mathematical implication. No numerical estimates or exporter imports",
    }
    (OUT / "AGENT2_ROUNDING512_REPLAY.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result))


if __name__ == "__main__":
    main()
