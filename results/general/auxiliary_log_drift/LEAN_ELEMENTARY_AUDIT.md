# Full semantic verification of the elementary original-auxiliary KL and cycle-product layer

Agent3, **2026-11-16 11:47:14 UTC**. All four new modules compiled with only `propext`, `Classical.choice`, `Quot.sound`. The full15-module canonical closure also passed in an initially empty isolated object cache, final top **2026-11-16 11:44:28.499145 UTC**, exit0, with all17 frozen files matched. [AGENT3_ELEMENTARY_REBUILD.json](../../../results/general/auxiliary_log_drift/AGENT3_ELEMENTARY_REBUILD.json) and uniquely named [cached axiom inspection](../../../results/general/auxiliary_log_drift/AGENT3_CACHED_AXIOMS.json) record the actual checks. Parent-independent rebuild and peer audits retain their separate records.

The [frozen manifest](../../../results/general/auxiliary_log_drift/LEAN_ELEMENTARY_SOURCE_MANIFEST.json) has SHA256 `96e0765c0a4ed292aa26f7b2537a1cb9a8a4f91432a55c7bda1249fb9b3be480`. Replay exactly:

```sh
bash code/general/auxiliary_log_drift/check_elementary_lean.sh
```

The [driver](../../../code/general/auxiliary_log_drift/check_elementary_lean.sh) rebuilds all15 local modules in dependency order, one Lean thread. Lean4.35.0/commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc and read-only mathlib56a005855ea17e0b0958f73ec801ae140b0a1679 are reused. No sorry, custom axiom, native-decide or numerical/interval oracle occurs in the proof chain.

## The exact original-step statement

[AuxiliaryLogGain.lean](../../../lean/general/auxiliary_log_drift/AuxiliaryLogGain.lean) defines

`G(c,v) = sum_j c_j log(v_j) / sum_j c_j`,
`h(X,r,v)_j = v_j * sum_i X_ij r_i/(Xv)_i`.

Here X and v are the ACTUAL original current matrix and literal unrenormalized previous auxiliary. The formal ratio identity proves h_j=c_j*vprev_j/vnext_j with vnext equal to the existing `colUpdate` definition. Summing h gives exactly sum r. Therefore `original_step_log_gain` is the exact identity

`G(vnext)-G(vprev) = KL(c || h)/(sum c)`.

No column-feasibility or balancing property of the current X is assumed, so this includes the initial update. With strictly positive equal-total marginals, the KL term is nonnegative. Its strict equality theorem proves G is unchanged iff the literal vnext equals vprev. This one-step equality does NOT alone assert that X is balanced or unchanged.

[OriginalAuxiliaryGain.lean](../../../lean/general/auxiliary_log_drift/OriginalAuxiliaryGain.lean) proves positivity of every actual matrix/auxiliary iterate from any positive finite X/v. It applies the exact identity at EVERY iteration of the original `bdrsStep`, including n=0, proves the literal weighted log mean is monotone, and gives the iff equality with consecutive literal auxiliaries. The auxiliary scalar is never normalized or discarded. Any implementation that rescales stored v changes this statistic and is outside the literal claim.

## Finite cycle identity and strict product

[CycleProduct.lean](../../../lean/general/auxiliary_log_drift/CycleProduct.lean) accepts arbitrary finite phase type T, a bijective next map, positive phase directions x, positive independent phase scalars lambda, positive actual K/r/c, and the EXACT actual equations

`S_K(x_t^2/x_prev) = lambda_t*x_next`.

It derives the exact finite identity

`sum_t KL(c || h_K(x_t^2/x_prev)) = (sum c) * log(product_t lambda_t)`.

The proof expands every logarithm with justified positive denominators and telescopes the next/previous phase sums by finite reindexing. With equal marginal totals the sum is nonnegative, so product lambda>=1.

If product lambda=1, every nonnegative entropy term is zero. Thus h=c at each input and the actual Sinkhorn output equals that input. Subtracting an arbitrary anchor's logarithm gives a real harmonic equation on the finite phase permutation. The completed finite sum-of-squares identity forces every relative log coordinate to agree across each next edge. The formal theorem concludes that every adjacent pair of directions is proportional by a positive scalar. Hence any genuinely moving projective edge forces the STRICT inequality product lambda>1. This step uses no local convergence theorem, scaling uniqueness, spectral assumption or compactness argument.

For a permutation with several cycles the premise means a moving projective edge in at least one component; no unsupported transitivity assumption is inserted. For the usual cyclic p-profile, [PeriodicCycleProduct.lean](../../../lean/general/auxiliary_log_drift/PeriodicCycleProduct.lean) supplies the `Fin p` wrappers for every p>0. It proves that finRotate previous/next are exactly t-1/t+1, preserving the production recurrence convention. An anchored profile needs only one unequal adjacent pair to supply strictness. The p=1 moving premise is impossible, as expected.

Euler's exact mass identity also removes the phase scalar variables. The final `periodic_orbit_data_product_gt_one` concludes

`product_t ((sum_j c_j*x_tj^2/(x_prev,j*x_next,j)) / sum_i r_i) > 1`

for the same normalized moving ACTUAL cycle equations. Thus all positive numerator/denominator conventions bind exactly to the actual phase map. The formal theorem does not certify any separate solver's polynomial denominator clearing or claim a new excluded profile merely from this necessary identity.

## Coverage and explicit gaps

This completes the requested elementary KL identity/nonnegativity/equality and strict cycle-product condition, with both actual-original and finite-period interfaces. It applies to arbitrary finite nonempty positive row/column types and arbitrary positive equal-total marginal masses, without rank, covariance, uniformity, reachability or abstract potential premises.

The full analytic [PROOF.md](../../../proofs/general/auxiliary_log_drift/PROOF.md) also contains stronger bounded-G iff matrix convergence and exponential literal-coordinate growth along every bad trajectory. Those depend on projective compactness and the separately audited nonlinear local-attraction theorem; they are NOT formalized by these four modules. The explicit literal per-cycle formula v_(t+p)=Lambda*v_t and the compact7 quantitative Lambda>2^22 corollary also remain outside these explicit theorem tops. Existing generic positive-cycle original realization remains separately formal; no new cycle existence is claimed here.

Metadata: general finite positive matrix shapes, arbitrary positive period, all positive parameter values; no solver/version, SMT variables/assertions0, no interval precision or numerical experiment. All new reasoning is exact symbolic Lean real/finite-sum algebra. Full analytic review [AGENT3_AUDIT.md](../../../results/general/auxiliary_log_drift/AGENT3_AUDIT.md) separates the elementary and stronger layers. New implementation cuts require their own exact encoder association and do not follow from compilation alone.

ROOT_ELEMENTARY_RECORD: parent-independent complete15-module cold replay **PASS**, **2026-11-16T11:49:24.871277+00:00–2026-11-16T11:50:23.969248+00:00**, all17 frozen hashes matched96e0765c. Its private object cache and uniquely named root stdout log are separate from the Agent3 replay. [ROOT_ELEMENTARY_REBUILD.json](../../../results/general/auxiliary_log_drift/ROOT_ELEMENTARY_REBUILD.json) records exact coverage. Both peer full semantic/hash audits also pass.

SCALAR_EXTENSION_LINK: see the separately frozen/rebuilt [scalar layer](../../../proofs/general/auxiliary_log_drift/SCALAR_VERIFICATION.md) for the literal p-step multiplier and exact powers. Four core tops remain unchanged; quantitative7 and nonlinear all-bad drift scopes stay separate.
