# Convergence from temporal row compression at four rows and rank three

For a strictly positive matrix with four distinct row directions and
ordinary rank three, the whole original BDRS history converges if the
row responses at every pair of consecutive bare inputs eventually span
only three dimensions. The result permits any finite column count,
positive equal-total targets and positive original start, and covers
aperiodic histories. All three independent full mathematical reviews pass.

The temporal-rank hypothesis is an additional condition on the actual
history. It is not proved automatic. This is a conditional convergence
theorem, not a proof that every counterexample needs five row directions.
Specialized Lean verification is pending.

## Exact condition and whole-tail reduction

Keep the actual cumulative columns and bare inputs

    z_n=Q_n^2/Q_(n-1), Q_(n+1)=S_K(z_n),
    Pi(z)_ij=Kij*z_j/(K_i dot z).

Each four-by-N posterior array Pi has rank three. The hypothesis is

    rank[Pi(z_n) | Pi(z_(n+1))]=3

at every step of some tail. The concatenation is horizontal; its rank
could otherwise be four.

Let beta span ker(K^T). Its fixed nonzero support contains at least
three rows. The left null line of Pi(z) is beta_i*(K_i dot z).
The hypothesis therefore fixes all ratios of the row denominators
on that support throughout the tail. A single fixed positive row

    L_star=sum_(i in support beta) [r_i/(K_i dot z_e)]*K_i

with target equal to the sum of those row targets reproduces their
entire denominator contribution at every visited tail input. Keeping
the other rows leaves at most two positive rows. Induction preserves
the same infinite sequence of bare inputs and cumulative columns.
This is a history-specific reduction; it is not an equality of the two
ordinary maps on every positive input.

The unchanged tail pair has a valid positive original realization for
the merged model. The already complete
[two-row theorem](../../2xn/global_arc_reflection/CHORD_GLOBAL_REPORT.md)
then gives a strictly positive matrix limit and hence a positive limit
of the common column direction. Continuity of the ORIGINAL K response,
followed by Euler's identity and the original equal totals, proves
that direction is an original fixed column q_star. The original limit is

    diag(r/(K q_star))*K*diag(q_star),

with positive factors and BOTH prescribed original margins. No original
seed, auxiliary, target or common total is replaced in this completion.

## Necessary behavior of any remaining failure

A nonconvergent four-row rank-three history with four distinct row
directions must have rank-four consecutive posterior concatenations
at arbitrarily late times. This conclusion has no period restriction.
It does not bound the number, magnitude or work of those events.
Three-row rank-three, four-row rank-three without the condition above,
and full-rank four-row convergence remain open.

The [complete proof](../../../proofs/4xn/temporal_row_compression/PROOF.md)
contains six sections and193 lines. The
[final mathematical gates](FINAL_MATH_GATES.json),
[author record](AUTHOR_SOURCE_RECORD.json),
[exact source equivalence](PUBLIC_SOURCE_EQUIVALENCE.json) and
[verification note](VERIFICATION.md) retain all three independent reviews.
The [frozen manifest](ANALYTIC_SOURCE_MANIFEST.json) pins the canonical
body, records and direct closed two-row dependencies. The original
before-use body retains its historical pending-review header; the final
gates record the completed reviews.

Derivation and publication UTC times are recorded separately in the
source records. Matrix shape is4-by-N with rank3; parameters are arbitrary
strictly positive data subject to the stated observed tail condition.
No solver or compiler, numerical rank test, interval evaluation or new
mathematical program was run. Period, solver variables/assertions and
arithmetic precision are inapplicable to this exact real proof. The
specialized theorem has no new Lean certificate. Earlier frozen packets
and README remain unchanged. The universal five-direction goal is active.
