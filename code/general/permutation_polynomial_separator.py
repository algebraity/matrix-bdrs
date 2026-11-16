#!/usr/bin/env python3
"""Exact polynomial separators for a column-permutation orbit.

For a positive row seed, average its whole permutation orbit and clear
the positive row denominators. A coefficientwise nonnegative polynomial
separates every positive row orbit from the fixed target. Solver SAT
means a checked separator, never an algorithm counterexample. UNSAT only
means this coefficient certificate family failed at this multiplier.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sys

from rotating_polynomial_separator import separator, times
from rotating_search import encode, utc


def powers(permutation):
    n = len(permutation)
    identity = tuple(range(n))
    permutation = tuple(permutation)
    assert sorted(permutation) == list(identity)
    result = [identity]
    current = permutation
    while current != identity:
        result.append(current)
        current = tuple(current[j] for j in permutation)
    return result


def orbit_data(permutation, q, c):
    orbit = powers(permutation)
    n, period = len(q), len(orbit)
    assert len(c) == n == len(permutation)
    assert min(q) > 0 and min(c) > 0 and sum(c) == 1
    assert all(c[j] == c[permutation[j]] for j in range(n))
    assert all([q[j] for j in perm] != q for perm in orbit[1:])
    previous = [q[j] for j in orbit[-1]]
    previous2 = [q[j] for j in orbit[-2 % period]]
    z = [a*a/b for a, b in zip(previous, previous2)]
    alpha = sum(c[j]*z[j]/q[j] for j in range(n))
    target = [c[j]*z[j]/(alpha*q[j]) for j in range(n)]
    assert sum(target) == 1
    return orbit, z, alpha, target


def coefficients(permutation, z):
    orbit = powers(permutation)
    n, period = len(z), len(orbit)
    units = [tuple(int(j == h) for j in range(n)) for h in range(n)]
    # Row i is seed[orbit[i][j]], so L_i is its positive row denominator.
    linear = [{units[perm[j]]: z[j] for j in range(n)} for perm in orbit]
    constant = {tuple([0]*n): Q(1)}
    result = {}
    denominator = constant
    for row in linear:
        denominator = times(denominator, row)
    for i, perm in enumerate(orbit):
        others = constant
        for k, row in enumerate(linear):
            if k != i:
                others = times(others, row)
        for j in range(n):
            numerator = times({units[perm[j]]: z[j]/period}, others)
            for monomial, value in numerator.items():
                result.setdefault(monomial, [Q(0)]*n)[j] += value
    # Euler identity: sum_j B_j=1, checked as an exact polynomial identity.
    assert set(result) == set(denominator)
    assert all(sum(values) == denominator[monomial]
               for monomial, values in result.items())
    return result


def fixed_scale_separator(z3, coeff, target, timeout_ms, negative_coordinate,
                          zero_coordinate=None, target_zero=False):
    """Homogeneous alternative to a potentially ill-scaled coefficient sum."""
    n = len(target)
    y = [z3.Real(f"fixed_y_{j}") for j in range(n)]
    solver = z3.SolverFor("QF_LRA")
    solver.set(timeout=timeout_ms)
    solver.add(y[negative_coordinate] == -1)
    if zero_coordinate is not None:
        solver.add(y[zero_coordinate] == 0)
    for row in coeff.values():
        total = sum(row)
        assert total > 0
        solver.add(z3.Sum([z3.RealVal(str(v/total))*yy for v, yy in zip(row, y)]) >= 0)
    expression = z3.Sum([z3.RealVal(str(v))*yy for v, yy in zip(target, y)])
    solver.add(expression == 0 if target_zero else expression <= 0)
    started = utc()
    status = solver.check()
    result = {"started": started, "stopped": utc(), "status": str(status),
              "variables": n, "assertions": len(solver.assertions()),
              "negative_coordinate": negative_coordinate,
              "zero_coordinate": zero_coordinate, "target_zero": target_zero}
    if status == z3.sat:
        model = solver.model()
        values = [Q(str(model.eval(yy, model_completion=True))) for yy in y]
        signs = [sum(a*b for a, b in zip(row, values)) for row in coeff.values()]
        value = sum(a*b for a, b in zip(target, values))
        assert min(signs) >= 0 and value <= 0
        if max(signs) == 0:
            result.update(status="unknown", reason="Model polynomial is identically zero")
        else:
            result.update(separator=values, target=value,
                          minimum_polynomial_coefficient=min(signs),
                          strict_positive_polynomial=True, all_seed_blocks_excluded=True)
    return result


def one_face_separator(z3, coeff, target, z, timeout_ms, branch):
    """Strict target with the audited increasing/decreasing fiber slope."""
    assert branch in ("increasing", "decreasing") and len(target) == 5
    y = [z3.Real(f"face_y_{j}") for j in range(5)]
    solver = z3.SolverFor("QF_LRA")
    solver.set(timeout=timeout_ms)
    for row in coeff.values():
        total = sum(row)
        assert total > 0
        solver.add(z3.Sum([z3.RealVal(str(v/total))*yy for v, yy in zip(row, y)]) >= 0)
    S = sum(z[:4])
    slope_expression = y[4]-z3.Sum([z3.RealVal(str(z[j]/S))*y[j] for j in range(4)])
    solver.add(slope_expression >= 0 if branch == "increasing" else slope_expression <= 0)
    solver.add(z3.Sum([z3.RealVal(str(v))*yy for v, yy in zip(target, y)]) <= -1)
    started = utc()
    status = solver.check()
    result = {"started": started, "stopped": utc(), "status": str(status),
              "variables": 5, "assertions": len(solver.assertions()), "branch": branch}
    if status == z3.sat:
        model = solver.model()
        values = [Q(str(model.eval(yy, model_completion=True))) for yy in y]
        signs = [sum(a*b for a, b in zip(row, values)) for row in coeff.values()]
        value = sum(a*b for a, b in zip(target, values))
        slope = values[4]-sum(values[j]*z[j] for j in range(4))/S
        assert min(signs) >= 0 and value <= -1
        assert slope >= 0 if branch == "increasing" else slope <= 0
        result.update(separator=values, target=value, fiber_slope=slope,
                      minimum_polynomial_coefficient=min(signs))
    return result


def quartic_center_separator(z3, coeff, target, z, timeout_ms, weak):
    """Direct cyclic AMGM cone: permit the central coefficient to be negative."""
    y = [z3.Real(f"center_y_{j}") for j in range(5)]
    solver = z3.SolverFor("QF_LRA")
    solver.set(timeout=timeout_ms)
    for row in coeff.values():
        total = sum(row)
        assert total > 0
        solver.add(z3.Sum([z3.RealVal(str(v/total))*yy for v, yy in zip(row, y)]) >= 0)
    S = sum(z[:4])
    uniform_expression = z3.Sum([z3.RealVal(str(z[j]/S))*y[j] for j in range(4)])
    solver.add(uniform_expression >= (1 if weak else 0))
    solver.add(z3.Sum([z3.RealVal(str(v))*yy for v, yy in zip(target, y)]) <= (0 if weak else -1))
    started = utc()
    status = solver.check()
    result = {"started": started, "stopped": utc(), "status": str(status),
              "variables": 5, "assertions": len(solver.assertions()), "weak_target": weak}
    if status == z3.sat:
        model = solver.model()
        values = [Q(str(model.eval(yy, model_completion=True))) for yy in y]
        signs = [sum(a*b for a, b in zip(row, values)) for row in coeff.values()]
        target_value = sum(a*b for a, b in zip(target, values))
        uniform_value = sum(values[j]*z[j] for j in range(4))/S
        assert min(signs) >= 0 and target_value <= (0 if weak else -1)
        assert uniform_value >= (1 if weak else 0)
        result.update(separator=values, target=target_value,
                      uniform_seed_separator_dot=uniform_value,
                      fiber_slope=values[4]-uniform_value)
    return result


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--permutation", default="3,0,1,2,4")
    ap.add_argument("--q-exponents", action="append", required=True)
    ap.add_argument("--c", default="1/6,1/6,1/6,1/6,1/3")
    ap.add_argument("--max-multiplier", type=int, default=2)
    ap.add_argument("--timeout-ms", type=int, default=10000)
    ap.add_argument("--weak", action="store_true")
    ap.add_argument("--negative-coordinate", type=int,
                    help="Fix this separator component to -1 instead of coefficient-sum normalization")
    ap.add_argument("--zero-coordinate", type=int)
    ap.add_argument("--target-zero", action="store_true")
    ap.add_argument("--deduplicate-rows", action="store_true",
                    help="Remove exactly equal normalized coefficient inequalities")
    ap.add_argument("--boundary-faces", action="store_true",
                    help="Audited C4 prototype: retain boundary monomials, require a strictly negative target")
    ap.add_argument("--one-face", choices=("increasing", "decreasing"),
                    help="Audited C4 prototype: one face plus the matching non-strict slope, strict target")
    ap.add_argument("--cyclic-quartic-center", action="store_true",
                    help="Audited direct AMGM prototype: exempt the central quartic coefficient")
    ap.add_argument("--output", type=Path, required=True)
    ap.add_argument("--z3-path", type=Path,
                    default=Path("/hdd/math/matrix-bdrs-verification/.work/deps"))
    args = ap.parse_args()
    assert sum(bool(v) for v in (args.boundary_faces, args.one_face, args.cyclic_quartic_center)) <= 1
    if args.boundary_faces or args.one_face:
        assert not args.weak and args.negative_coordinate is None
    if args.cyclic_quartic_center:
        assert args.max_multiplier == 0 and args.negative_coordinate is None
    sys.path.insert(0, str(args.z3_path))
    import z3

    permutation = list(map(int, args.permutation.split(",")))
    c = list(map(Q, args.c.split(",")))
    if args.boundary_faces or args.one_face or args.cyclic_quartic_center:
        assert permutation == [3, 0, 1, 2, 4]
    args.output.parent.mkdir(parents=True, exist_ok=True)
    with args.output.open("w") as out:
        def emit(record):
            out.write(json.dumps(encode(record))+"\n")
            out.flush()
            print(json.dumps({k: encode(v) for k, v in record.items()
                              if k not in ("coefficients", "certificate")}), flush=True)

        emit({"event": "start", "time_utc": utc(), "solver": z3.get_full_version(),
              "permutation": permutation, "c": c,
              "arithmetic": "exact unbounded rational",
              "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest()})
        for text in args.q_exponents:
            exponents = list(map(int, text.split(",")))
            q = [Q(2)**e for e in exponents]
            if args.boundary_faces or args.one_face or args.cyclic_quartic_center:
                assert q[4] == 1
            orbit, z, alpha, target = orbit_data(permutation, q, c)
            coeff = coefficients(permutation, z)
            if args.cyclic_quartic_center:
                assert all(values == coeff[(m[3], m[0], m[1], m[2], m[4])]
                           for m, values in coeff.items())
            for degree in range(args.max_multiplier+1):
                if args.cyclic_quartic_center:
                    retained = {m: values for m, values in coeff.items() if m != (1, 1, 1, 1, 0)}
                elif args.one_face:
                    zero_index = 4 if args.one_face == "increasing" else 0
                    retained = {m: values for m, values in coeff.items() if m[zero_index] == 0}
                else:
                    retained = ({m: values for m, values in coeff.items() if 0 in m}
                                if args.boundary_faces else coeff)
                query_coeff = retained
                if args.deduplicate_rows:
                    query_coeff = {}
                    seen = set()
                    for monomial, values in retained.items():
                        total = sum(values)
                        key = tuple(v/total for v in values)
                        if key not in seen:
                            query_coeff[monomial] = values
                            seen.add(key)
                if args.cyclic_quartic_center:
                    answer = quartic_center_separator(z3, query_coeff, target, z, args.timeout_ms, args.weak)
                elif args.one_face:
                    answer = one_face_separator(z3, query_coeff, target, z, args.timeout_ms, args.one_face)
                elif args.negative_coordinate is None:
                    answer = separator(z3, query_coeff, target, args.timeout_ms, args.weak)
                else:
                    answer = fixed_scale_separator(z3, query_coeff, target, args.timeout_ms,
                                                   args.negative_coordinate,
                                                   args.zero_coordinate, args.target_zero)
                if answer["status"] == "sat":
                    signs = [sum(a*b for a, b in zip(row, answer["separator"]))
                             for row in retained.values()]
                    assert min(signs) >= 0
                    answer.update(minimum_polynomial_coefficient=min(signs),
                                  maximum_polynomial_coefficient=max(signs),
                                  positive_coefficient_count=sum(v > 0 for v in signs))
                    if args.cyclic_quartic_center:
                        central = sum(a*b for a, b in zip(coeff[(1, 1, 1, 1, 0)], answer["separator"]))
                        answer["minimum_noncentral_coefficient"] = answer.pop("minimum_polynomial_coefficient")
                        answer["maximum_noncentral_coefficient"] = answer.pop("maximum_polynomial_coefficient")
                        answer["positive_noncentral_coefficients"] = answer.pop("positive_coefficient_count")
                        answer.update(central_coefficient=central,
                                      certificate_type="cyclic quartic AMGM separator",
                                      verification="Exact noncentral/target/uniform checks; cyclic-AMGM bridge analytically audited, specialized Lean pending")
                    if args.boundary_faces or args.one_face:
                        assert answer["target"] <= -1
                        answer.pop("strict_positive_polynomial", None)
                        answer["minimum_face_coefficient"] = answer.pop("minimum_polynomial_coefficient")
                        answer["maximum_face_coefficient"] = answer.pop("maximum_polynomial_coefficient")
                        answer["positive_face_coefficient_count"] = answer.pop("positive_coefficient_count")
                        unchecked = [sum(a*b for a, b in zip(values, answer["separator"]))
                                     for monomial, values in coeff.items() if monomial not in retained]
                        answer.update(certificate_type=("strict one-face "+args.one_face if args.one_face
                                                        else "strict boundary-face separator"),
                                      minimum_unchecked_coefficient=min(unchecked) if unchecked else None,
                                      verification="Exact retained-face coefficient/slope/negative-target check; matching affine bridge analytically audited, full Lean pending")
                emit({"event": "query", "time_utc": utc(), "columns": len(q),
                      "period": len(orbit), "q_exponents": exponents, "z": z,
                      "alpha": alpha, "target": target,
                      "multiplier_degree": degree, "weak_target": args.weak,
                      "coefficient_count": len(coeff),
                      "checked_coefficient_count": len(retained),
                      "boundary_face_prototype": args.boundary_faces,
                      "one_face_prototype": args.one_face,
                      "cyclic_quartic_center_prototype": args.cyclic_quartic_center,
                      "distinct_normalized_coefficient_rows": len(query_coeff),
                      "certificate": answer,
                      "status": answer["status"],
                      "scope": "All positive permutation row seeds at this fixed q,c; semantic proof/Lean separate"})
                if answer["status"] == "sat":
                    break
                expanded = {}
                for monomial, values in coeff.items():
                    for h in range(len(q)):
                        new = tuple(x+int(j == h) for j, x in enumerate(monomial))
                        row = expanded.setdefault(new, [Q(0)]*len(q))
                        for j, x in enumerate(values):
                            row[j] += x
                coeff = expanded
        emit({"event": "stop", "time_utc": utc()})


if __name__ == "__main__":
    main()
