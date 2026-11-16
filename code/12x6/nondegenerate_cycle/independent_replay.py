#!/usr/bin/env python3
"""Replay the saved twelve-row refinement and graph directly, without guidance.

Exact Fraction identities bind every recentered physical parameter to the
old unique-root model.  The saved refined cube feeds the raw-quotient
interval system directly; no fresh approximate Newton recentering or
eigenvector calculation is used by this replay.
"""
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import importlib.util
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT / "results/12x6/nondegenerate_cycle"
SOURCE = ROOT / "code/12x6/nondegenerate_cycle/check.py"
sys.dont_write_bytecode = True
spec = importlib.util.spec_from_file_location("graph12_audited", SOURCE)
checker = importlib.util.module_from_spec(spec)
spec.loader.exec_module(checker)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    started = datetime.now(timezone.utc).isoformat()
    checker.mp.dps, checker.iv.dps = 180, 250
    old_path = ROOT / "results/12x6/seed_parameter_six_cycle/interval_certificate.json"
    new_path, graph_path = DEST / "parameter_certificate.json", DEST / "stable_graph_certificate.json"
    old, new, graph = [json.loads(p.read_text()) for p in (old_path, new_path, graph_path)]
    assert sha(old_path) == "17e2828891ef312c52a25a758494bd435cbf22edd911def1488dc26932c9e35f"
    assert graph["source_parameter_certificate_sha256"] == sha(old_path)
    assert graph["checker_sha256"] == sha(SOURCE)
    helper = ROOT / "code/18x6/nondegenerate_cycle/check.py"
    assert graph["parameter_and_monodromy_helper_sha256"] == sha(helper)
    assert old["controls"] == new["controls"]
    for key in ("q", "z", "target", "alpha", "initial_column_factor", "initial_v", "column_marginals"):
        assert old[key] == new[key], key
    radius0, radius = Q(old["normalized_parameter_radius"]), Q(new["normalized_parameter_radius"])
    assert radius0 == Q(1, 10**30) and radius == Q(1, 10**100)
    center = list(map(Q, new["source_normalized_control_center"]))
    assert len(center) == 6
    assert all(1 - radius0 < v * (1 - radius) and v * (1 + radius) < 1 + radius0 for v in center)
    expected_seeds = [[Q(v) for v in row] for row in old["seed_centers"]]
    expected_masses = list(map(Q, old["weight_centers"]))
    for h, (kind, b, j) in enumerate(old["controls"]):
        if kind == "seed":
            expected_seeds[b][j] *= center[h]
        else:
            expected_masses[b] *= center[h]
    assert expected_seeds == [[Q(v) for v in row] for row in new["seed_centers"]]
    assert expected_masses == list(map(Q, new["weight_centers"]))
    assert old["rational_preconditioner"] == new["rational_preconditioner"]
    iv, point = checker.iv, checker.point
    x = [point(1) + iv.mpf([-1, 1]) * point(radius) for _ in range(6)]
    _, _, seed_box, mass_box = checker.tools.replay.system(
        expected_seeds, expected_masses, list(map(Q, new["z"])), list(map(Q, new["target"])), new["controls"], x)
    assert all(v.a > 0 for row in seed_box for v in row) and all(v.a > 0 for v in mass_box)
    A = checker.tools.monodromy(seed_box, mass_box, list(map(Q, new["q"])))
    inputs = graph["inputs"]
    free, dependent = inputs["free_coordinates"], inputs["dependent_coordinates"]
    assert free == [0, 1, 2, 3, 4, 5, 8] and dependent == [6, 7, 9]
    assert inputs["stable_dimension"] == 7 and inputs["stable_power"] == inputs["inverse_power"] == 4
    assert inputs["parameter_radius_exponent"] == 100 and inputs["interval_decimal_digits"] == 250
    order = free + dependent
    P = [[A[i][j] for j in order] for i in order]
    A11, A12 = [row[:7] for row in P[:7]], [row[7:] for row in P[:7]]
    A21, A22 = [row[:7] for row in P[7:]], [row[7:] for row in P[7:]]
    H0 = [[Q(v) for v in row] for row in inputs["H0"]]
    C = [[Q(v) for v in row] for row in inputs["riccati_preconditioner"]]
    Cu = [[Q(v) for v in row] for row in inputs["quotient_inverse_preconditioner"]]
    rH = Q(inputs["radius"])
    assert rH == Q(1, 10**70)
    assert len(H0) == 3 and all(len(row) == 7 for row in H0)
    assert len(C) == 21 and all(len(row) == 21 for row in C)
    assert len(Cu) == 3 and all(len(row) == 3 for row in Cu)
    add, sub, mul, imat, norm = checker.add, checker.sub, checker.mul, checker.imatrix, checker.norm
    Hp = imat(H0)
    Hb = [[point(v) + iv.mpf([-1, 1]) * point(rH) for v in row] for row in H0]
    G = add(A11, mul(A12, Hb))
    U = sub(A22, mul(Hb, A12))
    F = sub(add(A21, mul(A22, Hp)), mul(Hp, add(A11, mul(A12, Hp))))
    derivative = [[(U[i][a] if j == b else point(0)) - (G[b][j] if i == a else point(0))
                   for a in range(3) for b in range(7)] for i in range(3) for j in range(7)]
    eta = norm(sub(checker.identity(21), mul(imat(C), derivative)))
    displacement = norm(mul(imat(C), [[v] for row in F for v in row]))
    assert eta < Q(1, 2) and displacement + eta * rH < rH
    stable = norm(checker.power(G, 4))
    assert stable < Q(1, 2)
    etaU = norm(sub(checker.identity(3), mul(U, imat(Cu))))
    assert etaU < Q(1, 2)
    inverse_error = norm(imat(Cu)) * etaU / (1 - etaU)
    inverse_box = [[point(v) + iv.mpf([-1, 1]) * point(inverse_error) for v in row] for row in Cu]
    expanding = norm(checker.power(inverse_box, 4))
    assert expanding < Q(1, 2)
    result = {"status": "PASS", "started_utc": started,
              "stopped_utc": datetime.now(timezone.utc).isoformat(),
              "shape": [12, 6], "period": 6, "parameter_unknowns": 6, "riccati_unknowns": 21,
              "solver": None, "solver_variables": 0, "solver_assertions": 0,
              "interval_decimal_digits": 250, "mpmath_version": checker.tools.mm.__version__,
              "source_and_refined_physical_models_identical": True,
              "refined_cube_strictly_contained_in_old_unique_root_cube": True,
              "stable_dimension": 7, "unstable_dimension": 3,
              "current_projection_surjective": True,
              "bounds": {"riccati_derivative": str(eta), "riccati_displacement": str(displacement),
                         "stable_fourth_power": str(stable), "quotient_inverse_residual": str(etaU),
                         "inverse_error": str(inverse_error), "inverse_fourth_power": str(expanding)},
              "hashes": {str(p.relative_to(ROOT)): sha(p) for p in
                         (old_path, new_path, graph_path, SOURCE, helper,
                          ROOT / "code/24x6/nondegenerate_cycle/check_stable_graph.py",
                          ROOT / "code/24x6/nondegenerate_cycle/check.py",
                          ROOT / "code/mx6/seed_parameter_six_cycle/check.py", Path(__file__))},
              "scope": "Saved interval17e282 physical root and linear stable graph only. Separate compact93f6 model and nonlinear persistence/formalization statuses are not inferred."}
    (DEST / "AGENT4_GRAPH_REPLAY.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({k: v for k, v in result.items() if k != "bounds"}))


if __name__ == "__main__":
    main()
