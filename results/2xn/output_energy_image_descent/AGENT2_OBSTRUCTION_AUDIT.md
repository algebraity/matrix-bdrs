# Agent2 full compact-image output-energy obstruction review

Full six-section analytic and complete checker-source PASS.
The independent exact replay passed 2026-11-16
19:24:16.259307–19:24:16.268315 UTC; its receipt is
[AGENT2_OBSTRUCTION_REPLAY.json](AGENT2_OBSTRUCTION_REPLAY.json).
No solver, compiler, quadrature or floating-point energy evaluation
was used by this audit.

Pinned sources are the [proof](../../../proofs/2xn/output_energy_image_descent/OBSTRUCTION.md),
SHA256 `85e7829fe883b0cc98bd71a2e3254c9eab276e73c27e5ca87f5ea9d02e3bd448`,
and [checker](../../../code/2xn/output_energy_image_descent/check_obstruction.py),
SHA256 `b7f1ca0c2aa822e426e19cb8b5e9ab983fd193cc67f6a13d887c158bd48c2488`.
The original conditional reduction remains unchanged at
`4a1d48bb54f565e927e2cd1b5ebc4f22a21d9e8d505133543972867b6a6d4d7f`.

I checked all ten rational physical premises, including BOTH older
and previous states in the absorbing interval, the exact compact
image compatibility, the true two-step F trajectory, fixed-point
bracketing signs and three positive ratio intervals. The positive
fixed point is bracketed without approximation. Its ordinary-diagonal
monotonicity and nonnegative physical output potential give
V(logx)<C*A exactly as stated.

The elementary logarithm bounds are strict: log(3/2)>2/5, its
doubling gives A>4/5, the positive exponential series gives A<1,
and logq<q-1 gives B<1/8 and C<1/7. The new and old squared
output velocities are respectively A^2 and B^2 with correct signs.
The lower bound3793/22400 and its positive excess179/67200 above
1/6 are exact. In particular no positive quadrature output is used
as evidence for the inequality.

I checked both literal original updates and cumulative row ratios,
positive original input/start and column sums. Using the actual
input as kernel multiplies all ratios by the previous state; the
displayed log-coordinate translation preserves the residual,
fixed-point-normalized potential and output kinetic term. The
energy change belongs to the SAME actual physical model.

This refutes strict one-step descent of this particular output
energy on D1=G(I^2), including at a point reached after a valid
original update. It does not refute the conditional compact-limit
implication, the forced-energy/ISS identities, a full-excursion
budget, corrected multistep energy or unrestricted two-row
convergence. No periodic orbit, nonconvergence witness, deeper-image
theorem or production assertion is inferred.
