#!/usr/bin/env python3
"""Independent exact semantic checks of the structured production seed pool."""
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import importlib.util
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
PRODUCTION = ROOT/"code/general/embedded_four_cycle_search.py"
sys.path.insert(0, str(PRODUCTION.parent))
spec = importlib.util.spec_from_file_location("embedded_pool", PRODUCTION)
pool = importlib.util.module_from_spec(spec)
spec.loader.exec_module(pool)


def independent_response(block, z):
    d, entries = block[:2]
    values = [Q(v) for v in entries] if len(block) == 3 else [Q(2)**v for v in entries]
    K = [[values[(j-i) % d] if j < 4 else values[-1] for j in range(6)] for i in range(d)]
    D = [sum((K[i][j]/sum(K[i][h]*z[h] for h in range(6)) for i in range(d)), Q(0))/d
         for j in range(6)]
    raw = [z[j]*D[j] for j in range(6)]
    return raw[:4]+[raw[4]+raw[5]], D


def rank(columns):
    basis = {}
    for column in columns:
        v = column[:]
        for pivot, row in basis.items():
            v = [x-v[pivot]*y for x, y in zip(v, row)]
        nz = next((i for i, x in enumerate(v) if x), None)
        if nz is not None:
            lead = v[nz]
            basis[nz] = [x/lead for x in v]
        if len(basis) == 5:
            break
    return len(basis)


def main():
    start = datetime.now(timezone.utc).isoformat()
    profiles = [[14, 13, 0, 9], [10, 0, 6, 11], [10, 0, 7, 12], [9, 0, 6, 10]]
    results = []
    for profile in profiles:
        q = [Q(2)**v for v in profile]+[Q(1), Q(1)]
        z, alpha, target = pool.setup(q)
        blocks = pool.structured_blocks(z, target)
        assert len(blocks) == 9*2*2*5 == 180
        columns = []
        channels = {"pure_Q1": 0, "pure_Q2": 0}
        for offset in range(0, len(blocks), 5):
            seed = list(map(Q, blocks[offset][1][:-1]))
            assert all(block[:1] == (4,) and block[2] == "rational" for block in blocks[offset:offset+5])
            assert all(list(map(Q, block[1][:-1])) == seed for block in blocks[offset:offset+5])
            A = sum(seed)
            B = seed[0]-seed[1]+seed[2]-seed[3]
            C, D = seed[0]-seed[2], seed[1]-seed[3]
            q1, q2 = A*B*C*D, C*D*(D*D-C*C)
            assert (q1 != 0 and q2 == 0) or (q1 == 0 and q2 != 0)
            channels["pure_Q1" if q1 else "pure_Q2"] += 1
            fixed_responses = []
            for block in blocks[offset:offset+5]:
                values = list(map(Q, block[1]))
                assert min(values) > 0
                result, gradient = independent_response(block, z)
                assert pool.response(block, z) == result and sum(result) == 1
                fixed_term = values[-1]*(z[4]+z[5])
                L = [sum(seed[(j-i) % 4]*z[j] for j in range(4)) for i in range(4)]
                phi = sum((fixed_term/(v+fixed_term) for v in L), Q(0))/4
                assert phi == result[-1]
                if q1 == 0:
                    assert gradient[0]-gradient[1]+gradient[2]-gradient[3] == 0
                fixed_responses.append(phi)
                columns.append(result)
            assert fixed_responses == sorted(fixed_responses)
            assert fixed_responses[0] < target[-1] < fixed_responses[-1]
            assert fixed_responses[1] <= target[-1] <= fixed_responses[-2]
        assert channels == {"pure_Q1": 18, "pure_Q2": 18}
        assert rank(columns) == 5
        # Exercise the unchanged legacy interpretation across periods/spreads.
        legacy = [(1, [0, e]) for e in (-40, 0, 40)]
        legacy += [(d, list(range(0, d+1))) for d in (2, 4)]
        for block in legacy:
            assert pool.response(block, z) == independent_response(block, z)[0]
        results.append({"moving_q_exponents": profile, "structured_blocks": len(blocks),
                        "orientation_groups": channels, "response_linear_rank": 5,
                        "fixed_target_strictly_bracketed_groups": 36})
    print(json.dumps({"status": "PASS", "started_utc": start,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "source_sha256": hashlib.sha256(PRODUCTION.read_bytes()).hexdigest(),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "arithmetic": "unbounded exact Fraction", "solver": "none",
        "solver_variables": 0, "solver_assertions": 0, "interval_precision": "not used",
        "columns": 6, "period": 4, "cases": results,
        "scope": "Exact model/generator semantic audit; no feasibility, periodic orbit or global exclusion claim"}), flush=True)


if __name__ == "__main__":
    main()
