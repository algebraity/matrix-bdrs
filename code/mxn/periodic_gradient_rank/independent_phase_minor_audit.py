#!/usr/bin/env python3
"""Independent integer-cleared reciprocal-phase minor enclosures.

The original auditor sums Fraction terms in a center normalization.
This one clears each reciprocal row to integers, determines permutation
sign by cycle count, and cross-multiplies the cube inequalities. It
imports no exporter, interval package, numerical-rank or other checker.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
from itertools import combinations, permutations
import json
from math import factorial, lcm, prod
from pathlib import Path
import sys


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def even(perm):
    visited, cycles = set(), 0
    for j in range(len(perm)):
        if j in visited:
            continue
        cycles += 1
        k = j
        while k not in visited:
            visited.add(k)
            k = perm[k]
    return (len(perm) - cycles) % 2 == 0


def main():
    sys.set_int_max_str_digits(0)
    parser = argparse.ArgumentParser()
    parser.add_argument("folder", type=Path)
    parser.add_argument("--shooting-sha", required=True)
    args = parser.parse_args()
    start = datetime.now(timezone.utc).isoformat()
    folder = args.folder
    packet_path, peer_path = folder / "shooting_packet.json", folder / "AGENT2_PHASE_RANK_CHECK.json"
    assert sha(packet_path) == args.shooting_sha
    packet, peer = json.loads(packet_path.read_text()), json.loads(peer_path.read_text())
    m, n = packet["shape"]
    p, radius = packet["period"], Q(packet["normalized_shooting_radius"])
    s = [list(map(Q, row)) for row in packet["phase_centers"]]
    assert p >= n >= 2 and len(s) == p and 0 < radius < 1
    assert all(len(row) == n and min(row) > 0 and row[-1] == 1 for row in s)
    assert packet["unknowns"] == p * (n - 1)
    assert peer["shooting_packet_sha256"] == args.shooting_sha
    peers = {tuple(x["phase_columns"]): x for x in peer["minors"]}
    records = []
    for phases in combinations(range(p), n):
        H = [[1 / s[t][j] for t in phases] for j in range(n)]
        scales = [lcm(*(x.denominator for x in row)) for row in H]
        B = [[int(x * scale) for x in row] for scale, row in zip(scales, H)]
        assert all(Q(b, scale) == h for scale, row, original in zip(scales, B, H)
                   for b, h in zip(row, original))
        positive = negative = 0
        for perm in permutations(range(n)):
            term = prod(B[j][perm[j]] for j in range(n))
            assert term > 0
            if even(perm):
                positive += term
            else:
                negative += term
        assert positive > 0 and negative > 0
        a, b, k = radius.numerator, radius.denominator, n - 1
        low, high = (b - a)**k, (b + a)**k
        lower_integer, upper_integer = positive * low - negative * high, positive * high - negative * low
        assert lower_integer > 0 or upper_integer < 0
        sign = 1 if lower_integer > 0 else -1
        # Convert only after all strict-sign tests, to compare the original
        # normalized Fraction endpoints via a different positive row scale.
        factor = prod(s[0][j] / scales[j] for j in range(n))
        lower = factor * Q(b**k * lower_integer, low * high)
        upper = factor * Q(b**k * upper_integer, low * high)
        center = factor * (positive - negative)
        original = peers[phases]
        assert factor * positive == Q(original["positive_center_term_sum"])
        assert factor * negative == Q(original["negative_center_term_sum"])
        assert center == Q(original["center_determinant"])
        assert lower == Q(original["normalized_determinant_lower"])
        assert upper == Q(original["normalized_determinant_upper"])
        assert sign == original["strict_sign"] and lower <= center <= upper
        records.append({"phase_columns": list(phases), "row_scales": list(map(str, scales)),
            "positive_integer_term_sum": str(positive), "negative_integer_term_sum": str(negative),
            "lower_cross_product": str(lower_integer), "upper_cross_product": str(upper_integer),
            "strict_sign": sign, "all_peer_fraction_endpoints_match": True})
    assert len(records) == len(peers)
    out = {"status": "PASS", "started_utc": start,
        "stopped_utc": datetime.now(timezone.utc).isoformat(), "shape": [m, n], "period": p,
        "control_radius": str(radius), "shooting_packet_sha256": sha(packet_path),
        "peer_record_sha256": sha(peer_path), "checker_sha256": sha(Path(__file__)),
        "minor_size": n, "minors_verified": len(records), "terms_per_minor": factorial(n),
        "reciprocal_rank_everywhere_on_control_cube": n, "minors": records,
        "solver": None, "solver_variables": 0, "solver_assertions": 0,
        "arithmetic": "Integer row clearing, permutation-cycle parity and exact cross-multiplied positive cube bounds",
        "scope": "Fixed-profile whole-cube reciprocal rank and exact peer-endpoint comparison; no root existence or universal row minimum"}
    (folder / "AGENT4_PHASE_RANK_CHECK.json").write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps({key: out[key] for key in ("status", "started_utc", "stopped_utc", "shape",
        "minors_verified", "reciprocal_rank_everywhere_on_control_cube")}))


if __name__ == "__main__":
    main()
