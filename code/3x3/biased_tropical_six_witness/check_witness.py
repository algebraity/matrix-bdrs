#!/usr/bin/env python3
"""Exact independent replay of ONE supplied physical tropical six-word.

This module has no solver, search, orbit iteration, floating arithmetic,
exponential evaluation, or construction of enormous physical entries.
Its mathematical specification is proofs/3x3/biased_tropical_six_witness/PROOF.md.
The public verify(payload) function is pure and returns a PASS/FAIL report.
The CLI reads one explicit JSON witness and optionally writes its report.
"""

from __future__ import annotations

import argparse
from datetime import datetime, timezone
from fractions import Fraction
import hashlib
from itertools import permutations
import json
from math import lcm
from pathlib import Path
import re
import sys
from typing import Any


PERIOD = 6
SIZE = 3
SCHEMA_VERSION = 1
REQUIRED_KEYS = {"schema_version", "a", "rho", "gamma", "q", "m", "d", "H", "O"}
OPTIONAL_METADATA_KEYS = {"scope", "query_sha256", "solver_version"}
RATIONAL_PATTERN = re.compile(r"[+-]?[0-9]+(?:/[1-9][0-9]*)?\Z")
SHA256_PATTERN = re.compile(r"[0-9a-f]{64}\Z")


class WitnessError(ValueError):
    """The supplied exact model does not meet the frozen specification."""


def _require(condition: bool, message: str) -> None:
    if not condition:
        raise WitnessError(message)


def _fraction(value: Any, location: str) -> Fraction:
    _require(type(value) is str, f"{location}: expected a string rational")
    _require(RATIONAL_PATTERN.fullmatch(value) is not None,
             f"{location}: expected integer or numerator/positive-denominator syntax")
    try:
        return Fraction(value)
    except (ValueError, ZeroDivisionError) as exc:
        raise WitnessError(f"{location}: invalid exact rational") from exc


def _rational_array(value: Any, shape: tuple[int, ...], location: str) -> Any:
    if not shape:
        return _fraction(value, location)
    _require(type(value) is list and len(value) == shape[0],
             f"{location}: expected list of length {shape[0]}")
    return [_rational_array(item, shape[1:], f"{location}[{index}]")
            for index, item in enumerate(value)]


def _boolean_array(value: Any, shape: tuple[int, ...], location: str) -> Any:
    if not shape:
        _require(type(value) is bool, f"{location}: expected a JSON Boolean")
        return value
    _require(type(value) is list and len(value) == shape[0],
             f"{location}: expected list of length {shape[0]}")
    return [_boolean_array(item, shape[1:], f"{location}[{index}]")
            for index, item in enumerate(value)]


def _selected(values: list[bool], location: str) -> int:
    selected = [index for index, value in enumerate(values) if value]
    _require(len(selected) == 1, f"{location}: expected exactly one selected branch")
    return selected[0]


def _unique_extremum(values: list[Fraction], largest: bool, location: str) -> int:
    extreme = max(values) if largest else min(values)
    matches = [index for index, value in enumerate(values) if value == extreme]
    _require(len(matches) == 1, f"{location}: physical extremum is not unique")
    return matches[0]


def _identity(size: int) -> list[list[int]]:
    return [[int(i == j) for j in range(size)] for i in range(size)]


def _matrix_mul(left: list[list[int]], right: list[list[int]]) -> list[list[int]]:
    size = len(left)
    return [[sum(left[i][k] * right[k][j] for k in range(size))
             for j in range(size)] for i in range(size)]


def _matrix_power(matrix: list[list[int]], power: int) -> list[list[int]]:
    result = _identity(len(matrix))
    for _ in range(power):
        result = _matrix_mul(matrix, result)
    return result


def _is_zero_matrix(matrix: list[list[int]]) -> bool:
    return all(value == 0 for row in matrix for value in row)


def _strings(values: Any) -> Any:
    if isinstance(values, Fraction):
        return str(values)
    if type(values) is list:
        return [_strings(value) for value in values]
    return values


def _flatten(values: Any) -> list[Fraction]:
    if isinstance(values, Fraction):
        return [values]
    return [item for child in values for item in _flatten(child)]


def _ceil_log2_positive(value: Fraction) -> int:
    """Small exact threshold exponent; never evaluates a physical entry."""
    _require(value > 0, "internal: nonpositive power threshold")
    if value <= 1:
        return 0
    exponent = max(0, value.numerator.bit_length() - value.denominator.bit_length())
    while Fraction(1 << exponent) < value:
        exponent += 1
    while exponent > 0 and Fraction(1 << (exponent - 1)) >= value:
        exponent -= 1
    return exponent


def _integer(value: Fraction, location: str) -> int:
    _require(value.denominator == 1, f"internal: {location} exponent is not integral")
    return value.numerator


def _physical_recipe(a: list[list[Fraction]], rho: list[Fraction],
                     gamma: list[Fraction], q: list[list[Fraction]],
                     m: list[list[Fraction]], d: list[list[Fraction]],
                     separation: Fraction) -> dict[str, Any]:
    """Literal substitution in the reviewed effective-threshold theorem."""
    common_denominator = 2  # Also clear delta=1/2, as required in the proof.
    for value in _flatten([a, rho, gamma, q, m, d]):
        common_denominator = lcm(common_denominator, value.denominator)

    radius = Fraction(1, 24 * 6 ** PERIOD)
    prefix_sum = (6 ** PERIOD - 1) // 5
    value_threshold = 16 * prefix_sum / radius
    derivative_threshold = Fraction(192 * PERIOD * 6 ** (PERIOD - 1))
    rank_threshold = Fraction(10)
    _require(radius <= separation / (4 * (6 ** PERIOD + 1)),
             "internal: the effective separation radius failed")

    minimum_half_exponent = max(
        _ceil_log2_positive(value_threshold),
        _ceil_log2_positive(derivative_threshold),
        (_ceil_log2_positive(rank_threshold) + 1) // 2,
        1,
    )
    half_denominator = common_denominator // 2
    scale_integer = max(1, (minimum_half_exponent + half_denominator - 1)
                        // half_denominator)
    power = common_denominator * scale_integer
    half_power = power // 2
    _require(half_power >= _ceil_log2_positive(value_threshold),
             "internal: return-value threshold failed")
    _require(half_power >= _ceil_log2_positive(derivative_threshold),
             "internal: return-derivative threshold failed")
    _require(power >= _ceil_log2_positive(rank_threshold),
             "internal: determinant threshold failed")

    def exponent(value: Fraction) -> str:
        return str(_integer(power * value, "physical"))

    return {
        "method": "Reviewed strict C1/effective-threshold theorem; no entry evaluation",
        "N": str(common_denominator),
        "B_integer": str(scale_integer),
        "L": f"{power}*log(2)",
        "u": {"base": "2", "exponent": str(power)},
        "u_sqrt_exponent": str(half_power),
        "radius": str(radius),
        "delta": "1/2",
        "thresholds": {
            "u_sqrt_at_least": str(value_threshold),
            "u_sqrt_derivative_at_least": str(derivative_threshold),
            "u_at_least": str(rank_threshold),
            "all_verified_by_integer_exponent_comparisons": True,
        },
        "kernel_exponents_base_2": [[exponent(value) for value in row] for row in a],
        "unnormalized_row_target_exponents_base_2": [exponent(value) for value in rho],
        "unnormalized_column_target_exponents_base_2": [exponent(value) for value in gamma],
        "target_normalization": "Normalize each target weight vector by its own positive sum",
        "original_matrix_exponents_base_2": [
            [exponent(a[i][j] + q[0][j]) for j in range(SIZE)] for i in range(SIZE)
        ],
        "original_auxiliary_exponents_base_2": [
            exponent(q[0][j] - q[PERIOD - 1][j]) for j in range(SIZE)
        ],
        "original_start": "Return center: current q0, previous q5; a basin start, not an exact periodic pair",
        "physical_entries_expanded": False,
        "continued_cycle_coordinates_claimed_rational": False,
    }


def _verify(payload: Any) -> dict[str, Any]:
    _require(type(payload) is dict, "top level: expected a JSON object")
    _require(REQUIRED_KEYS <= set(payload)
             and set(payload) <= REQUIRED_KEYS | OPTIONAL_METADATA_KEYS,
             "top level: require the exact mathematical core; only scope,query_sha256,solver_version metadata may be added")
    _require(type(payload["schema_version"]) is int
             and payload["schema_version"] == SCHEMA_VERSION,
             "schema_version: expected integer 1")
    producer_metadata = {}
    for key in OPTIONAL_METADATA_KEYS:
        if key in payload:
            value = payload[key]
            _require(type(value) is str and bool(value), f"{key}: expected a nonempty metadata string")
            if key == "query_sha256":
                _require(SHA256_PATTERN.fullmatch(value) is not None,
                         "query_sha256: expected 64 lowercase hexadecimal characters")
            producer_metadata[key] = value

    a = _rational_array(payload["a"], (3, 3), "a")
    rho = _rational_array(payload["rho"], (3,), "rho")
    gamma = _rational_array(payload["gamma"], (3,), "gamma")
    q = _rational_array(payload["q"], (6, 3), "q")
    m = _rational_array(payload["m"], (6, 3), "m")
    d = _rational_array(payload["d"], (6, 3), "d")
    H = _boolean_array(payload["H"], (6, 3, 3), "H")
    O = _boolean_array(payload["O"], (6, 3, 3), "O")

    _require(all(row[2] == 0 for row in a), "a: the last column must be zero")
    _require(all(row[2] == 0 for row in q), "q: every last coordinate must be zero")
    _require(all(value == 0 for value in q[1]), "q[1]: all coordinates must be zero")
    _require(all(value <= 0 for value in rho) and max(rho) == 0,
             "rho: require all coordinates nonpositive and an attained zero")
    _require(all(value <= 0 for value in gamma) and max(gamma) == 0,
             "gamma: require all coordinates nonpositive and an attained zero")

    z = [[2 * q[t][j] - q[(t - 1) % PERIOD][j] for j in range(SIZE)]
         for t in range(PERIOD)]
    inner_winners: list[list[int]] = []
    inner_gaps: list[Fraction] = []
    recomputed_m: list[list[Fraction]] = []
    for t in range(PERIOD):
        phase_winners: list[int] = []
        phase_m: list[Fraction] = []
        for i in range(SIZE):
            scores = [a[i][h] + z[t][h] for h in range(SIZE)]
            h = _unique_extremum(scores, True, f"phase {t}, row {i}")
            _require(_selected(H[t][i], f"H[{t}][{i}]") == h,
                     f"H[{t}][{i}]: selected row winner disagrees with the actual maximum")
            _require(m[t][i] == scores[h], f"m[{t}][{i}]: not the actual maximum")
            for losing in range(SIZE):
                if losing != h:
                    gap = scores[h] - scores[losing]
                    _require(gap >= 1, f"phase {t}, row {i}: inner gap below 1")
                    inner_gaps.append(gap)
            phase_winners.append(h)
            phase_m.append(scores[h])
        inner_winners.append(phase_winners)
        recomputed_m.append(phase_m)

    outer_winners: list[list[int]] = []
    outer_gaps: list[Fraction] = []
    recomputed_d: list[list[Fraction]] = []
    for t in range(PERIOD):
        phase_winners = []
        phase_d: list[Fraction] = []
        for j in range(SIZE):
            costs = [recomputed_m[t][i] - a[i][j] - rho[i] for i in range(SIZE)]
            i = _unique_extremum(costs, False, f"phase {t}, output {j}")
            _require(_selected(O[t][j], f"O[{t}][{j}]") == i,
                     f"O[{t}][{j}]: selected row disagrees with the actual minimum")
            value = gamma[j] + costs[i]
            _require(d[t][j] == value, f"d[{t}][{j}]: not the actual physical output")
            for losing in range(SIZE):
                if losing != i:
                    gap = costs[losing] - costs[i]
                    _require(gap >= 1, f"phase {t}, output {j}: outer gap below 1")
                    outer_gaps.append(gap)
            phase_winners.append(i)
            phase_d.append(value)
        outer_winners.append(phase_winners)
        recomputed_d.append(phase_d)
        for j in range(2):
            _require(q[(t + 1) % PERIOD][j] == phase_d[j] - phase_d[2],
                     f"phase {t}: cyclic anchored recurrence failed in coordinate {j}")

    pair_separations = []
    for s in range(PERIOD):
        for t in range(s + 1, PERIOD):
            gap = max(abs(q[s][j] - q[t][j]) for j in range(2))
            _require(gap >= 1, f"phases {s},{t}: direction separation below 1")
            pair_separations.append({"phases": [s, t], "separation": str(gap)})
    divisor_separation = min(
        max(max(abs(q[t][j] - q[(t + step) % PERIOD][j]) for j in range(2))
            for t in range(PERIOD))
        for step in (1, 2, 3)
    )
    _require(divisor_separation >= 1, "internal: least-period separation failed")

    identity_sum = sum(a[i][i] for i in range(SIZE))
    rank_gaps = []
    for permutation in permutations(range(SIZE)):
        if permutation == (0, 1, 2):
            continue
        gap = identity_sum - sum(a[i][permutation[i]] for i in range(SIZE))
        _require(gap >= 1, f"permutation {permutation}: determinant dominance gap below 1")
        rank_gaps.append({"permutation": list(permutation), "gap": str(gap)})

    copies = [[inner_winners[t][outer_winners[t][j]] for j in range(SIZE)]
              for t in range(PERIOD)]
    for t in (0, 1):
        _require(len(set(copies[t])) == 1, f"phase {t}: actual quotient derivative is not zero")

    delta = [[recomputed_d[t][j] - z[t][j] - gamma[j] for j in range(SIZE)]
             for t in range(PERIOD)]
    nontrivial_edges = 0
    for t in range(PERIOD):
        for j, copied in enumerate(copies[t]):
            if copied != j:
                _require(delta[t][j] > delta[t][copied],
                         f"phase {t}, edge {j}->{copied}: physical delta descent failed")
                nontrivial_edges += 1

    B = [[[int(copies[t][j] == k) - int(copies[t][2] == k) for k in range(2)]
          for j in range(2)] for t in range(PERIOD)]
    J = []
    for matrix in B:
        J.append([
            [2 * matrix[0][0], 2 * matrix[0][1], -matrix[0][0], -matrix[0][1]],
            [2 * matrix[1][0], 2 * matrix[1][1], -matrix[1][0], -matrix[1][1]],
            [1, 0, 0, 0],
            [0, 1, 0, 0],
        ])
    _require(_is_zero_matrix(B[0]) and _is_zero_matrix(B[1]),
             "internal: the two actual flat matrices did not vanish")
    _require(_is_zero_matrix(_matrix_mul(J[1], J[0])),
             "the actual first two pair derivatives do not have zero product")
    W = _identity(4)
    for matrix in J:
        W = _matrix_mul(matrix, W)
    _require(_is_zero_matrix(W), "the actual six-return derivative is not zero")
    W4 = _matrix_power(W, 4)
    _require(_is_zero_matrix(W4), "the exact integer nilpotence postcheck failed")

    recipe = _physical_recipe(a, rho, gamma, q, m, d, divisor_separation)
    return {
        "schema_version": SCHEMA_VERSION,
        "status": "PASS",
        "scope": "One supplied rational strict physical limiting six-word and exact finite-scale recipe",
        "declared_producer_metadata": producer_metadata,
        "producer_metadata_authentication": "External query/source-pin gate; metadata does not influence this mathematical replay",
        "counts": {
            "query_real_unknowns": 58,
            "query_boolean_selectors": 108,
            "payload_rational_entries_including_fixed_zeros": 69,
            "unique_inner_maxima": 18,
            "unique_outer_minima": 18,
            "inner_unit_gap_comparisons": len(inner_gaps),
            "outer_unit_gap_comparisons": len(outer_gaps),
            "cyclic_coordinate_equations": 12,
            "pairwise_phase_separations": len(pair_separations),
            "dominant_permutation_comparisons": len(rank_gaps),
            "required_flat_stages_verified": 2,
            "actual_flat_stages": sum(len(set(phase)) == 1 for phase in copies),
            "derived_strict_delta_edges": nontrivial_edges,
        },
        "minimum_inner_gap": str(min(inner_gaps)),
        "minimum_outer_gap": str(min(outer_gaps)),
        "inner_winners": inner_winners,
        "outer_winners": outer_winners,
        "copy_coordinates": copies,
        "extrapolated_inputs": _strings(z),
        "actual_row_maxima": _strings(recomputed_m),
        "actual_unnormalized_outputs": _strings(recomputed_d),
        "phase_separations": pair_separations,
        "proper_divisor_separation": str(divisor_separation),
        "determinant_gaps": rank_gaps,
        "quotient_derivatives_B": B,
        "pair_derivatives_J": J,
        "return_derivative_J5_to_J0": W,
        "return_derivative_fourth_power": W4,
        "physical_recipe": recipe,
        "no_float_or_physical_entry_evaluation": True,
        "solver_invoked": False,
        "continued_cycle_coordinates_computed": False,
        "interval_or_Lean_certificate_emitted": False,
    }


def verify(payload: Any) -> dict[str, Any]:
    """Verify one supplied exact payload without I/O or solver activity.

    Invalid or malformed witnesses return status FAIL with a specific
    reason. Unexpected implementation errors are deliberately not hidden.
    """
    try:
        return _verify(payload)
    except WitnessError as exc:
        return {"schema_version": SCHEMA_VERSION, "status": "FAIL", "error": str(exc)}


def _reject_number(value: str) -> Any:
    raise WitnessError(f"JSON: floating/nonfinite number {value!r} is forbidden")


def _unique_object(pairs: list[tuple[str, Any]]) -> dict[str, Any]:
    result = {}
    for key, value in pairs:
        _require(key not in result, f"JSON: duplicate key {key!r}")
        result[key] = value
    return result


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--witness", required=True, type=Path)
    parser.add_argument("--output", type=Path)
    arguments = parser.parse_args()
    started = datetime.now(timezone.utc).isoformat()
    raw = arguments.witness.read_bytes()
    try:
        payload = json.loads(raw, parse_float=_reject_number, parse_constant=_reject_number,
                             object_pairs_hook=_unique_object)
        report = verify(payload)
    except (WitnessError, json.JSONDecodeError, UnicodeDecodeError) as exc:
        report = {"schema_version": SCHEMA_VERSION, "status": "FAIL", "error": str(exc)}
    report["verification_started_utc"] = started
    report["verification_finished_utc"] = datetime.now(timezone.utc).isoformat()
    report["witness_sha256"] = hashlib.sha256(raw).hexdigest()
    report["checker_sha256"] = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    encoded = json.dumps(report, indent=2, sort_keys=True) + "\n"
    if arguments.output is not None:
        arguments.output.parent.mkdir(parents=True, exist_ok=True)
        arguments.output.write_text(encoded, encoding="utf-8")
    else:
        sys.stdout.write(encoded)
    return 0 if report["status"] == "PASS" else 1


if __name__ == "__main__":
    raise SystemExit(main())
