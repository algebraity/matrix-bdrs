# Physical three-column determinant/curl work reduction

Recorded 2026-11-16T22:42:38.269574+00:00. Complete seven-section before-use derivation:
[THREE_COLUMN_CURL_REDUCTION.md](../../../proofs/general/two_reversible_row_metrics/THREE_COLUMN_CURL_REDUCTION.md).
Agent2 fully read the entire proof, recomputed every displayed family
coefficient and checked the Stokes signs; analytic PASS. Other peer
reviews remain separately recorded. There is no new implementation or
execution result in this packet.

For the actual m-by-3 full-column-rank mirror model, the entropy and
conditional covariance Hessians have exact three-simplex determinant
formulas. In exactly three rows the conditional Gram determinant is
an explicit detK squared factor times positive masses and positive
input factors. The scalar physical curl instead has a numerator linear
in the conditional covariance. Its sign and size are not fixed by
positivity of that determinant.

The hand-derived uniformly positive3x3 control family makes that
algebraic distinction explicit: detK tends to zero while the curl
has a nonzero limit, and two rational parameters give opposite curl
signs with positive determinants. This is not an energy-sign or
dynamical counterexample and not a convergence family.

The resulting actual endpoint-plus-oriented-triangle inequality (16)
is an explicit sufficient whole-trajectory target. It remains
UNPROVED. The area representation differs from the older entropic
work law only by the stated bounded compact-tail boundary correction;
no additional paid loss is inferred. General3x3/mx3 convergence stays
open, and transposition does not transfer this column-side derivation
to the separate3xn dynamics. No solver, numerical campaign, period
claim, formal client, source mutation or README edit is introduced.
