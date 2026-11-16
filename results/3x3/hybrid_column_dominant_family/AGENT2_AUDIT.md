# Agent2 complete infinite-family review

**Full analytic/source and different-method arithmetic PASS.** Agent2
read all three sections of
[the proof](../../../proofs/3x3/hybrid_column_dominant_family/PROOF.md),
SHA256 be5790709f913ddd83cc6fb1f1cf948d58bcf55f94a06fdbc732f7613a0fcf47,
and the complete author checker a65a8574. No numerical, solver or
compiler worker was started.

For every real L>=4, the displayed kernel is positive, has
determinant(L-1)^2 and exact largest cross-ratio L^2. Its column
spreads and exact Theta_c are correct. At T0 the positive coarse
term satisfies chi*2L^2/(T0+2L^2)=1/3 exactly; the omitted positive
overlap term makes chi*q_c strictly smaller. Increasing T preserves
that bound. The hybrid product is at most chi*q_c for EVERY positive
probability r, so the complete all-original-start convergence theorem
applies with no extra reachability or rank assumption.

The earlier-test separation is correctly confined to uniform r and
T=T0. The exact row-overlap formula, q_r factorization, A denominator
and N/(3DA) gap all check. Both supplied universal positivity proofs
are sound: the simple polynomial inequalities already force N>0,
and the complete degree-seven shifted polynomial has all positive
coefficients. The old chi^2 coefficient is strictly above1/3 at
every L>=4. Neither older-test failure nor this sufficient family is
represented as a necessary convergence/divergence criterion.

The independent
[auditor](../../../code/3x3/hybrid_column_dominant_family/independent_audit.py),
SHA256 b558bd26bc118229d5454ac7deb3747073bd3b301a609fa7b9ee0c2de4d7c790,
imports no production code. Instead of direct convolution/binomial
translation, it reconstructs the degree-seven shifted polynomial from
eight exact evaluations using Newton forward differences and falling
factorials. All eight coefficients match and are positive. Raw spread
and marginal computations also cover five rational L values, including
nonintegers, with fifteen T values. Replay
**12:46:39.056746–.060796 UTC** passed; see
[AGENT2_EXACT_CHECK.json](AGENT2_EXACT_CHECK.json).

Rational L,T give rational actual input K_L and column masses; arbitrary
r may itself be real. Equal positive total scaling is valid. The matrix
convergence/geometric conclusions inherit the fully reviewed generic
hybrid theorem. Literal auxiliary convergence, universal3-column
convergence, a dimension threshold and a new formal family theorem are
not asserted. Parent hybrid Lean coverage and this family client must
be tracked separately.
