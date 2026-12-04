"""Numerical spectrum of the six-step return derivative at Ma's 36x6 cycle.

The derivative of G = P^{-1} o Phi at the cycle point is DG(h1, h2) = (P^{-1} h2, P^{-1} Gamma (2 h2 - h1)),
with the exact rational matrix Gamma of gen_data.py, and the six-step return derivative of Phi is
DG^6. The Lean theorem certifies the real eigenvalue near 2.177 and the one near 1.0e-9; this
script lists the whole spectrum in floating point.
"""
import numpy as np

from gen_data import G

Gm = np.array([[float(x) for x in row] for row in G])
Pinv = np.roll(np.eye(6), 1, axis=1)  # (P^{-1} x)_j = x_{j+1}
DG = np.block([[np.zeros((6, 6)), Pinv], [-Pinv @ Gm, 2 * Pinv @ Gm]])
ev = np.linalg.eigvals(np.linalg.matrix_power(DG, 6))
for lam in sorted(ev, key=lambda z: -abs(z)):
    print(f'{lam.real: .6e} {lam.imag:+.6e}i   |lambda| = {abs(lam):.6e}')
