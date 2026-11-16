"""Pure exact polynomial monodromy proposal; no solver or floating point.

Physical T, eta_num and eta_den are fixed BEFORE differentiation. Supplying
the completed eta-elimination polynomials afterwards is legitimate; taking
derivatives of those substituted polynomials instead is not.
"""


def response_derivatives(T, eta_num, eta_den, U, V, Y, R):
    """Return N,D,N_U,D_U,N_Y,D_Y at current U/V, previous Y/R.

    All numerator/denominator inputs are positive in the physical domain.
    No division is performed. Formulas differentiate with respect to U,Y
    while holding T, eta_num, eta_den, V and R fixed.
    """
    P = V**2 + T*U*V + U**2
    Q = (U+V)**2
    A = 2*V**2 + 2*T*U*V + (T**2-2)*U**2
    B = T*V**2 + 4*U*V + T*U**2
    C = (T**2-2)*V**2 + 2*T*U*V + 2*U**2
    Pu = T*V + 2*U
    Qu = 2*(U+V)
    Au = 2*T*V + 2*(T**2-2)*U
    Bu = 4*V + 2*T*U
    Cu = 2*T*V + 4*U
    N = eta_den*(Y+R)*P**2 + eta_num*Q*(R*A+Y*B)
    D = eta_den*(Y+R)*P**2 + eta_num*Q*(R*B+Y*C)
    Nu = (2*eta_den*(Y+R)*P*Pu +
          eta_num*(Qu*(R*A+Y*B)+Q*(R*Au+Y*Bu)))
    Du = (2*eta_den*(Y+R)*P*Pu +
          eta_num*(Qu*(R*B+Y*C)+Q*(R*Bu+Y*Cu)))
    Ny = eta_den*P**2 + eta_num*Q*B
    Dy = eta_den*P**2 + eta_num*Q*C
    return N, D, Nu, Du, Ny, Dy


def log_jacobian_numerator(T, eta_num, eta_den, U, V, Y, R):
    """Return (row-major matrix numerator, positive denominator).

    Their quotient is the log pair Jacobian [[a,-b],[1,0]].
    """
    N, D, Nu, Du, Ny, Dy = response_derivatives(
        T, eta_num, eta_den, U, V, Y, R)
    den = N*D
    return (U*(Nu*D-N*Du), Y*(Ny*D-N*Dy), den, 0), den


def matmul2(left, right):
    """Row-major exact two-by-two matrix product, left times right."""
    a, b, c, d = left
    e, f, g, h = right
    return a*e+b*g, a*f+b*h, c*e+d*g, c*f+d*h


def index_numerator(matrix, den, shift_sign):
    """Numerator of det(I+shift_sign*matrix/den), denominator den²."""
    if shift_sign not in (-1, 1):
        raise ValueError("shift_sign must be -1 or 1")
    a, b, c, d = matrix
    return den**2 + shift_sign*den*(a+d) + a*d-b*c


def anti8_half_product(T, eta_num, eta_den, d, a, q, p):
    """Return W,H for the formal product J3 J2 J1 J0 / H.

    It is the actual DG^4 only when the four physical phase equations hold.
    Weak endpoint repetitions need no distinctness assumption here.
    """
    charts = ((1, d, 1, p), (a, 1, 1, d),
              (q, 1, a, 1), (p, 1, q, 1))
    product = (1, 0, 0, 1)
    den = 1
    for chart in charts:
        numerator, step_den = log_jacobian_numerator(
            T, eta_num, eta_den, *chart)
        product = matmul2(numerator, product)
        den = step_den*den
    return product, den
