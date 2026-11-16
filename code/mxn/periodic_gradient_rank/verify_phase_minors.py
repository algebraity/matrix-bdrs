#!/usr/bin/env python3
"""Exact reciprocal-phase determinant enclosure over a full control cube.

The determinant is expanded with signed rational center terms. Each
term has exactly n-1 variable reciprocal controls because the last
coordinate is fixed at one. No numerical rank or interval package.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
from itertools import combinations, permutations
import json
from math import factorial
from pathlib import Path
import sys


def main():
    sys.set_int_max_str_digits(0)
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("shooting_packet", type=Path)
    parser.add_argument("--sha256", required=True)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    started = datetime.now(timezone.utc).isoformat()
    raw = args.shooting_packet.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == args.sha256
    data = json.loads(raw)
    m, n = data["shape"]
    p = data["period"]
    s = [list(map(Q,row)) for row in data["phase_centers"]]
    radius = Q(data["normalized_shooting_radius"])
    assert p >= n >= 2 and len(s) == p and 0 < radius < 1
    assert data["unknowns"] == p*(n-1)
    assert all(len(row) == n and min(row) > 0 and row[-1] == 1 for row in s)
    records = []
    for times in combinations(range(p),n):
        positive = negative = Q(0)
        for perm in permutations(range(n)):
            term = Q(1)
            for j in range(n):
                term *= s[0][j]/s[times[perm[j]]][j]
            parity = sum(perm[i] > perm[j] for i in range(n) for j in range(i+1,n))
            if parity % 2:
                negative += term
            else:
                positive += term
        assert positive > 0 and negative > 0
        lower = positive/(1+radius)**(n-1)-negative/(1-radius)**(n-1)
        upper = positive/(1-radius)**(n-1)-negative/(1+radius)**(n-1)
        assert lower <= positive-negative <= upper
        assert lower > 0 or upper < 0, "This enclosure does not certify the selected minor"
        records.append({"phase_columns":list(times),"center_determinant":str(positive-negative),
            "positive_center_term_sum":str(positive),"negative_center_term_sum":str(negative),
            "normalized_determinant_lower":str(lower),"normalized_determinant_upper":str(upper),
            "strict_sign":1 if lower > 0 else -1})
    result = {"status":"PASS","started_utc":started,"stopped_utc":datetime.now(timezone.utc).isoformat(),
        "shape":[m,n],"period":p,"control_variables":p*(n-1),"control_radius":str(radius),
        "shooting_packet_sha256":args.sha256,"checker_sha256":hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "minor_size":n,"minors_verified":len(records),"terms_per_minor":factorial(n),
        "reciprocal_phase_rank_everywhere_on_cube":n,"minimum_row_classes_for_this_profile":n,
        "row_normalization":"row j multiplied by positive rational s[0][j]; last row identically one",
        "minors":records,"solver":None,"solver_variables":0,"solver_assertions":0,
        "arithmetic":"Exact unbounded Fraction signed-term sums and positive rational cube bounds",
        "scope":"Full reciprocal rank on the entire shooting cube; the proved gradient rank theorem then bounds rows for THESE exact profiles. No universal row minimum, root existence, numerical rank or new endpoint claim."}
    args.output.write_text(json.dumps(result,indent=2)+"\n")
    print(json.dumps({k:result[k] for k in ("status","started_utc","stopped_utc","shape","period",
          "minors_verified","reciprocal_phase_rank_everywhere_on_cube","checker_sha256")}))


if __name__ == "__main__":
    main()
