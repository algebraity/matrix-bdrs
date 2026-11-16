#!/usr/bin/env python3
"""Expand the six original fractions after positive-gap substitution.

This does not import the production checker or its three-variable cyclic
numerator formula. It works directly with h/2 and clears the six squared
coordinate denominators, then compares the full four branch expansions.
"""
from collections import defaultdict
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
DIRECTORY = ROOT / "results/6columns/rotating_gradient_rank"


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    started = datetime.now(timezone.utc).isoformat()
    certificate = DIRECTORY / "anti_half_turn_orientation_certificate.json"
    assert sha(certificate) == "7b255b8bff9f76b11287b94e55e17bd8202ec06794caf03f17ec263b1e870f61"
    data = json.loads(certificate.read_text())
    assert data["normalization"] == 2048 and data["degree"] == 12
    comparisons = {}
    unit = [tuple(int(i == j) for i in range(4)) for j in range(4)]
    for outside, left, right in (
            ("left_ge_right", (1, 1, 0, 0), (1, 0, 0, 0)),
            ("right_ge_left", (1, 0, 0, 0), (1, 1, 0, 0))):
        plus = lambda *vectors: tuple(map(sum, zip(*vectors)))
        v, w = (0, 0, 1, 0), (0, 0, 0, 1)
        for orientation, half_h in (
            ("increasing", [left, plus(w, right), plus(left, v, w),
                            plus(v, w, right), plus(left, v), right]),
            ("decreasing", [left, right, plus(left, v), plus(v, w, right),
                            plus(left, v, w), plus(w, right)])):
            total = defaultdict(int)
            for j in range(6):
                diff = tuple(x - y for x, y in zip(half_h[(j + 1) % 6], half_h[(j - 1) % 6]))
                factors = [diff, half_h[(j + 2) % 6]]
                factors += [half_h[k] for k in range(6) if k != (j + 1) % 6 for _ in range(2)]
                polynomial = {(0, 0, 0, 0): 1}
                for linear in factors:
                    following = defaultdict(int)
                    for exponent, coefficient in polynomial.items():
                        for q in range(4):
                            if linear[q]:
                                shifted = tuple(exponent[k] + unit[q][k] for k in range(4))
                                following[shifted] += coefficient * linear[q]
                    polynomial = {e: c for e, c in following.items() if c}
                for exponent, coefficient in polynomial.items():
                    total[exponent] += coefficient
            # h=2*half_h scales the degree-twelve cleared numerator by2^12.
            # That numerator is -2*N, so the stored N/2048 equals -total.
            normalized = {e: -c for e, c in total.items() if c}
            name = outside + "/" + orientation
            stored = {tuple(row["exponent"]): row["coefficient"] for row in data["branches"][name]}
            assert normalized == stored
            assert len(normalized) == 294 and min(normalized.values()) == 1
            assert all(sum(e) == 12 and c > 0 for e, c in normalized.items())
            assert normalized[(10, 0, 2, 0)] == normalized[(10, 0, 0, 2)] == 2
            comparisons[name] = {"all_coefficients_match": True, "coefficient_count": len(normalized),
                                 "minimum_coefficient": min(normalized.values()),
                                 "strict_square_anchors": True}
    assert len(comparisons) == 4
    result = {
        "status": "PASS", "started_utc": started,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "shape": "six positive coordinates with equal opposite sums", "period": 6,
        "solver": None, "solver_variables": 0, "solver_assertions": 0,
        "arithmetic": "Unbounded exact integer expansion of the six original fractions after gap substitution",
        "checker_sha256": sha(Path(__file__)), "certificate_sha256": sha(certificate),
        "branch_checks": comparisons, "total_coefficients_checked": 1176,
        "scope": "Independent coefficient audit for the universal analytic orientation inequality; no matrix cycle or generic four-row exclusion."
    }
    output = DIRECTORY / "AGENT4_ORIENTATION_INDEPENDENT_REPLAY.json"
    output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result))


if __name__ == "__main__":
    main()
