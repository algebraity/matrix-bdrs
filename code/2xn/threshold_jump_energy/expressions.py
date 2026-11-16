"""Exact arithmetic for the before-use threshold/forced-energy proof.

This module has no solver, search, quadrature, process or main routine.
It returns positive rational factors whose logarithms are the signed defects.
No completed finite calibration is asserted by this implementation proposal.
"""

from fractions import Fraction


def _fraction(value):
    if isinstance(value, float):
        raise TypeError('Use an exact rational input, not a binary float.')
    return Fraction(value)


def _model(k, c, rho):
    k = tuple(_fraction(v) for v in k)
    c = tuple(_fraction(v) for v in c)
    rho = _fraction(rho)
    if not k or len(k) != len(c):
        raise ValueError('Use a nonempty common finite column set.')
    if min(k+c+(rho,)) <= 0:
        raise ValueError('Ratios, masses and rho must be strictly positive.')
    total = sum(c)
    return k, tuple(v/total for v in c), rho


def exact_step_data(k, c, rho, current, previous):
    """Return the exact physical step, comparison ratios and window predicates.

    The logarithm of input_defect_ratio is delta_in; the logarithm of
    output_defect_ratio is delta_out. No logarithms are approximated here.
    """
    k, c, rho = _model(k, c, rho)
    x, y = _fraction(current), _fraction(previous)
    if min(x, y) <= 0:
        raise ValueError('Both scalar states must be strictly positive.')
    A = tuple(1+kk*x for kk in k)
    B = tuple(1+kk*y for kk in k)
    C = tuple(1+kk*x*x/y for kk in k)
    rows = (k, (Fraction(1),)*len(k))
    Wa, Wb, Wbare, Ll = [], [], [], []
    for row in rows:
        Wa.append(sum(kk*cc/aa for kk, cc, aa in zip(row, c, A)))
        Wb.append(sum(kk*cc/bb for kk, cc, bb in zip(row, c, B)))
        Wbare.append(sum(kk*cc/zz for kk, cc, zz in zip(row, c, C)))
        Ll.append(sum(kk*cc*bb/(aa*aa) for kk, cc, aa, bb in zip(row, c, A, B)))
    xi = tuple(bb*zz/(aa*aa) for aa, bb, zz in zip(A, B, C))
    input_means = tuple(Ll[i]/Wbare[i] for i in range(2))
    kappa = tuple(Ll[i]*Wb[i]/(Wa[i]*Wa[i]) for i in range(2))
    actual_next = rho*Ll[1]/Ll[0]
    diagonal_current = rho*Wa[1]/Wa[0]
    diagonal_previous = rho*Wb[1]/Wb[0]
    diagonal_bare = rho*Wbare[1]/Wbare[0]
    return {
        'actual_next': actual_next,
        'diagonal_current': diagonal_current,
        'diagonal_previous': diagonal_previous,
        'diagonal_bare_extrapolation': diagonal_bare,
        'column_input_factors': xi,
        'row_input_means': input_means,
        'row_output_moment_products': kappa,
        'input_defect_ratio': actual_next/diagonal_bare,
        'output_defect_ratio': actual_next*diagonal_previous/(diagonal_current*diagonal_current),
        'curvature_second_difference_ratio': diagonal_bare*diagonal_previous/(diagonal_current*diagonal_current),
        'threshold_in_full_extrapolation_window': tuple((1-kk*y)*(y-kk*x*x) <= 0 for kk in k),
    }


def conservative_jump_constants(k, c, rho):
    """Return exact fixed-data bounds in proof (27)-(28), or the constant case.

    For a nonconvergent actual orbit, infinitely many absolute log-velocity
    jumps must exceed epsilon_t. This is a necessary condition only.
    """
    k, c, rho = _model(k, c, rho)
    pair = next(((i, j) for i in range(len(k)) for j in range(i+1, len(k))
                 if k[i] != k[j]), None)
    if pair is None:
        return {'constant_ratio_case': True, 'constant_scalar_tail': rho/k[0]}
    i, j = pair
    xlo, xhi = rho/max(k), rho/min(k)
    den_i, den_j = 1+k[i]*xhi, 1+k[j]*xhi
    b1 = c[i]*k[i]*xlo/(den_i*den_i)
    b2 = c[i]*c[j]*(k[i]-k[j])**2*xlo*xlo/(den_i*den_i*den_j*den_j)
    mu_lower = min(Fraction(1, 2), 4*b2)
    mu_upper = 1-min(Fraction(1, 2), 4*b1)
    strong_convexity = 1/mu_upper-1
    epsilon_y = mu_lower*mu_lower*min(Fraction(1), strong_convexity)/2
    epsilon_t = epsilon_y/mu_upper
    return {
        'constant_ratio_case': False,
        'distinct_pair_indices': (i, j),
        'absorbing_scalar_interval': (xlo, xhi),
        'bernoulli_slope_lower': b1,
        'bernoulli_variance_lower': b2,
        'mu_lower': mu_lower,
        'mu_upper': mu_upper,
        'potential_strong_convexity_lower': strong_convexity,
        'epsilon_y': epsilon_y,
        'epsilon_t': epsilon_t,
        'adjacent_scalar_ratio_gap': 1+epsilon_t,
    }
