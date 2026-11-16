"""Pure factored polynomial proposal for a symmetric anti-periodic eight-word.

No solver, assertions, query construction, calibration or process is included.
Arguments may be exact numbers or elements of a commutative polynomial ring.
The proof and emitter specification supply all strict and weak domain guards.
"""


def compressed_phase(T, U, V, Y, R, Z, S):
    """Return (g,p) for current U/V, previous Y/R, next Z/S.

    All six numerator/denominator arguments must be positive in the physical
    interpretation. The cleared actual phase equation is g + eta*p == 0.
    """
    P = V**2 + T*U*V + U**2
    A = 2*V**2 + 2*T*U*V + (T**2-2)*U**2
    B = T*V**2 + 4*U*V + T*U**2
    C = (T**2-2)*V**2 + 2*T*U*V + 2*U**2
    return ((Y+R)*(Z-S)*P**2,
            (U+V)**2*(C*Y*Z + B*(Z*R-Y*S) - A*R*S))


def compressed_polynomials(T, d, a, q, p):
    """Return four phase pairs in the exact temporal order of proof (8)."""
    return [
        compressed_phase(T, 1, d, 1, p, a, 1),
        compressed_phase(T, a, 1, 1, d, q, 1),
        compressed_phase(T, q, 1, a, 1, p, 1),
        compressed_phase(T, p, 1, q, 1, d, 1),
    ]


def eliminate_eta(pairs):
    """Return the essential positive guard p0 and the three eliminants."""
    (g0, p0), (g1, p1), (g2, p2), (g3, p3) = pairs
    return (p0, g1*p0-g0*p1, g2*p0-g0*p2, g3*p0-g0*p3)
