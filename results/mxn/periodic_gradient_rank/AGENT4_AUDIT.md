# Agent4 complete periodic-gradient rank audit

Recorded2026-11-16 09:39 UTC. **PASS** for all four sections of
[PROOF.md](../../../proofs/mxn/periodic_gradient_rank/PROOF.md), SHA256
`e030c57fce8205ff90b33cfeff4ef1ae12ba6bb10991de5fa85e55809c9bc291`.
Shape arbitrary positive finite m×n, period any p; positive K/r/c
and actual positive phase equations. No solver, variables, assertions,
numerical-rank estimate or external theorem is used by this audit.
Specialized Lean and any production constraint interface remain separate.

The exact gradient factorization has the correct phase-gauge sign:
`diag(c)*H*diag(1/lambda)=Kᵀ*A`, with `A_it=r_i/(Kz_t)_i`.
Both diagonal factors are invertible. Column-image containment therefore
proves rank H≤rank K≤m, without equal totals, rotation or extrapolation
assumptions beyond the stated actual output equations.

Positive changes of phase representatives scale the reciprocal columns
invertibly and are absorbed by positive output gauges. Original-input
recentering multiplies K on the right by the positive diagonal x0 and
the reciprocal matrix on the left by that same diagonal. Both ranks
are preserved. At most d positive proportional row classes give rank K≤d;
the alternative exact coalescence argument is also valid.

For the normalized gradient hull, the scalar lambda cancels and the
coefficients are `A_it*s_i/sum_l(A_lt*s_l)`. They are positive and sum
to one. These coefficients may vary with time; the finite collection of
normalized row points is the same at every phase. Any functional varying
on those points has its gradient value strictly between the two extremes.
No converse interpolation or independently selectable coefficient claim
is made.

The cleared reciprocal minor identity multiplies by all k² positive
entries, leaving in each determinant term exactly the entries outside
one selected position in each row. The stated degree k²−k and exact zero
set are correct. The six-column/five-class determinant and five-column/
four-class minors follow for arbitrary profiles. Rounded-center rank alone
is expressly insufficient for a nearby unknown root. The proof supplies
necessary conditions only, with no small-row/global convergence or actual
cycle-existence conclusion. Parent's solver is not modified by this audit.
