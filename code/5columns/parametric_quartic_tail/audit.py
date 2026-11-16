#!/usr/bin/env python3
"""Agent4 independent sparse-convolution/Horner audit of the real parameter tail.

The production checker uses625-choice expansion and binomial translation.
This implementation convolves four linear seed forms and composes the
translated polynomial by Horner's identity. No production code is imported.
"""
from collections import defaultdict
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import platform

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT / "results/5columns/parametric_quartic_tail"


def utc():
    return datetime.now(timezone.utc).isoformat(timespec="microseconds")


def plus(*polys):
    result = defaultdict(int)
    for poly in polys:
        for degree, value in poly.items():
            result[degree] += value
    return {d: c for d, c in result.items() if c}


def times(left, right):
    result = defaultdict(int)
    for d, a in left.items():
        for e, b in right.items():
            result[d + e] += a * b
    return {d: c for d, c in result.items() if c}


def factor(c, poly):
    return {d: c * v for d, v in poly.items() if c * v}


def power(poly, n):
    answer = {0: 1}
    for _ in range(n):
        answer = times(answer, poly)
    return answer


def translated(poly, threshold):
    answer = {}
    for degree in range(max(poly, default=-1), -1, -1):
        answer = plus(times(answer, {0: threshold, 1: 1}), {0: poly.get(degree, 0)})
    return answer


def value(poly, parameter):
    return sum(c * parameter ** d for d, c in poly.items())


def seed_plus(*polys):
    result = {}
    for poly in polys:
        for m, coefficients in poly.items():
            result[m] = plus(result.get(m, {}), coefficients)
    return {m: p for m, p in result.items() if p}


def seed_times(left, right):
    result = {}
    for m, p in left.items():
        for n, q in right.items():
            exponent = tuple(a + b for a, b in zip(m, n))
            result[exponent] = plus(result.get(exponent, {}), times(p, q))
    return {m: p for m, p in result.items() if p}


def compositions(total, variables):
    if variables == 1:
        yield (total,)
    else:
        for first in range(total + 1):
            for rest in compositions(total - first, variables - 1):
                yield (first,) + rest


def rotate(m):
    return (m[3], m[0], m[1], m[2], m[4])


def main():
    started = utc()
    certificate_path = DEST / "certificate.json"
    raw = certificate_path.read_bytes()
    pin = "f8b5f8ae253fa33190220c336dd7d11f09158b6b7400ae4fb95306e256c9c7d2"
    assert hashlib.sha256(raw).hexdigest() == pin
    data = json.loads(raw)
    threshold = data["threshold"]
    assert threshold == 4096 and data["multiplier_degree"] == 0
    assert data["c"] == ["1/6"] * 4 + ["1/3"]
    Y = [{degree: c for degree, c in enumerate(row) if c}
         for row in data["separator_coefficients_ascending"]]
    assert len(Y) == 5 and [max(p) for p in Y] == [23, 25, 23, 24, 23]
    Z = [{3: 128}, {0: 1024}, {2: 1}, {2: 512}, {1: 128}]
    assert data["scaled_input_monomials"] == [[128, 3], [1024, 0], [1, 2], [512, 2], [128, 1]]

    # Reconstruct q,z,alpha and cleared target weights as exact Laurent monomials.
    q_scalar, q_degree = [Q(2), Q(1), Q(1), Q(1, 8), Q(1)], [1, 1, 0, 1, 0]
    z_scalar, z_degree = [Q(1), Q(8), Q(1, 128), Q(4), Q(1)], [2, -1, 1, 1, 0]
    c = [Q(1, 6)] * 4 + [Q(1, 3)]
    alpha_laurent, target_weights = {}, []
    for j in range(5):
        assert Z[j] == {z_degree[j] + 1: 128 * z_scalar[j]}
        degree, coefficient = z_degree[j] - q_degree[j], c[j] * z_scalar[j] / q_scalar[j]
        alpha_laurent = plus(alpha_laurent, {degree: coefficient})
        target_weights.append({degree + 2: 768 * coefficient})
    assert alpha_laurent == {1: Q(65, 768), -2: Q(4, 3), 0: Q(17, 3)}
    assert target_weights == [{3: 64}, {0: 1024}, {3: 1}, {2: 4096}, {2: 256}]
    denominator = plus(*target_weights)
    assert denominator == {0: 1024, 2: 4352, 3: 65}

    forms = []
    for row in range(4):
        L = {}
        for j in range(5):
            index = (j - row) % 4 if j < 4 else 4
            m = tuple(int(k == index) for k in range(5))
            L[m] = Z[j]
        forms.append(L)
    features = []
    for j in range(5):
        N = {}
        for row in range(4):
            index = (j - row) % 4 if j < 4 else 4
            m = tuple(int(k == index) for k in range(5))
            term = {m: Z[j]}
            for other in range(4):
                if other != row:
                    term = seed_times(term, forms[other])
            N = seed_plus(N, term)
        features.append(N)
    all_powers = list(compositions(4, 5))
    assert len(all_powers) == 70
    assert all(N.get(rotate(m), {}) == N.get(m, {}) for N in features for m in all_powers)
    coefficients = {
        m: plus(*(times(Y[j], features[j].get(m, {})) for j in range(5)))
        for m in all_powers}
    central = (1, 1, 1, 1, 0)
    zero_monomials, nonzero_monomials, checked = set(), set(), 0
    minimum_constant = None
    for m, polynomial in coefficients.items():
        assert coefficients[rotate(m)] == polynomial
        if m == central:
            continue
        shifted = translated(polynomial, threshold)
        assert all(v >= 0 for v in shifted.values())
        checked += max(polynomial, default=-1) + 1
        if polynomial:
            assert shifted.get(0, 0) > 0
            nonzero_monomials.add(m)
            minimum_constant = shifted[0] if minimum_constant is None else min(minimum_constant, shifted[0])
        else:
            zero_monomials.add(m)
    assert len(nonzero_monomials) == 57 and len(zero_monomials) == 12 and checked == 1902
    assert zero_monomials == {tuple(m) for m in data["identically_zero_seed_monomials"]}
    expected_zeros = set()
    for m in ((0, 0, 2, 2, 0), (0, 1, 1, 1, 1), (0, 1, 2, 1, 0)):
        for _ in range(4):
            expected_zeros.add(m)
            m = rotate(m)
    assert zero_monomials == expected_zeros
    S = plus(*Z[:4])
    assert S == {0: 1024, 2: 513, 3: 128}
    assert times(S, Y[4]) == plus(*(times(Z[j], Y[j]) for j in range(4)))
    uniform = plus(*(p for m, p in coefficients.items() if m[4] == 0))
    assert uniform == factor(4, times(power(S, 4), Y[4]))
    fixed_shift = translated(Y[4], threshold)
    assert min(fixed_shift.values()) >= 0 and fixed_shift[0] > 0
    target = plus(*(times(y, p) for y, p in zip(Y, target_weights)))
    assert max(target) == 26
    negative_shift = translated(factor(-1, target), threshold)
    assert min(negative_shift.values()) >= 0 and negative_shift[0] > 0

    old_path = ROOT / "results/5columns/cyclic_quartic_center_reduction/profiles.json"
    old_raw = old_path.read_bytes()
    old_sha = hashlib.sha256(old_raw).hexdigest()
    assert old_sha == data["source_profiles_sha256"] == "03825001e2fc6dfb0d66a97ecbc32ef5606b8f88cbc95709f0614aa0777e5a2b"
    for old in json.loads(old_raw)["profiles"]:
        t = 2 ** old["q_exponents"][1]
        old_y = list(map(int, old["integer_separator"]))
        point = [value(p, t) for p in Y]
        assert point[4] > 0 and old_y[4] > 0
        assert all(point[j] * old_y[4] == old_y[j] * point[4] for j in range(5))
        assert Q(value(target, t), value(denominator, t)) == Q(point[4], old_y[4]) * Q(old["target_dot"]) < 0
    polynomial_bytes = json.dumps([
        [list(m), [p.get(d, 0) for d in range(max(p, default=-1) + 1)]]
        for m, p in sorted(coefficients.items())], separators=(",", ":")).encode()
    result = {
        "status": "PASS", "started_utc": started, "stopped_utc": utc(),
        "columns": 5, "period": 4, "real_parameter_region": "t>=4096",
        "solver": "none; independent sparse convolution and Horner composition",
        "solver_variables": 0, "solver_assertions": 0,
        "arithmetic": "unbounded integer/Fraction polynomial coefficients; no rounding",
        "python": platform.python_version(), "interval_precision": "not used",
        "certificate_sha256": pin, "auditor_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "noncentral_positive_polynomials": len(nonzero_monomials),
        "identically_zero_noncentral_polynomials": len(zero_monomials),
        "shifted_noncentral_coefficients_checked": checked,
        "maximum_coefficient_polynomial_degree": max(max(p, default=-1) for p in coefficients.values()),
        "all_translated_signs_exact": True, "zero_slope_and_uniform_identities": True,
        "negative_target_degree": max(target), "source_profiles_sha256": old_sha,
        "both_literal_vectors_positive_proportional": True,
        "full_coefficient_polynomials_sha256": hashlib.sha256(polynomial_bytes).hexdigest(),
        "verification": "Full independent arithmetic PASS; entire real tail follows by positive translated coefficients and audited cyclic quartic/phase-mixture theorem; specialized Lean pending",
        "scope": "This one-parameter rotating profile and fixed-pair six-column merge, all positive row counts; no universal C4 or matrix-convergence theorem",
    }
    (DEST / "AGENT4_REPLAY.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result), flush=True)


if __name__ == "__main__":
    main()
