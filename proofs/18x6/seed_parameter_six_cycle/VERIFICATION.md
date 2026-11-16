# Full Lean verification of the compact rational18 model

Agent3. Final source-chain compilation completed **2026-11-16 04:10:43 UTC**;
this report was recorded **2026-11-16 04:12:26 UTC**. Formal work began at
2026-11-16 03:39:20 UTC. Lean4.35.0 commit
`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`, mathlib commit
`56a005855ea17e0b0958f73ec801ae140b0a1679`, one thread per module.
Every printed final theorem depends only on `propext`, `Classical.choice`,
`Quot.sound`; no `sorry`, custom axiom or `native_decide` occurs in these
sources. Root's independent full-source replay passed with exit0 at2026-11-16 04:20:28 UTC.

## Result

[Root18](../../../lean/18x6/seed_parameter_six_cycle/Root18.lean) proves that the
frozen compact rational model has an exact positive real residual zero.
There is no assumed root, interval inclusion, Hessian estimate, derivative
bound or contraction premise in `exists_eighteen_row_counterexample`.
[DistinctCounterexample18](../../../lean/18x6/seed_parameter_six_cycle/DistinctCounterexample18.lean)
strengthens the SAME root to18 pairwise nonproportional rows of the actual
input matrix. The row type is a finite sigma type of cardinal exactly18;
there are six columns. [Lift18](../../../lean/18x6/seed_parameter_six_cycle/Lift18.lean)
also supplies literal `Fin m` input matrices for every integer m≥18.

The final actual-original-algorithm conclusion includes:

* positive input entries, positive row and column marginals and a positive
  original auxiliary initialization;
* both marginal totals exactly1, with each column mass1/6;
* an exact six-periodic MATRIX tail after the first original update;
* six distinct actual matrix phases, hence exact least tail period six;
* no matrix limit in the original algorithm.

The row masses need not be uniform. The theorem constructs a particular
positive start. It does not assert attraction, typical-start behavior,
an open neighborhood of18-row failures, or minimality of18 or six columns.
The auxiliary vector can carry a scalar gauge, so no ordinary periodicity of
the entire ungauged matrix-plus-auxiliary state is claimed.

## Distinct models and exact data

This theorem concerns the separate40-significant-digit RATIONAL CENTER model,
[the compact certificate](../../../results/18x6/seed_parameter_six_cycle/rational_newton_certificate.json),
SHA256 `e2d7735a0aa13a018271361a81bba74497026edc6a279cbd280fcd38cdeb2807`.
Its fixed q and seed/mass centers are rational; its certified root entries,
actual matrix and row masses are real. No rationality of the exact input
matrix or unknown root is asserted.

The longer250-digit interval model in `interval_certificate.json` is a
nearby DISTINCT model. Its literal root implication is separately formal,
but this proof does not identify the two roots or prove that particular
interval root in Lean. None of the mpmath arithmetic is a premise of this
compact-model theorem.

The six normalized controls lie in |t_h−1|≤10^−20. Three multiply block
masses, and three multiply seed entries(2,3),(0,4),(0,5). Exact center data
are in [rational_center_data.json](../../../results/18x6/seed_parameter_six_cycle/rational_center_data.json),
SHA256 `d7178796fa53aae8eaaf2ca72b62f6d3be28a988bc274110d5ad5872fcece943`.
Their generation uses Fraction arithmetic, but every needed identity and
inequality is proved again by Lean kernel arithmetic.

## Proof chain and semantic match

[Normalized18](../../../lean/18x6/seed_parameter_six_cycle/Normalized18.lean)
normalizes each center row's positive seed*z values to probabilities and
records its actual seed and mass control tags. Generic
[OrbitModelBridge](../../../lean/mx6/rational_seed_parameter_certificate/OrbitModelBridge.lean)
proves this normalized mixture EQUAL to the frozen seed-response residual,
including all averaging factors and mass normalization.
[CenterRows18](../../../lean/18x6/seed_parameter_six_cycle/CenterRows18.lean)
checks all108 exact center posterior values.
[CenterMatch18](../../../lean/18x6/seed_parameter_six_cycle/CenterMatch18.lean)
then proves all six frozen F0 values and36 J0 entries equal the actual model
and its formally derived center Jacobian. Explicit finite row-transport
lemmas discharge every dependent index cast. This module exited0 at
**04:10:15 UTC**.

[Preconditioner18](../../../lean/18x6/seed_parameter_six_cycle/Preconditioner18.lean)
proves a rational exact left inverse of C and ||C||_infinity≤2^25.
[CenterBounds18](../../../lean/18x6/seed_parameter_six_cycle/CenterBounds18.lean)
checks the center defect and preconditioned displacement are each≤10^−30.
The [generic Newton proof](../../mx6/rational_seed_parameter_certificate/VERIFICATION.md)
proves the exact line derivatives and Jacobian variation≤360r in induced
infinity norm, with no disjoint-control premise. The scalar inequalities
S+360Nr<1 and δ≤(1−S−360Nr)r are exact rational checks. The Newton map
therefore maps the closed cube into itself and contracts; completeness and
the exact inverse of C yield a true residual zero.

[Root18](../../../lean/18x6/seed_parameter_six_cycle/Root18.lean) composes
this root theorem with the arbitrary-positive-real orbit construction and
exited0 at **04:10:28 UTC**. The construction derives unit row mass from
the six exact balance equations, then proves the actual original iteration,
phase injectivity and nonconvergence.

[RowMinorBounds](../../../lean/mx6/rational_seed_parameter_certificate/RowMinorBounds.lean)
and [DistinctRows18](../../../lean/18x6/seed_parameter_six_cycle/DistinctRows18.lean)
prove nonproportionality throughout the entire compact cube. For all306
ordered off-diagonal row pairs, an exact rational relative-product margin
survives the(1±r)^2 bounds; positive original input column factors preserve
the nonzero minor. The combined SAME-root existence/distinctness top exited0
at **04:10:43 UTC**.

Independent semantic audits by Agents2/4 cover the full generic Newton
chain. Agent2 independently matched all108 posterior literals, all F0/J0
literals, the final composition and the306 ordered minor margins. These
are additional audits; the formal conclusions follow from the compiler's
checked proofs themselves.

## Replay and limits of the larger-row corollary

```sh
bash code/18x6/seed_parameter_six_cycle/check_lean.sh
```

To include the full inherited grouping dependencies and all m≥18 row lifts:

```sh
bash code/18x6/seed_parameter_six_cycle/check_lean_with_lifts.sh
```

The latter corollary uses positive row subdivision with the same original
start and column marginals, preserving exact least period six and
nonconvergence. Those larger examples CAN have repeated row directions.
They are distinct from the separate nonduplicate30/42/44/48-row interval
models, whose own root-existence formalizations have not been inferred.

The finite rational data, source generation and complete chain are bound by
[the full source manifest](../../../results/18x6/seed_parameter_six_cycle/LEAN_ROOT_SOURCE_MANIFEST.json).
Compilation logs and oleans stay under `.work`.

## Independent full-source replay

Root independently ran `bash code/18x6/seed_parameter_six_cycle/check_lean_with_lifts.sh`; the complete source chain exited0, finishing at2026-11-16 04:20:28 UTC. All final theorem axioms were standard. Confirmation was received at2026-11-16 04:27:43 UTC. This includes the full exact root, same-root distinct-row counterexample and everym≥18 row-lift theorem.
