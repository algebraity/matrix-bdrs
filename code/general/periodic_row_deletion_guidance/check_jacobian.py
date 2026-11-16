#!/usr/bin/env python3
"""Independently differentiate generic row-deletion guidance residuals.

The raw evaluator reconstructs physical parameters and all six quotient
steps without using the search model's derivatives or log-step helper.
These high-precision checks validate guidance code, not a root certificate.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sys

import mpmath as mp

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "code/general"))
import periodic_row_kernel_controls as frozen_six
import periodic_row_kernel_controls_generic as model


def utc():
    return datetime.now(timezone.utc).isoformat()


def number(x):
    q = Q(x)
    return mp.mpf(q.numerator) / q.denominator


def raw_residual(base, c, group, background, values):
    m, n = len(base), len(c)
    d, state_dim = n - 1, 2 * (n - 1)
    K = [row[:] for row in base]
    offset = state_dim + len(group) - 1
    for a, i in enumerate(group):
        for j in range(d):
            K[i][j] *= mp.exp(values[offset + d * a + j])
    unnormalized = [mp.exp(values[state_dim + a]) for a in range(len(group) - 1)]
    unnormalized.append(mp.mpf(1))
    r = background[:]
    for a, i in enumerate(group):
        r[i] = (1 - sum(background)) * unnormalized[a] / sum(unnormalized)
    cur, prev = values[:d], values[d:state_dim]
    for _ in range(6):
        z = [mp.exp(2 * a - b) for a, b in zip(cur, prev)] + [mp.mpf(1)]
        den = [sum(K[i][j] * z[j] for j in range(n)) for i in range(m)]
        D = [sum(r[i] * K[i][j] / den[i] for i in range(m)) for j in range(n)]
        nxt = [mp.log(c[j] * D[-1] / (c[-1] * D[j])) for j in range(d)]
        cur, prev = nxt, cur
    return [a - b for a, b in zip(cur + prev, values[:state_dim])]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    assert not args.output.exists()
    mp.mp.dps = 150
    started = utc()
    cases = [
        ("12x5/compact_state_six_cycle", 1, Q(3, 8)),
        ("12x5/weighted_column_six_cycle", 1, Q(1)),
        ("7x6/compact_state_six_cycle", 0, Q(3, 8)),
    ]
    records, entries, worst = [], 0, mp.mpf(0)
    for folder, removed, parameter in cases:
        source = ROOT / "results" / folder / "interval_certificate.json"
        raw = source.read_bytes()
        data = json.loads(raw)
        base = [[number(x) for x in row] for row in data["kernel"]]
        r0, c = list(map(number, data["row_marginals"])), list(map(number, data["column_marginals"]))
        m, n = len(r0), len(c)
        d, state_dim = n - 1, 2 * (n - 1)
        group = [i for i in range(m) if i != removed]
        t = number(parameter)
        background = [(1 - t) * r0[i] if i == removed else mp.mpf(0) for i in range(m)]
        values = [mp.log(number(x)) for x in data["state_centers"]]
        values += [mp.log(r0[i] / r0[group[-1]]) for i in group[:-1]]
        values += [mp.mpf(0)] * (d * len(group))
        values = [x + mp.mpf(k % 5 - 2) / 1000 for k, x in enumerate(values)]
        _, F, J, _, r, K = model.evaluate(base, c, group, background, values)
        assert len(values) == n * len(group) + 2 * n - 3
        assert J.rows == state_dim and J.cols == len(values)
        direct = raw_residual(base, c, group, background, values)
        assert max(abs(F[i] - direct[i]) for i in range(state_dim)) < mp.mpf("1e-125")
        assert min(r[i] for i in group) > 0
        assert abs(sum(r) - 1) < mp.mpf("1e-145")
        assert r[removed] == background[removed]
        assert all(K[i][-1] == base[i][-1] for i in range(m))
        if n == 6:
            previous = frozen_six.evaluate(base, c, group, background, values)
            assert max(abs(F[i] - previous[1][i]) for i in range(state_dim)) < mp.mpf("1e-140")
            assert max(abs(J[i, k] - previous[2][i, k])
                       for i in range(state_dim) for k in range(len(values))) < mp.mpf("1e-140")
        for k in range(len(values)):
            for i in range(state_dim):
                def scalar(value):
                    trial = values[:]
                    trial[k] = value
                    return raw_residual(base, c, group, background, trial)[i]
                derivative = mp.diff(scalar, values[k])
                error = abs(derivative - J[i, k])
                worst = max(worst, error)
                assert error < mp.mpf("1e-125") * (1 + abs(derivative)), (folder, i, k, error)
                entries += 1
        records.append({"source": str(source.relative_to(ROOT)), "source_sha256": hashlib.sha256(raw).hexdigest(),
                        "source_shape": [m, n], "target_shape": [len(group), n],
                        "removed_row": removed, "parameter": str(parameter),
                        "variables": len(values), "equations": state_dim,
                        "entries_checked": state_dim * len(values),
                        "frozen_six_column_equivalence": n == 6})
        print(json.dumps({"event": "case_pass", **records[-1]}), flush=True)
    result = {"status": "PASS", "started_utc": started, "stopped_utc": utc(),
              "dps": mp.mp.dps, "mpmath_version": mp.__version__, "entries_checked": entries,
              "worst_absolute_derivative_error": str(worst), "cases": records,
              "hashes": {str(p.relative_to(ROOT)): hashlib.sha256(p.read_bytes()).hexdigest() for p in
                         [Path(__file__), Path(model.__file__), ROOT / "code/general/remove_rows_generic.py",
                          Path(frozen_six.__file__)]},
              "scope": "Independent full raw quotient/log Jacobians and six-column equivalence; numerical guidance audit, no new root or exclusion"}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result), flush=True)


if __name__ == "__main__":
    main()
