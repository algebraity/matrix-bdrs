# Physical neighborhood implementation and exact scope

This implementation follows the fully reviewed [formal route](FORMAL_ROUTE.md),
SHA b091da95. The final statement uses the raw positive parameter triple
`(K,r,c)` directly. It therefore needs no preliminary normalization of the
common marginal total. Its parameter neighborhood is open in the full finite
parameter space; equal target totals are imposed on the nearby original
iteration when its two prescribed limiting margins are concluded.

The principal tops are
`BDRS.RankTwoNeighborhood.rank_two_has_all_pairs_neighborhood` and
`BDRS.RankTwoNeighborhood.positive_rank_two_has_original_convergence_neighborhood`.
For every positive finite matrix of ordinary rank at most two and every positive
equal-total target pair, they derive a joint open parameter neighborhood in which
all actual projective pair histories converge. The original top covers every
positive auxiliary start for each nearby equal-total datum and returns positive
scaling factors of the same input matrix with both original prescribed margins.
No factorization, supplied scalar trajectory, local norm, absorbing set,
convergence or energy-budget hypothesis remains in these tops.

The finite positive original seed `K diag(Q1), Q1/Q0` derives the all-pairs base
basin from the frozen ordinary-rank theorem. Convergence of one actual matrix
row recovers all cumulative column ratios. Strict positive weighted averages
prove uniqueness of the normalized fixed direction; a common limiting direction
is not assumed.

At that positive fixed direction the actual derivative is derived as the
anchored inertial block `(2A,-A; I,0)`. Its balanced channel is a reversible
positive Gram operator. The weighted-mean-zero spectral construction proves its
eigenvalues belong to `[0,1)`. A modal shear and scale give one fixed continuous
linear coordinate equivalence and a strictly contracting derivative norm. Zero
eigenvalues are retained. The finite spectral maximum contains zero, so the
one-column, zero-dimensional case needs no nonexistent eigenvector or positive
spectral lower bound.

Joint actual parameter/state differentiability transports that fixed derivative
bound to one fixed-center ball. A small center drift derives a self-map and an
attracting fixed point by Banach, without an implicit-function theorem or a
supplied nearby fixed point. A common positive parameter box gives a common
compact log-pair absorber after two iterations. Base attraction and compactness
give one finite entry time; joint continuity of that finite iterate transfers
entry to a parameter neighborhood. All histories then converge in the same fixed
coordinate space. The open-box subtype is finally mapped to an ambient open
parameter set.

The original completion uses the literal deterministic history furnished by
`original_has_recurrence`, whose seed is exactly the original `(K,v)`. The
exponential of its limiting anchored log profile is strictly positive. The
frozen `R1_original` theorem gives the actual original matrix limit and both
margins, with no change to the targets or their common positive total.

`rank_two_original_convergence_radius` supplies a qualitative positive radius
in the fixed finite-coordinate norm. The final
`compact_rank_two_uniform_original_neighborhood` supplies one positive distance
threshold about any supplied compact family of positive rank-two equal-total
data. Its compact-family and rank hypotheses concern the source family, while
the nearby matrices may have full rank. No numerical radius, rate, interval
certificate or full-rank-three universal convergence assertion is made.

The bounded-locus Frobenius and smallest-singular-value specializations in
Section 7 of the [analytic proof](PROOF.md) remain separate analytic corollaries.
This formal package does not identify its qualitative radius with a computed
interval-cover radius or with a particular diagonal perturbation. The generic
finite-power helper included in the dependency closure is proved under explicit
contraction hypotheses; no production arithmetic checker has been silently bound
to it.

All earlier rank-two, two-row and abstract-continuation source bytes remain
unchanged. The canonical driver and source manifest identify the complete
required dependency closure. Incremental elaboration is separate from the two
fresh-cache canonical rebuilds and independent full-source reviews.
