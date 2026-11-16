# Agent4 full four-row cyclic-rank-four audit

Recorded2026-11-16 09:25 UTC. **PASS** for all four sections of
[PROOF.md](../../../proofs/4x6/cyclic_rank_four_exclusion/PROOF.md).
Scope: a full rotating-six profile on six columns, uniform positive
column masses, cyclic reciprocal rank exactly4 and at most4 actual
positive rows or proportional row classes. No solver query or new
periodic witness is involved.

The rank bound makes K have exactly four independent rows and identifies
its whole row space with the reciprocal cyclic span. Positivity supplies
the constant line. Primitive-component necessity and the remaining
one-dimensional finite orthogonal action give precisely a fixed line
plus an anti-half-turn space. This uses equality of the spaces; it would
not hold for a rank-three reciprocal profile in a rank-four kernel.

Injectivity of Kᵀ transfers the same temporal anti-half-turn pattern to
the positive coefficients r_i/L_i. The reciprocal pair-sum identity
then forces all three squared deviations of L_i to be equal. Thus each
coefficient is one affine decreasing function of L_i, with a fixed
positive slope. Substitution yields a symmetric matrix Q without any
assumed spatial covariance of K. The two opposite-phase equations and
symmetry of Q force the skew orientation to vanish.

The strict orientation contradiction has now also received the complete
independent1176-coefficient audit described in
[AGENT4_ORIENTATION_AUDIT.md](../../6columns/rotating_gradient_rank/AGENT4_ORIENTATION_AUDIT.md).
The exact6-fraction expansion passed09:24:39.289582–.321246 UTC. The
positive h example and its constant/primitive/sign decomposition agree
with the claimed cyclic rank4; it is a profile example only.

The coalescence extension preserves all actual phase equations. The
remaining four-row case with reciprocal cyclic rank3 is expressly open.
Ordinary rank4 with additional rows, nonuniform marginals and arbitrary
six-phase trajectories are outside the theorem. Full specialized Lean
verification remains separate; no five-row existence or row minimum
claim is made.
