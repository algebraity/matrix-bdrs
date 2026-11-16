# Independent full analytic audit: rank-two permutation profiles

Agent2, recorded **2026-11-16 07:51 UTC**. I read the complete
[proof](../../../proofs/mxn/rank_two_permutation_profiles/PROOF.md)
and result report; all claims pass semantic/mathematical audit.

The gradient factorization correctly has a fixed invertible diag(c) on
the left and phase-dependent positive gauge diagonal on the right.
Thus arbitrary c need not commute with P. The positive finite orbit
sum is P-fixed and splits the cyclic span using the coordinate sum.
For multiple permutation cycles the zero-sum fixed line can be nonzero;
the proof correctly allows a=+1 and only concludes P²=Id on the span.
It does not incorrectly identify a fixed positive vector with ones.
The inherited no2 theorem then excludes the remaining nonconstant
period-two possibility under arbitrary positive phase gauges.

The weighted-permutation extension constructs a positive fixed orbit
sum after removing the positive scalar cycle factor. Diagonal conjugacy
preserves ordinary rank and marginal vectors; the conjugated weighted
permutation is exactly its0/1 permutation because its row sums equal1.
The Sinkhorn column-gauge identity and scalar phase rescalings preserve
all recurrence relations. No kernel covariance, marginal invariance,
Perron theorem, generic-init premise or unrestricted global rank-two
convergence conclusion is imported. Agent3 review and specialized Lean
wrapper remain separate; no new solver cut is asserted by this audit.
