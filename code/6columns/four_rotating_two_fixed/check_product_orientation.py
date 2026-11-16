#!/usr/bin/env python3
"""Exact polynomial audit of the chiral part of a four-row orbit product.

Nine formal variables: four seed entries, four moving inputs, one fixed
column contribution. Integer coefficient dictionaries verify the identity;
finite monomial orbits give the C4-invariant reflection-odd dimensions.
"""
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import platform

N = 9
ZERO = (0,)*N


def variable(i):
    e = list(ZERO)
    e[i] = 1
    return {tuple(e): 1}


def add(*polys):
    out = {}
    for p in polys:
        for e, c in p.items():
            out[e] = out.get(e, 0)+c
    return {e: c for e, c in out.items() if c}


def scale(c, p):
    return {e: c*a for e, a in p.items() if c*a}


def sub(p, q):
    return add(p, scale(-1, q))


def mul(*polys):
    out = {ZERO: 1}
    for p in polys:
        result = {}
        for e, a in out.items():
            for f, b in p.items():
                g = tuple(x+y for x, y in zip(e, f))
                result[g] = result.get(g, 0)+a*b
        out = {e: c for e, c in result.items() if c}
    return out


def evaluate(p, values):
    return sum(c*__import__('math').prod(v**n for v, n in zip(values, e)) for e, c in p.items())


def compositions(d, n=4):
    if n == 1:
        yield (d,)
    else:
        for i in range(d+1):
            for tail in compositions(d-i, n-1):
                yield (i,)+tail


def orbit(e):
    return frozenset(e[i:]+e[:i] for i in range(4))


def odd_dimension(degree):
    orbits = {orbit(e) for e in compositions(degree)}
    paired = 0
    for o in orbits:
        e = next(iter(o))
        reflected = orbit((e[0], e[3], e[2], e[1]))
        if reflected != o:
            paired += 1
    assert paired % 2 == 0
    return len(orbits), paired//2


def main():
    start = datetime.now(timezone.utc).isoformat()
    a = [variable(i) for i in range(4)]
    x = [variable(4+i) for i in range(4)]
    f = variable(8)
    A, B = add(*a), add(a[0], scale(-1, a[1]), a[2], scale(-1, a[3]))
    C, D = sub(a[0], a[2]), sub(a[1], a[3])
    S, T = add(*x), add(x[0], scale(-1, x[1]), x[2], scale(-1, x[3]))
    X, Y = sub(x[0], x[2]), sub(x[1], x[3])
    def product(v):
        return mul(*(add(f, *(mul(a[(j-i) % 4], v[j]) for j in range(4))) for i in range(4)))
    P = product(x)
    reflected = product([x[0], x[3], x[2], x[1]])
    rhs = add(scale(4, mul(f, B, C, D, X, Y, T)),
              mul(A, B, C, D, S, X, Y, T),
              mul(C, D, sub(mul(D, D), mul(C, C)), X, Y,
                  sub(mul(X, X), mul(Y, Y))))
    assert scale(4, sub(P, reflected)) == rhs
    dimensions = {d: odd_dimension(d) for d in range(5)}
    assert [dimensions[d][1] for d in range(5)] == [0, 0, 0, 1, 2]
    cubic = mul(X, Y, T)
    quartic1 = mul(S, cubic)
    quartic2 = mul(X, Y, sub(mul(X, X), mul(Y, Y)))
    # Both basis polynomials are invariant under one rotation, odd under
    # reflection, and independent by exact evaluations at positive inputs.
    def permute_inputs(p, perm):
        out = {}
        for e, c in p.items():
            target = list(e[:4])+[0]*4+[e[8]]
            for i in range(4):
                target[4+perm[i]] = e[4+i]
            key = tuple(target)
            out[key] = out.get(key, 0)+c
        return out
    for basis in (cubic, quartic1, quartic2):
        assert permute_inputs(basis, [1, 2, 3, 0]) == basis
        assert permute_inputs(basis, [0, 3, 2, 1]) == scale(-1, basis)
    vals1, vals2 = [1]*4+[1, 2, 3, 4]+[1], [1]*4+[1, 2, 5, 4]+[1]
    assert evaluate(cubic, vals1) == -8
    assert [evaluate(p, vals1) for p in (quartic1, quartic2)] == [-80, 0]
    assert [evaluate(p, vals2) for p in (quartic1, quartic2)] == [0, 96]
    # Positive seeds need not make either independent quartic coefficient
    # nonzero together with the other; thus neither bounds the other.
    coefficients = []
    for seed in ([1, 2, 3, 4], [1, 2, 5, 4]):
        values = list(seed)+[1]*4+[1]
        coefficients.append([evaluate(mul(A, B, C, D), values),
                             evaluate(mul(C, D, sub(mul(D, D), mul(C, C))), values)])
    assert coefficients == [[-80, 0], [0, -96]]
    result = {"status": "PASS", "started_utc": start,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "matrix_columns": 6, "moving_columns": 4, "period": 4,
        "solver": "none; polynomial coefficient comparison and monomial enumeration",
        "solver_variables": 0, "solver_assertions": 0,
        "formal_polynomial_variables": 9, "arithmetic": "exact integers",
        "interval_precision": "not used", "python": platform.python_version(),
        "invariant_and_odd_dimensions_degrees_0_to_4": dimensions,
        "polynomial_identity": "4(P-P_ref)=4fBCD*XYT+ABCD*SXYT+CD(D^2-C^2)*XY(X^2-Y^2)",
        "cubic_fixed_contribution_nonzero_in_general": True,
        "independent_quartic_coefficient_numerators_positive_seed_examples": coefficients,
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "scope": "Exact orbit-product identity and finite invariant spaces; no BDRS cycle/exclusion claim"}
    print(json.dumps(result), flush=True)


if __name__ == "__main__":
    main()
