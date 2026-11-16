#!/usr/bin/env python3
"""Independent exact posterior reconstruction of the separate compact12 model.

No imports of the exporter, rational_newton, interval library, or solver.
"""
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT / "results/12x6/seed_parameter_six_cycle"


def utc():
    return datetime.now(timezone.utc).isoformat()


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    started = utc()
    model = DEST / "rational_newton_certificate.json"
    arrays = DEST / "rational_center_data.json"
    rowsfile = DEST / "rational_row_data.json"
    d, saved, savedrows = [json.loads(p.read_text()) for p in (model, arrays, rowsfile)]
    assert saved["certificate_sha256"] == sha(model) == savedrows["model_sha256"]
    assert savedrows["center_arrays_sha256"] == sha(arrays)
    seeds = [list(map(Q, seed)) for seed in d["seed_centers"]]
    weights, q = [list(map(Q, d[key])) for key in ("weight_centers", "q")]
    assert len(seeds) == len(weights) == 2 and all(len(seed) == 6 for seed in seeds)
    assert min(weights) > 0 and sum(weights) <= 2 and min(q) > 0
    assert all(min(seed) > 0 for seed in seeds)
    assert all(q != q[h:] + q[:h] for h in range(1, 6))
    controls = d["controls"]
    assert controls == [["weight",1,0],["weight",0,0],["seed",1,5],
                        ["seed",1,3],["seed",1,2],["seed",1,1]]
    assert saved["controls"] == controls
    z = [q[(j+1)%6]**2 / q[(j+2)%6] for j in range(6)]
    ratios = [zj/qj for zj,qj in zip(z,q)]
    target = [v/sum(ratios) for v in ratios]
    sc = {(b,h): k for k,(kind,b,h) in enumerate(controls) if kind == "seed"}
    mc = {b:k for k,(kind,b,h) in enumerate(controls) if kind == "weight"}
    F = [-v for v in target]
    J = [[Q(0) for _ in range(6)] for _ in range(6)]
    expectedrows = []
    for b,seed in enumerate(seeds):
        for shift in range(6):
            values = [seed[(j-shift)%6] * z[j] for j in range(6)]
            P = [v/sum(values) for v in values]
            tags = [sc.get((b,(j-shift)%6)) for j in range(6)]
            mass = weights[b]/6
            expectedrows.append({"block":b, "shift":shift, "mass_center":str(mass),
                                 "mass_control":mc.get(b), "probabilities":list(map(str,P)),
                                 "cell_controls":tags})
            for j in range(6):
                F[j] += mass*P[j]
            for h in range(6):
                selected = sum((P[l] for l in range(6) if tags[l] == h), Q(0))
                for j in range(6):
                    dp = P[j] * (Q(tags[j] == h) - selected)
                    J[j][h] += mass * (dp + (P[j] if mc.get(b) == h else 0))
    assert expectedrows == savedrows["rows"]
    assert target == list(map(Q,savedrows["target"]))
    assert F == list(map(Q,saved["F0"]))
    assert J == [list(map(Q,row)) for row in saved["J0"]]
    C = [list(map(Q,row)) for row in d["rational_preconditioner"]]
    assert C == [list(map(Q,row)) for row in saved["C"]]
    norm = max(sum(map(abs,row)) for row in C)
    defect = max(sum(abs(Q(i==j)-sum(C[i][k]*J[k][j] for k in range(6)))
                     for j in range(6)) for i in range(6))
    disp = max(abs(sum(C[i][j]*F[j] for j in range(6))) for i in range(6))
    N,S,delta,r = [Q(d[key]) for key in ("preconditioner_norm_bound",
                   "center_jacobian_error_bound", "center_displacement_bound",
                   "normalized_parameter_radius")]
    assert N == 2**47 and r == Q(1,10**20)
    assert S == delta == Q(1,10**30) and d["entrywise_hessian_bound"] == 64
    assert norm <= N and defect < S and disp < delta
    assert S + 2304*N*r < Q(1,2) and delta < r/4 and 0 < r <= Q(1,2)
    assert S + 360*N*r < Q(1,2)
    boxes = [[(a,a) for a in seed] for seed in seeds]
    for kind,b,h in controls:
        if kind == "seed": boxes[b][h] = (seeds[b][h]*(1-r),seeds[b][h]*(1+r))
    rows = [[seed[(j-shift)%6] for j in range(6)] for seed in boxes for shift in range(6)]
    separated = 0
    for i,row in enumerate(rows):
        for other in rows[:i]:
            good = any(row[j][0]*other[0][0] > row[0][1]*other[j][1] or
                       row[j][1]*other[0][1] < row[0][0]*other[j][0] for j in range(1,6))
            assert good
            separated += 1
    assert separated == 66
    out = {"status":"PASS: independent exact posterior/covariance finite reconstruction",
           "started_utc":started, "stopped_utc":utc(), "shape":[12,6],
           "arithmetic":"Exact unbounded Python Fraction; no floating-point or interval premise",
           "row_posterior_entries":72, "F0_entries":6, "J0_entries":36,
           "row_pairs_separated":66, "preconditioner_norm_bound":"2^47",
           "radius":"1e-20", "center_defect_and_displacement_bounds":"1e-30",
           "hessian64_contraction_less_half":True, "formal360r_contraction_less_half":True,
           "model_sha256":sha(model), "center_arrays_sha256":sha(arrays),
           "row_data_sha256":sha(rowsfile), "auditor_sha256":sha(Path(__file__)),
           "scope":"Finite premises for a separate compact model; analytic Banach and original binding audited separately, full concrete Lean root pending"}
    (DEST / "AGENT2_COMPACT_REPLAY.json").write_text(json.dumps(out,indent=2)+"\n")
    print(json.dumps(out))


if __name__ == "__main__":
    main()
