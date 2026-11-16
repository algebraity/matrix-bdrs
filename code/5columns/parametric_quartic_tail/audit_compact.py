#!/usr/bin/env python3
"""Independent convolution/Horner replay of the frozen tiny quadratic vector.

Only Agent4's hash-pinned polynomial arithmetic is reused; no production
checker, old coefficient data, SymPy or solver is imported.
"""
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import importlib.util
import json
from pathlib import Path
import platform

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT / "results/5columns/parametric_quartic_tail"
HELPER = Path(__file__).with_name("audit.py")
HELPER_SHA = "7c876c726ecd399ba415863d7c07dd5d33de48f6308871355b31051f9dc45d46"
assert hashlib.sha256(HELPER.read_bytes()).hexdigest() == HELPER_SHA
spec = importlib.util.spec_from_file_location("agent4_integer_polynomials", HELPER)
ops = importlib.util.module_from_spec(spec)
spec.loader.exec_module(ops)


def utc():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def main():
    started = utc()
    path = DEST / "compact_certificate.json"
    raw = path.read_bytes()
    pin = "cbc5a1f753e8d6072782ca48ff3424d4e2ae066c9f2188b5a51afb4460015fad"
    assert hashlib.sha256(raw).hexdigest() == pin
    data = json.loads(raw)
    assert data["threshold"] == 4096 and data["multiplier_degree"] == 0
    assert data["q"] == ["2*t", "t", "1", "t/8", "1"]
    assert data["c"] == ["1/6"] * 4 + ["1/3"]
    values = [[-192], [8000, 1920, 1], [-523456], [896, 128], [320]]
    assert data["separator_coefficients_ascending"] == values
    Y = [{d: c for d, c in enumerate(row) if c} for row in values]
    Z = [{3: 128}, {0: 1024}, {2: 1}, {2: 512}, {1: 128}]
    assert data["scaled_input_monomials"] == [[128, 3], [1024, 0], [1, 2], [512, 2], [128, 1]]
    forms = []
    for row in range(4):
        form = {}
        for j in range(5):
            index = (j - row) % 4 if j < 4 else 4
            m = tuple(int(k == index) for k in range(5))
            form[m] = Z[j]
        forms.append(form)
    features = []
    for j in range(5):
        N = {}
        for row in range(4):
            index = (j - row) % 4 if j < 4 else 4
            m = tuple(int(k == index) for k in range(5))
            term = {m: Z[j]}
            for other in range(4):
                if other != row:
                    term = ops.seed_times(term, forms[other])
            N = ops.seed_plus(N, term)
        features.append(N)
    powers = list(ops.compositions(4, 5))
    assert len(powers) == 70
    coefficients = {m: ops.plus(*(ops.times(Y[j], features[j].get(m, {})) for j in range(5)))
                    for m in powers}
    assert all(coefficients[ops.rotate(m)] == p for m, p in coefficients.items())
    central, checked = (1, 1, 1, 1, 0), 0
    for m, p in coefficients.items():
        if m == central:
            continue
        shifted = ops.translated(p, 4096)
        assert p and shifted.get(0, 0) > 0 and min(shifted.values()) >= 0
        checked += max(p) + 1
    assert checked == 727
    assert max(max(p, default=-1) for p in coefficients.values()) == 12
    S, A = ops.plus(*Z[:4]), ops.plus(*(ops.times(Z[j], Y[j]) for j in range(4)))
    assert A == {0: 8192000, 1: 1966080, 2: -63680, 3: 40960}
    assert [A.get(k, 0) for k in range(4)] == data["uniform_moving_polynomial_ascending"]
    shifted_A = ops.translated(A, 4096)
    assert min(shifted_A.values()) >= 0 and shifted_A[0] > 0
    uniform = ops.plus(*(p for m, p in coefficients.items() if m[4] == 0))
    assert uniform == ops.factor(4, ops.times(ops.power(S, 3), A))

    # Positive slope documents that this certificate does not need the old
    # decreasing-fiber condition. It is not assumed in the direct proof.
    slope_numerator = ops.plus(ops.times(S, Y[4]), ops.factor(-1, A))
    assert slope_numerator == {0: -7864320, 1: -1966080, 2: 227840}
    shifted_slope = ops.translated(slope_numerator, 4096)
    assert min(shifted_slope.values()) >= 0 and shifted_slope[0] > 0

    # Independent exact Laurent normalization from q,z,c.
    qs, qd = [Q(2), Q(1), Q(1), Q(1, 8), Q(1)], [1, 1, 0, 1, 0]
    zs, zd = [Q(1), Q(8), Q(1, 128), Q(4), Q(1)], [2, -1, 1, 1, 0]
    c = [Q(1, 6)] * 4 + [Q(1, 3)]
    numerators = [{zd[j] - qd[j] + 2: 768 * c[j] * zs[j] / qs[j]} for j in range(5)]
    assert numerators == [{3: 64}, {0: 1024}, {3: 1}, {2: 4096}, {2: 256}]
    D = ops.plus(*numerators)
    assert D == {0: 1024, 2: 4352, 3: 65}
    assert [D.get(k, 0) for k in range(4)] == data["target_denominator_polynomial_ascending"]
    T = ops.plus(*(ops.times(y, n) for y, n in zip(Y, numerators)))
    assert T == {0: 8192000, 1: 1966080, 2: 3752960, 3: -11456}
    assert [T.get(k, 0) for k in range(4)] == data["target_numerator_polynomial_ascending"]
    shifted_T = ops.translated(ops.factor(-1, T), 4096)
    assert min(shifted_T.values()) >= 0 and shifted_T[0] > 0
    T4 = ops.plus(T, ops.factor(-1, ops.times({2: 256}, Y[4])))
    assert T4 == {0: 8192000, 1: 1966080, 2: 3671040, 3: -11456}
    shifted_T4 = ops.translated(ops.factor(-1, T4), 4096)
    assert min(shifted_T4.values()) >= 0 and shifted_T4[0] > 0
    D4 = ops.plus(*numerators[:4])
    assert D4 == {0: 1024, 2: 4096, 3: 65}
    encoded = json.dumps([[list(m), [p.get(k, 0) for k in range(max(p, default=-1) + 1)]]
                          for m, p in sorted(coefficients.items())], separators=(",", ":")).encode()
    result = {
        "status": "PASS", "started_utc": started, "stopped_utc": utc(),
        "columns": [4, 5, 6], "period": 4, "real_parameter_region": "t>=4096",
        "solver": "none; independent sparse convolution and Horner translation",
        "solver_variables": 0, "solver_assertions": 0, "arithmetic": "unbounded integer/Fraction",
        "python": platform.python_version(), "interval_precision": "not used",
        "strict_noncentral_polynomials": 69, "translated_noncentral_positions_checked": checked,
        "maximum_coefficient_degree": 12, "uniform_and_target_cubics_matched": True,
        "pure_four_column_target_matched": True, "fiber_slope_strictly_positive_on_tail": True,
        "compact_certificate_sha256": pin, "helper_sha256": HELPER_SHA,
        "auditor_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "full_coefficient_polynomials_sha256": hashlib.sha256(encoded).hexdigest(),
        "verification": "Full independent finite signs and identities PASS; entire real tail uses audited direct cyclic quartic/phase theorem, specialized Lean pending",
        "scope": "Compact tail, marginal-strip/four-column/fixed-pair corollaries; old high-degree packet unchanged; no general convergence claim",
    }
    (DEST / "AGENT4_COMPACT_REPLAY.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result), flush=True)


if __name__ == "__main__":
    main()
