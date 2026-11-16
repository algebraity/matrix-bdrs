# Agent4 semantic audit of the formal periodic-profile hybrid cuts

**PASS**, full two-new-source and 26-file closure audit, 2026-11-16 UTC.
The [frozen check](AGENT4_LEAN_FROZEN_CHECK.json) pins manifest
9c352e410f98fc1e3da7c213a04d373c5dcd041a94c5a4e4a2d312a9f13d3f1d.
All twenty inherited Lean modules match the independently reviewed
hybrid/projective-realization closures. Both anchor manifests and the
22-module canonical script also match. No duplicate compiler was run.

I read all of `HybridProfiles.lean` and `HybridPolynomialCuts.lean`, plus
the called original-realization and recurrence reconstruction statements.
The arbitrary exact positive recurrence uses the frozen hybrid path
contraction, image/extrapolation boxes and inertial convergence proof.
It proves convergence of the ACTUAL original matrix sequence from
`seed K Q`, with positive factors and both equal-total marginals. It
requires no unit first or second state and no all-time input-box premise.

For arbitrary positive phase representatives and positive phase gauges,
the deterministic scalar lift Q starts at the SAME two representatives.
It obeys the exact unscaled recurrence and has the SAME original seed
as the projective profile. The earlier realization theorem supplies
nonconvergence of precisely this original sequence, while the lifted
hybrid convergence supplies its limit. The contradiction therefore
handles off-slice profiles and repeated current phase values correctly;
it does not apply an all-start theorem to a different input or start.
Only a positive period, projective periodicity and at least two distinct
projective values are needed. No permutation or rank is assumed.

The min-product equivalence has all four products and nonnegative
factor hypotheses. The positive denominator g+1 is tracked when clearing
it, and the final four comparisons are NONSTRICT. The row and column
weight sums are proved at most one from actual valid ratio bounds,
so their complements meet the nonnegative premises. The final theorem
is valid for arbitrary finite positive shapes, equal total masses and
ANY certified ratio/global bounds; exact maxima specialize it but are
not assumed without proof.

This closure proves the general periodic-profile rate necessity and its
four polynomial consequences. It does NOT yet bind a canonical3x3
normalization, the emitter's exact-max witnesses, a finite cyclic-index
extension, structural column/row guards or a particular SMT query.
Those new literal clients remain separately reviewed/compiled tasks.
No solver SAT, checked UNSAT, global3x3 convergence or new witness is
asserted by this formal source audit. The parent owns the independent
fresh-dependency rebuild and its receipt.
