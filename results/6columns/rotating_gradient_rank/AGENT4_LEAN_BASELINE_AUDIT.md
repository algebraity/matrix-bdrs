# Frozen rank and primitive Lean baselines

Agent4 source semantics reviewed **2026-11-16 07:54 UTC**; recorded
**2026-11-16 08:03 UTC**. Full source audit: **PASS**. All frozen file
hashes independently matched at 07:55:19.867541 UTC in
[AGENT4_BASELINE_MANIFEST_CHECK.json](AGENT4_BASELINE_MANIFEST_CHECK.json).
No duplicate compilation was launched; parent owns the fresh rebuild.

Parent's independent isolated rebuilds subsequently passed with every
frozen hash matching: rank at **08:03:08.600130 UTC** and primitive at
**08:03:16.680355 UTC**, as recorded in
[ROOT_RANK_REBUILD.json](ROOT_RANK_REBUILD.json) and
[ROOT_PRIMITIVE_REBUILD.json](ROOT_PRIMITIVE_REBUILD.json). Their recorded
entry points and scopes match the source review below.

The rank manifest SHA256 is
`bf291ec0d41ff61dd5480e05f83c008d2a96a727de47854399bb6644df2ea649`
(7 files, 5 Lean modules). The primitive manifest SHA256 is
`7fac10dd72a0c335a97adcbdc4e3a49f6df0a90bd1190b59924d73ccf9f473ed`
(8 files, 6 Lean modules).

[GradientRank6.lean](../../../lean/6columns/rotating_gradient_rank/GradientRank6.lean)
proves the exact gradient factorization and rank C<=rank K<=row count.
The invertible positive column-mass and phase-gauge diagonal factors
are oriented correctly. Inputs are arbitrary positive inputs whose
outputs follow the rotating q profile; recurrence, kernel covariance,
c invariance and equality of marginal totals are not hidden premises.
This baseline does not establish the separate rank-at-least-three,
density, example-rank or twelve-row rank-six refinements.

[PrimitiveAlgebra6.lean](../../../lean/6columns/rotating_gradient_rank/PrimitiveAlgebra6.lean)
and [PrimitiveComponent6.lean](../../../lean/6columns/rotating_gradient_rank/PrimitiveComponent6.lean)
bind actual opposite phase equations under half-turn-invariant c,
with independent positive gauges. The pair identity, reciprocal
extrapolation convention and positive rational factor match the
analytic proof. All six index cases and both signed terms were read.
The proof gives the proper-contrast obstruction, then E^2+F^2>0 for a
full six-direction profile, plus the explicit reciprocal profile
(7,2,4,5,4,2) exclusion. No full-rank premise is needed.

The stronger opposite-order theorem and equality-of-antigradient
wrapper are distinct work. Their analytic validity does not enlarge
the semantic scope of these frozen baseline manifests.
