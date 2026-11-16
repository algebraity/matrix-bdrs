#!/usr/bin/env python3
"""Independent integer-minor/contrast/constant audit of two conic sources.

All physical posterior and dyadic tables were independently audited in
the immutable Agent4 packets. This script checks new plane exclusions,
explicit masses, all source matrix minors/contrasts and scalar margins.
It imports only Agent4's earlier integer Bareiss routine.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import importlib.util
import json
from math import lcm, prod
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
HELPER = ROOT / "code/12x5/periodic_state_certificate/independent_data_audit.py"
spec = importlib.util.spec_from_file_location("agent4_bareiss", HELPER)
helper = importlib.util.module_from_spec(spec)
spec.loader.exec_module(helper)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def det3(a, b, c):
    return (a[0] * (b[1] * c[2] - b[2] * c[1])
            - a[1] * (b[0] * c[2] - b[2] * c[0])
            + a[2] * (b[0] * c[1] - b[1] * c[0]))


def main():
    sys.set_int_max_str_digits(0)
    parser = argparse.ArgumentParser()
    parser.add_argument("folder", type=Path)
    parser.add_argument("--shooting-sha", required=True)
    parser.add_argument("--norm-bound", type=int, required=True)
    args = parser.parse_args()
    start = datetime.now(timezone.utc).isoformat()
    folder, N = args.folder, Q(args.norm_bound)
    packet_path, peer_path = folder / "shooting_packet.json", folder / "AGENT2_CONIC_EXTENSION_CHECK.json"
    assert sha(packet_path) == args.shooting_sha
    packet, peer = json.loads(packet_path.read_text()), json.loads(peer_path.read_text())
    center_path = folder / "AGENT4_DYADIC_CENTER_PACKET.json"
    center = json.loads(center_path.read_text())
    assert center["shooting_packet_sha256"] == args.shooting_sha
    K = [list(map(Q, row)) for row in packet["kernel"]]
    r = list(map(Q, packet["row_marginals"]))
    m, n = packet["shape"]
    assert len(K) == len(r) == m and m >= n >= 3
    assert min(r) > 0 and sum(r) == 1
    assert list(map(Q, packet["column_marginals"])) == [Q(1, n)] * n
    assert all(min(row) > 0 and len(row) == n and sum(row) == 1 for row in K)
    scales3 = [lcm(*(x.denominator for x in row[:3])) for row in K]
    integers3 = [[int(x * a) for x in row[:3]] for a, row in zip(scales3, K)]
    triples = []
    peers = {x["rows"][-1]: x for x in peer["forbidden_plane_exclusion_minors"]}
    for i in range(2, m):
        integer = det3(integers3[0], integers3[1], integers3[i])
        assert integer != 0
        value = Q(integer, scales3[0] * scales3[1] * scales3[i])
        assert value == Q(peers[i]["minor"])
        triples.append({"rows": [0, 1, i], "integer_minor": str(integer),
                        "integer_row_scales": list(map(str, [scales3[0], scales3[1], scales3[i]]))})
    assert len(triples) == len(peers) == m - 2
    pair_peers = {tuple(x["rows"]): Q(x["minor"]) for x in peer["source_row_pairs"]}
    for i in range(m):
        for j in range(i):
            value = Q(integers3[i][0] * integers3[j][1] - integers3[i][1] * integers3[j][0],
                      scales3[i] * scales3[j])
            assert value != 0 and value == pair_peers[i, j]
    scales = [lcm(*(x.denominator for x in row)) for row in K[:n]]
    leading = helper.bareiss([[int(x * a) for x in row] for a, row in zip(scales, K[:n])])
    assert leading != 0 and Q(leading, prod(scales)) == Q(peer["leading_full_rank_minor"])
    maximum, count = Q(1), 0
    for i in range(m):
        for j in range(i):
            for a in range(n):
                for b in range(a):
                    ratio = K[i][a] * K[j][b] / (K[i][b] * K[j][a])
                    maximum = max(maximum, ratio, 1 / ratio)
                    count += 2
    assert maximum == Q(peer["source_exact_maximum_crossratio"])
    i, j = peer["contrast_attaining_rows"]
    a, b = peer["contrast_attaining_columns"]
    assert K[i][a] * K[j][b] / (K[i][b] * K[j][a]) == maximum
    assert maximum < 2**peer["crossratio_strictly_below_power_of_two"]
    R, eta, D = Q(packet["normalized_shooting_radius"]), Q(1, 10**30), packet["unknowns"]
    theta = min(r[0], r[1]); B = 1 / theta
    mass = R * theta / (256 * N)
    kappa = Q(1, 10**6) + N * D * (Q(1, 10**10) + 8000 * R)
    assert N == Q(peer["source_preconditioner_bound"])
    assert kappa == Q(peer["source_contraction_upper"]) <= Q(1, 4)
    assert Q(center["actual_preconditioner_infinity_norm"]) <= N
    assert Q(center["actual_approximate_jacobian_error"]) < Q(1, 10**6)
    assert mass == Q(peer["explicit_total_added_row_mass"]) and 0 < mass <= 1 / (2 * B)
    new_kappa, new_eta = kappa + N * 640 * mass * B, eta + N * 16 * mass * B
    assert new_kappa == Q(peer["new_contraction_upper"]) <= Q(11, 40)
    assert new_eta == Q(peer["new_center_displacement_upper"]) <= R / 8
    assert new_eta + new_kappa * R <= Q(2, 5) * R < R
    assert new_eta / (1 - new_kappa) <= Q(5, 29) * R
    output = {"status": "PASS", "started_utc": start,
        "stopped_utc": datetime.now(timezone.utc).isoformat(), "source_shape": [m, n], "period": 6,
        "shooting_packet_sha256": sha(packet_path), "peer_record_sha256": sha(peer_path),
        "independent_center_packet_sha256": sha(center_path), "checker_sha256": sha(Path(__file__)),
        "bareiss_helper_sha256": sha(HELPER), "triple_integer_checks": triples,
        "row_pairs_checked": m * (m - 1) // 2, "full_rank": n,
        "leading_integer_minor": str(leading), "source_crossratio": str(maximum),
        "oriented_crossratios_checked": count, "explicit_new_row_mass": str(mass),
        "new_contraction_upper": str(new_kappa), "new_center_displacement_upper": str(new_eta),
        "all_peer_numeric_prerequisites_match": True, "solver": None,
        "solver_variables": 0, "solver_assertions": 0,
        "arithmetic": "Integer Laplace triple minors, integer Bareiss leading minor, direct oriented Fraction contrasts and scalar bounds",
        "scope": "Finite source prerequisites for the universal analytic conic-row construction; no separate numerical endpoint or actual-M openness"}
    (folder / "AGENT4_CONIC_EXTENSION_CHECK.json").write_text(json.dumps(output, indent=2) + "\n")
    print(json.dumps({key: output[key] for key in ("status", "started_utc", "stopped_utc", "source_shape",
        "full_rank", "row_pairs_checked", "explicit_new_row_mass")}))


if __name__ == "__main__":
    main()
