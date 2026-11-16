"""State-only necessary period-six cone; SAT is not a physical cycle."""
from itertools import combinations


def quadratic(z3, A, B, C):
    disc = B * B - 4 * A * C
    return z3.Or(z3.And(A > 0, z3.Or(C < 0, z3.And(B < 0, disc > 0))),
                 z3.And(A < 0, z3.Or(C > 0, z3.And(B > 0, disc > 0))),
                 z3.And(A == 0, B * C < 0))


def crosses_or_zero(z3, coeffs):
    d, c, b, a = coeffs
    disc = 18 * a * b * c * d - 4 * b**3 * d + b*b*c*c - 4*a*c**3 - 27*a*a*d*d
    return z3.Or(z3.And(*[v == 0 for v in coeffs]),
                 z3.And(a == 0, quadratic(z3, b, c, d)),
                 z3.And(a != 0, d == 0, quadratic(z3, a, b, c)),
                 a * d < 0,
                 z3.And(a * d > 0, disc > 0, z3.Or(a * c < 0, a * b < 0)))


def coefficients(x, rho, t, u):
    y, v0, z = x[(t - 1) % 6], x[t], x[(t + 1) % 6]
    v, u0, w = x[(u - 1) % 6], x[u], x[(u + 1) % 6]
    return [z-w+rho*(2*(v0-u0)-(y-v)),
            z*(2*u0+y)-w*(2*v0+v)+rho*(v0*v0-u0*u0-2*u0*y+2*v0*v),
            z*u0*(u0+2*y)-w*v0*(v0+2*v)+rho*(v*v0*v0-y*u0*u0),
            y*z*u0*u0-v*w*v0*v0]


def build(z3, seed=17):
    s = z3.SolverFor('QF_NRA')
    s.set(threads=1, max_memory=2048, timeout=900000, random_seed=seed)
    variables = [z3.Real(v) for v in ['b', 'c', 'd', 'e', 'f', 'rho']]
    b, c, d, e, f, rho = variables
    for v in variables:
        s.add(v > 0)
    s.add(rho <= 1, f >= 1, f < b, b < e, e < c, c <= d)
    s.add(b*d*f*f < e*c*c, b*e*e < f*c*c, c*f*f < e*b*b)
    x = [z3.RealVal(1), b, c, d, e, f]
    pairs = []
    for t, u in combinations(range(6), 2):
        pp = coefficients(x, rho, t, u)
        s.add(crosses_or_zero(z3, pp))
        pairs.append(dict(phases=[t, u], coefficients=pp))
    assert len(s.assertions()) == 30
    return s, dict(variables=variables, states=x, rho=rho, phase_pairs=pairs)
