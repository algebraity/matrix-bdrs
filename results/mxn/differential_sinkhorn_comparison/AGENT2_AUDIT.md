# Agent2 full differential/output comparison audit

**PASS complete three-section proof and entire standalone checker.**
The derivative is the actual differential of the transposed Sinkhorn
map, so H_i=S_i(a)²/DS_i(a)[b] with every factor positive. The finite
negative-square Hessian proves concavity along all signed directions
on the positive cone; homogeneity or the direct positive-gap identity
then gives DS_i(a)[b]≥S_i(b). The resulting upper bound compares
OUTPUT extrapolation, separately from the earlier INPUT comparison.

The exact two finite square expansions have the correct denominator
powers and signs. Strict output comparison requires a nonconstant
image ratio (Kᵀb)/(Kᵀa), not merely a,b nonproportional at a
rank-deficient shape. For exactly two independent rows, injectivity
of Kᵀ justifies the stronger equivalent condition. The checker
explicitly includes a rank-deficient nonproportional pair with equal
image directions and zero gap.

Own exact rational/truncated-dual replay is recorded in
[AGENT2_EXACT_REPLAY.json](AGENT2_EXACT_REPLAY.json). All four
fixtures and nine row components pass both derivative identities,
both comparisons and the signed second derivatives. No solver,
compiler or new numerical trajectory was run. The proof gives no
normalized projective order, whole-trajectory comparison, energy
decrease or universal two-row convergence; its formal binding is
separate.
