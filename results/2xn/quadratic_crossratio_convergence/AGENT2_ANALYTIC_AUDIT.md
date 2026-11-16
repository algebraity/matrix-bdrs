# Agent2 complete analytic review

Recorded 2026-11-16 18:50:11 UTC. Full eight-section analytic PASS
for [PROOF.md](../../../proofs/2xn/quadratic_crossratio_convergence/PROOF.md),
SHA256 `d23dcb2d47c03902b9c27487222ba844e1830ce5526ce1a8c1f177729056525e`.
No search, solver, compiler, or sampled-sign calculation was used.

I checked the attained positive ratio normalization and its exact
identity with two-row matrix cross-ratios. The tilted-probability
total-variation formula, pointwise chord inequality, rational square
gap, logistic range inequality and covariance sign are correct,
including repeated ratios, constant ratios and one column. Their
common tilt is the SAME physical posterior in both actual partial
derivatives, and rho cancels as required. The rational comparison
441/961<23/50 gives the asserted independent closed rectangle.

I independently multiplied the pair matrices and checked all four
leading principal entries and determinants of theta Q-A^T Q A.
The values stated for theta=99/100 are exact and strictly positive.
The matrix-variance identity extends their inequalities to the
entire rectangle using nonnegative corner weights. The lower and
upper Euclidean comparisons with E are also exact square identities.

The coordinatewise telescoping mean-value argument correctly allows
the two coefficients to come from different intermediate points;
the proof bounds the whole rectangle rather than identifying those
points. Both zero-coordinate differences are harmless. This gives
a global finite-difference contraction on the entire real log-pair
plane, with no local basin, finite-prefix box, positive lower
variance, or eventual forcing assumption.

I checked the existing positive scalar fixed-point equation and the
inductive comparison to its fixed pair. This proves geometric
convergence of every positive scalar history in this contrast class.
The deterministic original scalar construction uses the SAME input
and auxiliary start, and the displayed positive limiting factors
have the correct column and equal-total row marginals. No unresolved
universal scalar-convergence hypothesis replaces that class-specific
proof.

The analytic conclusion is global all-positive-start two-row
convergence when Gamma<=676/25, including Gamma<=27, with arbitrary
positive equal-total marginals. Complete specialized code and Lean
bindings remain separate. The theorem gives neither unrestricted
two-row convergence nor a three-row/three-column extension, and this
review authorizes no new README convergence entry or live query edit.

The entire exact checker `check.py`, SHA256
`8e4726683b3e03498b6db1af9ba54752450c55b110c42a9c7334e53cabf08b4f`,
was subsequently read and independently replayed at
18:54:02.609780–18:54:02.881977 UTC. The pinned
[AGENT2_EXACT_REPLAY.json](AGENT2_EXACT_REPLAY.json) records PASS for
all ten symbolic identities, four positive-definite vertex checks
and twenty exact physical fixtures, with Sympy1.14.0 and unbounded
Fraction arithmetic. The fixtures include constant and repeated
ratios, the full rational contrast boundary, unnormalized positive
column masses and extreme positive scalar pairs. The raw derivative
quotients independently match both expectation differences. No
floating-point convergence test or solver call occurs. These checks
calibrate the source; the universal inequalities remain the analytic
proof and await their specialized Lean binding.
