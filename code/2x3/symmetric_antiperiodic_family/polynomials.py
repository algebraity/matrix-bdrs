"""Pure factored polynomial proposal; no solver, query assertions or processes.

Arguments may be exact numbers or elements of a commutative polynomial ring.
Returns the three pairs (g_i,p_i) for g_i + eta*p_i = 0.
The accompanying proof specifies all strict positivity domains.
"""


def direct_polynomials(M, b, c, d):
    numerators = [
        ((M*c+1)*(1-M*b), (c+1)*(1-b), (c+M)*(M-b)),
        ((M*d+1)*(c-M), (d+1)*(c-1), (d+M)*(M*c-1)),
        ((M*b+1)*(d-M), (b+1)*(d-1), (b+M)*(M*d-1)),
    ]
    denominators = [
        ((M*d+1)**2, (d+1)**2, (d+M)**2),
        ((M*b+1)**2, (b+1)**2, (b+M)**2),
        ((M+c)**2, (c+1)**2, (M*c+1)**2),
    ]
    result = []
    for (lo, mid, hi), (ld, md, hd) in zip(numerators, denominators):
        result.append((mid*ld*hd, lo*md*hd+hi*ld*md))
    return result


def compressed_polynomials(T, b, c, d):
    def phase(U, V, Y, R, Z, S):
        P = V**2+T*U*V+U**2
        A = 2*V**2+2*T*U*V+(T**2-2)*U**2
        B = T*V**2+4*U*V+T*U**2
        C = (T**2-2)*V**2+2*T*U*V+2*U**2
        return ((Y+R)*(Z-S)*P**2,
                (U+V)**2*(C*Y*Z+B*(Z*R-Y*S)-A*R*S))
    return [phase(1,d,1,c,1,b), phase(1,b,1,d,c,1), phase(c,1,1,b,d,1)]


def eliminate_eta(pairs):
    (g0,p0),(g1,p1),(g2,p2) = pairs
    return p0, g1*p0-g0*p1, g2*p0-g0*p2
