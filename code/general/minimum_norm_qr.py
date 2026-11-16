"""Minimum Euclidean norm correction for a real, full-row-rank system.

For J.T = Q R with thin orthonormal Q, solve R.T y = F and return Q y.
This avoids forming J*J.T. It is numerical guidance, not a rank certificate.
"""
import mpmath as mp


def minimum_norm_step(jacobian, residual):
    m, n = jacobian.rows, jacobian.cols
    assert 0 < m <= n and residual.rows == m and residual.cols == 1
    assert all(mp.isfinite(x) and not isinstance(x, mp.mpc) for x in jacobian)
    assert all(mp.isfinite(x) and not isinstance(x, mp.mpc) for x in residual)
    q, r = mp.qr(jacobian.T, mode="skinny")
    y = mp.matrix(m, 1)
    for i in range(m):
        if r[i, i] == 0:
            raise ZeroDivisionError("Numerical QR diagonal is zero")
        y[i] = (residual[i] - mp.fsum(r[j, i] * y[j] for j in range(i))) / r[i, i]
    return q * y
