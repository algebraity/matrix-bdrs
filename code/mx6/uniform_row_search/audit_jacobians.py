#!/usr/bin/env python3
"""Audit the guidance residual/Jacobian against exact rational quotient rules.

No continuation worker is launched. The production core function is loaded
from its AST and evaluated at fixed positive data. The independent reference
uses exact Fractions and raw numerator/denominator differentiation.
"""
import ast
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import importlib.util
import json
from pathlib import Path
import sys
from types import SimpleNamespace

import mpmath as mp

ROOT = Path(__file__).resolve().parents[3]
SOURCE = ROOT/"code/general/six_column_uniform_row_search.py"
sys.path.insert(0, str(SOURCE.parent))
spec = importlib.util.spec_from_file_location("uniform_guidance", SOURCE)
production = importlib.util.module_from_spec(spec)
spec.loader.exec_module(production)
tree = ast.parse(SOURCE.read_text())
main_node = next(node for node in tree.body if isinstance(node, ast.FunctionDef) and node.name == "main")
core_node = next(node for node in main_node.body if isinstance(node, ast.FunctionDef) and node.name == "core")
CORE = compile(ast.fix_missing_locations(ast.Module(body=[core_node], type_ignores=[])), str(SOURCE), "exec")


def raw_block(seed, z, q_controls):
    d = len(seed)
    B = [Q(0)]*6
    ds = [[Q(0)]*(d-1) for _ in range(6)]
    dq = [[Q(0)]*len(q_controls) for _ in range(6)]
    for i in range(d):
        numerator = [seed[(j-i) % d]*z[j] for j in range(6)]
        denominator = sum(numerator)
        for j in range(6):
            B[j] += numerator[j]/denominator/d
        for h in range(1, d):
            derivative = [numerator[j]*int((j-i) % d == h) for j in range(6)]
            total_derivative = sum(derivative)
            for j in range(6):
                ds[j][h-1] += (derivative[j]*denominator-numerator[j]*total_derivative)/denominator**2/d
        for h, control in enumerate(q_controls):
            derivative = [numerator[j]*(2*int((j+1) % 6 == control)-int((j+2) % 6 == control)) for j in range(6)]
            total_derivative = sum(derivative)
            for j in range(6):
                dq[j][h] += (derivative[j]*denominator-numerator[j]*total_derivative)/denominator**2/d
    return B, ds, dq


def number(q):
    return mp.mpf(q.numerator)/q.denominator


def main():
    start = datetime.now(timezone.utc).isoformat()
    mp.mp.dps = 160
    records = []
    max_error = mp.mpf(0)
    for m, path in ((18, "rational_newton_certificate.json"), (44, "interval_certificate.json")):
        source = ROOT/f"results/{m}x6/seed_parameter_six_cycle"/path
        data = json.loads(source.read_text())
        initial = [list(map(Q, row)) for row in data["seed_centers"]]
        initial = [[v/seed[0] for v in seed] for seed in initial]
        layout = list(map(len, initial))
        assert sum(layout) == m
        q_base = list(map(Q, data["q"]))
        controls = [0, 1, 3]
        q = q_base[:]
        for j in controls:
            q[j] *= Q(21+j, 20+j)
        seeds = [[seed[0]]+[v*Q(101+b+h, 100+b+h) for h, v in enumerate(seed[1:])]
                 for b, seed in enumerate(initial)]
        z = [q[(j+1) % 6]**2/q[(j+2) % 6] for j in range(6)]
        ratios = [z[j]/q[j] for j in range(6)]
        p = [v/sum(ratios) for v in ratios]
        z_base = [q_base[(j+1) % 6]**2/q_base[(j+2) % 6] for j in range(6)]
        ratios_base = [z_base[j]/q_base[j] for j in range(6)]
        scales = [v/sum(ratios_base) for v in ratios_base]
        old_weights = list(map(Q, data["weight_centers"]))
        total = sum(old_weights)
        old_weights = [v/total for v in old_weights]
        uniform_weights = [Q(d, m) for d in layout]
        current_blocks = [raw_block(seed, z, controls) for seed in seeds]
        baseline_blocks = [raw_block(seed, z, controls) for seed in initial]
        seed_count = sum(d-1 for d in layout)
        values = [mp.log(number(v)) for seed in seeds for v in seed[1:]]
        values += [mp.log(number(q[j])) for j in controls]
        dp = [[Q(0)]*3 for _ in range(6)]
        for h, control in enumerate(controls):
            log_derivative = [2*int((j+1) % 6 == control)-int((j+2) % 6 == control)-int(j == control) for j in range(6)]
            denominator_derivative = sum(p[j]*log_derivative[j] for j in range(6))
            for j in range(6):
                dp[j][h] = p[j]*(log_derivative[j]-denominator_derivative)
        for route in ("response", "masses"):
            for parameter in (Q(1, 3), Q(1)):
                weights = ([(1-parameter)*a+parameter*b for a, b in zip(old_weights, uniform_weights)]
                           if route == "masses" else uniform_weights)
                assert min(weights) > 0 and sum(weights) == 1
                exact_residual = []
                exact_J = [[Q(0)]*len(values) for _ in range(5)]
                for j in range(5):
                    current = sum(w*block[0][j] for w, block in zip(weights, current_blocks))
                    baseline = sum(w*block[0][j] for w, block in zip(uniform_weights, baseline_blocks))
                    exact_residual.append((current-p[j] if route == "masses"
                                           else current-(1-parameter)*baseline-parameter*p[j])/scales[j])
                    offset = 0
                    for d, w, block in zip(layout, weights, current_blocks):
                        for h in range(d-1):
                            exact_J[j][offset+h] = w*block[1][j][h]/scales[j]
                        offset += d-1
                    for h in range(3):
                        current_q = sum(w*block[2][j][h] for w, block in zip(weights, current_blocks))
                        baseline_q = sum(w*block[2][j][h] for w, block in zip(uniform_weights, baseline_blocks))
                        exact_J[j][seed_count+h] = ((current_q-dp[j][h]) if route == "masses"
                            else current_q-(1-parameter)*baseline_q-parameter*dp[j][h])/scales[j]
                env = {"mp": mp, "number": number, "q_base": q_base, "q_controls": controls,
                       "seed_count": seed_count, "layout": layout, "initial": initial,
                       "initial_weights": list(map(number, old_weights)), "weights": list(map(number, uniform_weights)),
                       "scale": list(map(number, scales)), "args": SimpleNamespace(path=route, q_jacobian="analytic"),
                       "response_q_jacobian": production.response_q_jacobian}
                exec(CORE, env)
                _, observed_residual, observed_J = env["core"](values, number(parameter))
                errors = [abs(observed_residual[j]-number(exact_residual[j])) for j in range(5)]
                errors += [abs(observed_J[j, h]-number(exact_J[j][h])) for j in range(5) for h in range(len(values))]
                error = max(errors)
                assert error < mp.mpf("1e-135")
                max_error = max(max_error, error)
                records.append({"shape": [m, 6], "route": route, "parameter": str(parameter),
                    "jacobian_entries_checked": 5*len(values), "residual_entries_checked": 5,
                    "maximum_absolute_error": mp.nstr(error, 12),
                    "source_certificate_sha256": hashlib.sha256(source.read_bytes()).hexdigest()})
    print(json.dumps({"status": "PASS", "started_utc": start,
        "stopped_utc": datetime.now(timezone.utc).isoformat(), "period": 6,
        "source_sha256": hashlib.sha256(SOURCE.read_bytes()).hexdigest(),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "reference_arithmetic": "unbounded exact Fraction raw quotient differentiation",
        "implementation_decimal_digits": 160, "implementation_mpmath_version": mp.__version__,
        "maximum_absolute_error": mp.nstr(max_error, 12), "cases": records,
        "solver": "none; fixed function evaluations only", "solver_variables": 0, "solver_assertions": 0,
        "interval_precision": "not used", "scope": "Guidance Jacobian/model audit only; no root or orbit certified"}), flush=True)


if __name__ == "__main__":
    main()
