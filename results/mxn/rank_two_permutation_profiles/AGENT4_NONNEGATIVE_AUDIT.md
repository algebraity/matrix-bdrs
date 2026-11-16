# Independent audit of fixed nonnegative advance

Agent4 full analytic review, completed 2026-11-16 07:56 UTC and recorded
**2026-11-16 08:03 UTC**: **PASS** for
[NONNEGATIVE_ADVANCE.md](../../../proofs/mxn/rank_two_permutation_profiles/NONNEGATIVE_ADVANCE.md).
Matrix sizes m-by-n are arbitrary, ordinary kernel rank is at most two,
and any finite period is allowed. No numerical/SMT search or interval
arithmetic is used. Specialized Lean binding remains separate.

The positive finite orbit constructs its own invariant gauge g, so the
advance becomes a nonnegative row-stochastic matrix without invoking
a Perron or irreducibility theorem. Column covariance and positive
phase homogeneity preserve the actual BDRS relations. Their gradient
factorization gives rank at most two for the full reciprocal temporal
matrix, with arbitrary positive c and positive phase gauges.

The finite convex hull of actual temporal coordinate profiles is
invariant under temporal rotation. The proof supplies the finite-vertex
argument rather than assuming an external polytope theorem: a smallest
generating subset is precisely the extreme-point set and is permuted
by rotation. Reciprocal vertices are actual reciprocal coordinate
profiles, so their span has dimension at most two and is invariant.
Their positive fixed sum splits this span into a fixed line and a
zero-sum subspace of dimension at most one. A finite-order real action
on that last subspace has square equal to the identity. Reciprocation
then transfers period at most two to the vertices and convexity to all
coordinate profiles. The in-project universal no-period-two theorem
closes the argument.

Crucially, the argument asserts invariance only of the span of
reciprocal **vertices**, not of the entire reciprocal row span. The
convex-hull reduction supplies the invariance needed for the dimension
argument. This excludes the additional premise of one fixed
nonnegative linear advance; no such advance is asserted for arbitrary
rank-two BDRS cycles. It proves neither unrestricted rank-two cycle
exclusion nor global convergence. The optional normalization of unequal
marginal totals rescales S and all gauges in the stated direction.
