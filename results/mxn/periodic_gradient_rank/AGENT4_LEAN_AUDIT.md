# Agent4 full reciprocal-rank Lean baseline audit

Recorded2026-11-16 09:47 UTC. **PASS** after a full read of
[PeriodicGradientRank.lean](../../../lean/mxn/periodic_gradient_rank/PeriodicGradientRank.lean).
The frozen five-module/seven-file manifest SHA256 is
`ab3e666ba9371b0c442a6d9e7cf386ec02a0366a7183a0d47ee976238fe4f9f4`.
All hashes match09:47:27.444902 UTC in
[AGENT4_LEAN_MANIFEST_CHECK.json](AGENT4_LEAN_MANIFEST_CHECK.json).
The unchanged four dependencies were independently read in the earlier
generic dynamics/no-period-two/projective-reduction audits. No compiler
or solver was invoked here; Agent3's final object is09:45:42.642501 UTC.

The theorem takes any finite actual positive input/output images with
independent positive phase gauges. Its algebraic factorization is
`H=diag(1/c)*(Kᵀ*A)*diag(lambda)`. This is equivalent to the analytic
factorization with the reciprocal gauges on the other side. The inverse
Sinkhorn-gradient lemma has the right sign and all required positivity
hypotheses; no common total or common phase gauge is used.

Successive matrix-product rank inequalities prove rank H≤rank K and
the row-count bound. No injectivity or invariance of the reciprocal
phase span is assumed. Selecting any square minor larger than the
row count, including selections with repeated indices, yields zero
determinant by the rank bound. The supplied output directions need
not be permutation generated or satisfy a recurrence, so actual
periodic profiles are included once their phase equations are supplied.

The baseline formal scope is only factorization, rank and vanishing
oversized reciprocal minors. Strict positive normalized-row convex-hull
properties, proportional-row-class deductions, explicit original
recentering and clearing reciprocal determinants into polynomial
constraints are analytically audited separately and are not asserted
as new theorems in this module. No production solver interface or
small-row sufficiency/global convergence conclusion is promoted.
Only `propext`, `Classical.choice`, `Quot.sound` are reported axioms.
