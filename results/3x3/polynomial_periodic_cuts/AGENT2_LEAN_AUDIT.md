# Agent2 full audit of the hybrid periodic-profile polynomial client

**PASS complete semantic/source/hash audit, 2026-11-16 UTC.**
[Frozen hash receipt](AGENT2_LEAN_FROZEN_CHECK.json) matches all 26
files and 22 Lean modules in manifest `9c352e410f98fc1e3da7c213a04d373c5dcd041a94c5a4e4a2d312a9f13d3f1d`.
No Agent2 compiler was run. Both complete new sources and the full
[pre-use route](../../../proofs/3x3/polynomial_periodic_cuts/FORMAL_PROFILE_ROUTE.md)
were read; the earlier frozen hybrid sources remain unchanged.

`HybridProfiles.lean` exposes the original normalized-box convergence
argument for every positive exact recurrence Q, not merely the literal
original-start recurrence of K. Its arbitrary first two values are
retained, and `R1_original` binds convergence at seed Kdiag(Q1), Q1/Q0.
The periodic theorem constructs the positive scalar lift of a profile
with arbitrary positive phase gauges and projective period. Its first
pair is exactly unchanged, so the convergence and projective-periodic
nonconvergence theorems concern the same actual original seed. This
closes the off-slice issue directly. A nonconstant direction sequence
suffices; repeated individual phase values remain allowed.

`HybridPolynomialCuts.lean` proves the four-product minimum equivalence
for arbitrary nonnegative chi,u,v, by both monotonicity and all four
minimizer cases. Its positive denominator clearance uses g≥1 and
preserves equality. The resulting four inequalities are nonstrict.
The composed top obtains overlap complements' nonnegativity from the
actual valid row/column certificates and applies the preceding profile
theorem. No probability normalization, rank, covariance, stationary
advance, common phase gauge or pairwise phase injectivity is hidden.
The marginals' equal positive totals and all positivity hypotheses
remain explicit.

The formal result applies at arbitrary positive finite shape with
valid finite overlap certificates, and therefore supports the intended
exact-max three-by-three instance. Exact maximum construction,
canonical diagonal normalization, finite modulo-time query emission,
positive denominator elimination, repeated-direction structural
clauses and optional pair-product literal clients are not asserted to
be newly formal by these two sources. Their analytic/source audits
remain separately recorded. No solver SAT/UNSAT certificate or global
three-by-three convergence claim follows from this chain alone.
