#!/usr/bin/env python3
"""Finite read-only guarded12-to6 evaluator audit; no corrector or search.

The reference differentiates raw positive quotients with exact Fraction
forward algebra.  The guarded q2 derivative is q2-(1+2^-20), directly in
physical coordinates, independent of the production logarithmic decoder.
"""
import ast
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import importlib.util
import json
from pathlib import Path
import sys

import mpmath as mp

ROOT = Path(__file__).resolve().parents[3]
sys.dont_write_bytecode = True
sys.path.insert(0, str(ROOT / "code/general"))
import remove_six_row_blocks_from_twelve as production

spec = importlib.util.spec_from_file_location("agent4_raw_dual", Path(__file__).with_name("audit_flexible.py"))
reference = importlib.util.module_from_spec(spec)
spec.loader.exec_module(reference)
Dual = reference.Dual
number = reference.number


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def raw(seeds0, masses0, q0, kept, seed, mass, q, parameter):
    floor = Q(1) + Q(1, 2**20)
    controls = [0, 1, 2, 3, 5]
    qd = [Dual(v) for v in q]
    for h, j in enumerate(controls):
        qd[j] = Dual(q[j], {6 + h: q[j] - floor if j == 2 else q[j]})
    z = [qd[(j + 1) % 6] * qd[(j + 1) % 6] / qd[(j + 2) % 6] for j in range(6)]
    ratios = [z[j] / qd[j] for j in range(6)]
    target = [v / sum(ratios) for v in ratios]
    z0 = [q0[(j + 1) % 6]**2 / q0[(j + 2) % 6] for j in range(6)]
    ratios0 = [z0[j] / q0[j] for j in range(6)]
    scale = [v / sum(ratios0) for v in ratios0]
    total = [Dual(0) for _ in range(6)]
    for b in range(2):
        if b == kept:
            sd = [Dual(1)] + [Dual(seed[j], {j - 1: seed[j]}) for j in range(1, 6)]
            md = Dual(mass, {5: mass})
        else:
            sd = [Dual(v) for v in seeds0[b]]
            md = Dual((1 - parameter) * masses0[b])
        for shift in range(6):
            numerator = [sd[(j - shift) % 6] * z[j] for j in range(6)]
            denominator = sum(numerator)
            for j in range(6):
                total[j] += md * numerator[j] / denominator / 6
    return [(total[j] - target[j]) / scale[j] for j in range(6)]


def main():
    started = datetime.now(timezone.utc).isoformat()
    mp.mp.dps = 180
    source = ROOT / "results/12x6/seed_parameter_six_cycle/interval_certificate.json"
    data = json.loads(source.read_text())
    seeds0 = [[Q(v) for v in row] for row in data["seed_centers"]]
    seeds0 = [[v / row[0] for v in row] for row in seeds0]
    masses0, q0 = [list(map(Q, data[k])) for k in ("weight_centers", "q")]
    driver = production.driver
    old_driver_path = ROOT / ".work/runtime_sources/remove_six_row_blocks_unanchored-994b8ee8975bca9bb95c7bd3f3fc7c6151e60694561447ff94fff2fae9955f0a.py"
    old_ast = ast.parse(old_driver_path.read_text())
    new_ast = ast.parse(Path(driver.__file__).read_text())
    for name in ("log_coordinates", "profile", "evaluate"):
        old = next(node for node in old_ast.body if isinstance(node, ast.FunctionDef) and node.name == name)
        new = next(node for node in new_ast.body if isinstance(node, ast.FunctionDef) and node.name == name)
        assert ast.dump(old, include_attributes=False) == ast.dump(new, include_attributes=False)
    cases, nres, njac, max_error = [], 0, 0, mp.mpf(0)
    for kept in (0, 1):
        config, initial = production.prepare(data, [kept], [0, 1, 2, 3, 5])
        assert config["removed"] == [1 - kept] and config["seed_count"] == 6
        assert len(initial) == 11 and config["anchor"] is None
        assert all(abs(a - number(b)) / max(1, abs(number(b))) < mp.mpf("1e-160")
                   for a, b in zip(driver.previous.profile(config, initial), q0))
        for mode in ("source", "perturbed", "guard-near-floor-and-q5-below-one"):
            seed, mass, q = seeds0[kept][:], masses0[kept], q0[:]
            if mode != "source":
                seed = [Q(1)] + [v * Q(j + 3, j + 2) for j, v in enumerate(seed[1:], 1)]
                mass *= Q(5, 4)
                for h, j in enumerate(config["controls"]):
                    q[j] *= Q(h + 5, h + 4)
            if mode == "guard-near-floor-and-q5-below-one":
                q[2] = Q(1) + Q(1, 2**20) + Q(1, 2**10)
                q[5] = Q(7, 10)
            values = [mp.log(number(v)) for v in seed[1:]] + [mp.log(number(mass))]
            values += [mp.log(number(q[j] - (Q(1) + Q(1, 2**20)))) if j == 2
                       else mp.log(number(q[j])) for j in config["controls"]]
            assert all(abs(a - number(b)) / max(1, abs(number(b))) < mp.mpf("1e-160")
                       for a, b in zip(driver.profile(config, values), q))
            for parameter in (Q(0), Q(1, 3), Q(1)):
                _, residual, jacobian = driver.evaluate(config, values, number(parameter))
                exact = raw(seeds0, masses0, q0, kept, seed, mass, q, parameter)
                assert jacobian.rows == len(exact) == 6 and jacobian.cols == 11
                for row, value in enumerate(exact):
                    err = abs(residual[row] - number(value.value)) / max(1, abs(number(value.value)))
                    max_error = max(max_error, err)
                    assert err < mp.mpf("1e-130")
                    nres += 1
                    for h in range(11):
                        wanted = number(value.derivative.get(h, Q(0)))
                        err = abs(jacobian[row, h] - wanted) / max(1, abs(wanted))
                        max_error = max(max_error, err)
                        assert err < mp.mpf("1e-130")
                        njac += 1
                cases.append({"keep": kept, "mode": mode, "parameter": str(parameter)})
    result = {"status": "PASS", "started_utc": started,
              "stopped_utc": datetime.now(timezone.utc).isoformat(),
              "shape_at_endpoint": [6, 6], "source_shape": [12, 6], "period": 6,
              "cases": cases, "residual_entries": nres, "jacobian_entries": njac,
              "variables": 11, "equations": 6, "precision_decimal_digits": 180,
              "comparison_tolerance": "1e-130 relative plus absolute",
              "maximum_error": str(max_error),
              "reference": "Exact Fraction raw quotient forward derivatives; guarded physical q2 derivative q2-floor",
              "old_and_new_decoder_profile_evaluator_asts_identical": True,
              "solver": None, "solver_variables": 0, "solver_assertions": 0,
              "hashes": {str(p.relative_to(ROOT)): sha(p) for p in
                         (source, Path(production.__file__), Path(driver.__file__),
                          ROOT / "code/general/remove_six_row_blocks_flexible.py",
                          old_driver_path, Path(__file__), Path(reference.__file__))},
              "scope": "Read-only finite numerical evaluator audit. No corrector/continuation was called; no six-row existence or nonexistence follows."}
    dest = ROOT / "results/mx6/row_block_removal/AGENT4_TWELVE_UNANCHORED_REPLAY.json"
    dest.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result))


if __name__ == "__main__":
    main()
