#!/usr/bin/env python3
"""Exact direct-model and initialization audit without a solve or worker."""
import ast
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
from types import SimpleNamespace

import mpmath as mp
import audit_jacobians as audited

ROOT = Path(__file__).resolve().parents[3]
SOURCE = ROOT/"code/general/six_column_uniform_row_search.py"
BATCH = ROOT/"code/mx6/uniform_row_search/run_direct_batch.py"


def main():
    start = datetime.now(timezone.utc).isoformat()
    mp.mp.dps = 160
    q = list(map(Q, (256, 8192, 32768, 2048, 1, 4)))
    seeds = [list(map(Q, row)) for row in ((1,3,5,7,11,13), (1,2,4,8,16,32), (1,5,2,9,3,7))]
    layout, controls, seed_count = [6, 6, 6], [0, 1, 3], 15
    z = [q[(j+1) % 6]**2/q[(j+2) % 6] for j in range(6)]
    raw_target = [z[j]/q[j] for j in range(6)]
    p = [v/sum(raw_target) for v in raw_target]
    blocks = [audited.raw_block(seed, z, controls) for seed in seeds]
    values = [mp.log(audited.number(v)) for seed in seeds for v in seed[1:]]
    values += [mp.log(audited.number(q[j])) for j in controls]
    reference = [((sum(block[0][j] for block in blocks)/3)-p[j])/p[j] for j in range(5)]
    reference_J = [[Q(0)]*18 for _ in range(5)]
    for j in range(5):
        for b, block in enumerate(blocks):
            for h in range(5):
                reference_J[j][5*b+h] = block[1][j][h]/3/p[j]
        for h, control in enumerate(controls):
            dr = [2*int((l+1) % 6 == control)-int((l+2) % 6 == control)-int(l == control) for l in range(6)]
            dp = p[j]*(dr[j]-sum(p[l]*dr[l] for l in range(6)))
            reference_J[j][15+h] = (sum(block[2][j][h] for block in blocks)/3-dp)/p[j]
    env = {"mp": mp, "number": audited.number, "q_base": q, "q_controls": controls,
           "seed_count": seed_count, "layout": layout, "initial": [[Q(1)]*6]*3,
           "initial_weights": [], "weights": [mp.mpf(1)/3]*3,
           "scale": list(map(audited.number, p)),
           "args": SimpleNamespace(path="direct", q_jacobian="analytic"),
           "response_q_jacobian": audited.production.response_q_jacobian}
    exec(audited.CORE, env)
    direct_outputs = [env["core"](values, mp.mpf(t)) for t in (0, Q(1,3), 1)]
    assert all(out[1] == direct_outputs[0][1] and out[2] == direct_outputs[0][2] for out in direct_outputs)
    _, observed, J = direct_outputs[-1]
    errors = [abs(observed[j]-audited.number(reference[j])) for j in range(5)]
    errors += [abs(J[j,h]-audited.number(reference_J[j][h])) for j in range(5) for h in range(18)]
    maximum_error = max(errors)
    assert maximum_error < mp.mpf('1e-135')

    # Run only the actual initialization AST, stopping before core/correct.
    tree = ast.parse(SOURCE.read_text())
    main_node = next(n for n in tree.body if isinstance(n, ast.FunctionDef) and n.name == 'main')
    begin = next(i for i, n in enumerate(main_node.body)
                 if isinstance(n, ast.Assign) and any(isinstance(t, ast.Attribute) and t.attr == 'dps' for t in n.targets))
    end = next(i for i, n in enumerate(main_node.body) if isinstance(n, ast.FunctionDef) and n.name == 'core')
    prefix = compile(ast.fix_missing_locations(ast.Module(body=main_node.body[begin:end], type_ignores=[])), str(SOURCE), 'exec')
    initialization_count = 0
    for m in (18, 30, 42, 44, 48):
        path = (ROOT/'results/24x6/rotating_six_cycle/witness.json' if m == 18 else
                ROOT/f'results/{m}x6/seed_parameter_six_cycle/interval_certificate.json')
        old = json.loads(path.read_text())
        for exponent in (3, 6, 15, 30):
            args = SimpleNamespace(source=path, rows=m, dps=160, rng_seed=3001+exponent,
                seed_jitter_exponents=8, q_max_exponent=exponent, q_jitter_exponents=12,
                path='direct', residual_digits=None, max_attempts=1)
            initialization = dict(audited.production.__dict__)
            initialization['args'] = args
            exec(prefix, initialization)
            base = initialization['q_base']
            recorded_exponents = initialization['q_exponents']
            assert base == [Q(2)**e for e in recorded_exponents]
            for j in (2, 4, 5):
                old_max = max(old['q_exponents'])
                scaled = (old['q_exponents'][j]*exponent+old_max//2)//old_max
                assert base[j] == Q(2)**scaled
            assert base[2] != base[4] and base[2] != base[5]
            initial = initialization['initial']
            assert all(seed[0] == 1 and min(seed)>0 for seed in initial)
            assert sum(map(len, initial)) == m
            initialization_count += 1
    print(json.dumps({"status": "PASS", "started_utc": start,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "source_sha256": hashlib.sha256(SOURCE.read_bytes()).hexdigest(),
        "batch_sha256": hashlib.sha256(BATCH.read_bytes()).hexdigest(),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "direct_parameters_checked": ["0", "1/3", "1"],
        "direct_parameter_invariance": True, "direct_jacobian_entries": 90,
        "direct_residual_entries": 5, "initializations_checked": initialization_count,
        "implementation_decimal_digits": 160, "reference_arithmetic": "exact Fraction raw quotient derivatives",
        "maximum_absolute_error": mp.nstr(maximum_error, 12),
        "solver": "none; no correction or continuation executed", "solver_variables": 0, "solver_assertions": 0,
        "scope": "Guidance direct branch and positive/full-period initialization audit only"}), flush=True)


if __name__ == '__main__':
    main()
