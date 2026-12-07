# Lean verification of the attracting lifts, their persistence, and Theorem A

This note explains how the formal statements match Lemma 4.5, Lemma 4.6, Corollary 4.7 and
Theorem A of the paper. The modules are:

- the four shape-independent modules in this directory: [AttractingState.lean](AttractingState.lean), [AttractingRegularity.lean](AttractingRegularity.lean), [AttractingPersistence.lean](AttractingPersistence.lean) and [AttractingLifts.lean](AttractingLifts.lean);
- two modules for the 4×3 example: [ReducedFourThreeAttracting.lean](../../4x3/reduced_cross_ratio_twenty_two_cycle/ReducedFourThreeAttracting.lean) and [ReducedFourThreeTheoremA.lean](../../4x3/reduced_cross_ratio_twenty_two_cycle/ReducedFourThreeTheoremA.lean);
- one module for the 3×4 example: [A34Lift.lean](../../3x4/attracting_period_ten_forty_cycle/A34Lift.lean) (see the section *The 3×4 example* below).

All main theorems depend only on the axioms `propext`, `Classical.choice` and `Quot.sound`. No module uses `sorry`, `admit`, a new `axiom`, or `native_decide`.

| Paper | Lean |
| --- | --- |
| Definition 4.3 (attracting counterexample) | `BDRS.Attracting.IsAttractingCycle`, `BDRS.Attracting.IsAttractingCounterexample`; with pairwise distinct phases, `BDRS.Attracting.IsDistinctAttractingCounterexample` |
| Lemma 4.5 (cross-ratios of splits) | `row_split_crossRatio`, `column_split_crossRatio`, `row_split_crossRatio_surj`, `column_split_crossRatio_surj`, `row_split_crossRatioLE`, `column_split_crossRatioLE` (and the `LT` and `above` versions) |
| Lemma 4.6 (splits preserve attraction) | `BDRS.Attracting.row_split_attracting`, `BDRS.Attracting.column_split_attracting`, `BDRS.Attracting.attracting_counterexample_lift`, `BDRS.Attracting.attracting_counterexample_lift'`; distinct-phase versions `row_split_distinct_attracting`, `column_split_distinct_attracting`, `distinct_attracting_counterexample_lift` |
| Corollary 4.7 (open set of failing data) | `BDRS.Attracting.attracting_persistence_cycle`, `BDRS.Attracting.attracting_persistence`, `BDRS.Attracting.attracting_persistence_prob`; distinct-phase versions `attracting_persistence_distinct`, `attracting_persistence_distinct_prob` |
| Theorem 4.1 in the new predicate | `BDRS.ReducedFourThree.four_by_three_attracting` |
| Theorem A | `BDRS.ReducedFourThree.four_by_three_attracting_every_shape`, `BDRS.ReducedFourThree.theorem_A` |
| 3×4 example in the predicate, its lifts, open set for three rows | `BDRS.A34.three_by_four_attracting_counterexample`, `BDRS.A34.three_by_four_attracting_every_shape`, `BDRS.A34.three_by_four_theorem_A` |

## Data, states and the actual run

`Data I J = (I → J → ℝ) × (I → ℝ) × (J → ℝ) × (J → ℝ)` holds `θ = (M, r, c, v)` with the product topology. The last entry `v` is the paper's starting vector `v⁻¹`, because the repository's `bdrsStep r c` acts on `(X, v)` and uses `v` as the previous column scaling, so the run is `(bdrsStep r c)^[n] (M, v)`. `posData` is the open set of positive data. `probData = posData ∩ {Σ r = 1, Σ c = 1}` is the paper's `𝒟_{m,n}`.

[AttractingState.lean](AttractingState.lean) defines the following.

- `meanZero` is `P₀`.
- `logSinkhorn M r c y = log S(e^y)` is `N`, with `S` the repository's `sinkhorn`.
- `stateMap M r c (a, b) = (P₀ b, P₀ N(2b - a))`. On the space `W` of pairs of mean-zero vectors this is the paper's `G`, because `P₀ b = b` there. It is defined on all pairs and is unchanged when constants are added (`stateMap_meanZero`).
- `phase M r c (a, b) = scaledOutput M r c (exp(2b - a))`, where `scaledOutput M r c z = diag(r/(Mz)) M diag(S z)` is the paper's `Φ(z)`.
- `runState M r c v n` is read directly from the actual BDRS state `(X, w) = (bdrsStep r c)^[n] (M, v)`: it is `(P₀(ℓ - log w), P₀ ℓ)`, where `ℓ_j` is the row average of `log(X_ij / M_ij)`. This is `(P₀ log q^{n-1}, P₀ log q^n)`, the paper's `s^n`.

The theorems linking these to `bdrsStep` are:

- `runState_succ`: `runState (n+1) = stateMap (runState n)`;
- `runState_zero`: `runState 0 = (P₀(-log v), 0)`;
- `matrix_eq_phase`: `((bdrsStep r c)^[n+1] (M, v)).1 = phase M r c (runState n)`, which is the paper's `X^{k+1} = Φ(z^k)`.

They are proved from the existing projective reduction (`R3_orbit`, `recurrence_relation`).

## Definition 4.3: the attracting predicate

`IsAttractingCycle p q M r c v s` has four fields.

1. **`periodic`**: `(stateMap M r c)^[p] s = s`. This is requirement (a).
2. **`rate`**: there are `D` with `HasFDerivAt ((stateMap M r c)^[p]) D s` and a constant `C` with `‖D^k‖ ≤ C q^k` for every `k`. This is requirement (b). By Gelfand's formula, the bound implies that the complex spectral radius of `D` is at most `q`. Since `q < 1`, every multiplier has modulus at most `q < 1`. Conversely, if the spectral radius is less than some `q < 1` (in particular, if every multiplier has modulus less than 1 and `q` is chosen between the largest modulus and 1), the bound holds with some `C`. So the field is equivalent to "all multipliers have modulus less than 1", with `q` recording a quantitative rate. The derivative is taken on all of `(J → ℝ)²`, not only on `W`. The constant directions are mapped to 0 by `D`, so the spectrum on the whole space is the spectrum on `W` together with 0.
3. **`run_tendsto`**: there is `k₀` with `runState (k₀ + p j) → s` as `j → ∞`, for the run read from `bdrsStep`. This is requirement (c).
4. **`phases_ne`**: there are `a, b < p` with `phase M r c ((stateMap M r c)^[a] s) ≠ phase M r c ((stateMap M r c)^[b] s)`, i.e. the `p` phases of one period are not all equal. This is a weakening of requirement (d) of the paper, which asks for `p` pairwise distinct phases. The weaker field is all that the lifts, persistence and nonconvergence use (see below), and it holds for examples such as the 3×4 cycle whose least period is proved but whose `10^40` phases are not proved pairwise distinct.

The paper's requirement (d) is `PhasesInjective p M r c s`: `i ↦ phase M r c ((stateMap M r c)^[i] s)` is injective on `Fin p`. It implies `phases_ne` when `p ≥ 2` (`PhasesInjective.exists_ne`).

`IsAttractingCounterexample p q M r c v` adds the following to the existence of such an `s`:

- positivity of `M`, `r`, `c` and `v`;
- `Σ r = Σ c = 1`;
- `2 ≤ p`;
- `0 < q < 1`.

`IsDistinctAttractingCounterexample p q M r c v` is the same with `IsAttractingCycle p q M r c v s ∧ PhasesInjective p M r c s`, which is the paper's Definition 4.3 exactly (`IsDistinctAttractingCounterexample.toAttracting` forgets the injectivity).

Nonconvergence is not part of either predicate. It follows from them, and Corollary 4.7 proves it.

## Lemma 4.5: cross-ratios

The splits are the repository's general ones: `groupedMatrix N g (fun _ => 1)` with `splitMass g R` for rows, and `matrixLift g β M`, `marginalLift g β c` and `vectorLift g v` for columns. Here `g` is any surjective map and `β` are positive weights with fiber sums 1. The paper's "replace the last row or column by two halves" is a special case.

- `row_split_crossRatio` and `column_split_crossRatio` show that every cross-ratio of the split equals a cross-ratio of the original, at the image indices.
- `row_split_crossRatio_surj` and `column_split_crossRatio_surj` show that every cross-ratio of the original is a cross-ratio of the split.
- So the two matrices have the same set of cross-ratio values, and in particular the same largest cross-ratio, which is Lemma 4.5.
- The `LE`, `LT` and `above` lemmas give the bound transfers in the forms of requirement 1.
- `CrossRatioLT M R` is `∀ i l j h, M i j * M l h < R * (M i h * M l j)`. This is the upper half of the existing 4×3 predicate `CrossRatioBounds`, with the same index order.
- `HasCrossRatioAbove M R` is `∃ i l j h, R * (M i h * M l j) < M i j * M l h`. The 4×3 predicate's lower bound is the instance `(i, l, j, h) = (1, 3, 2, 0)`.

## Lemma 4.6: splits preserve attraction

Both cases are proved at the level of the cycle (`row_split_cycle`, `column_split_cycle`: an `IsAttractingCycle` of the original data gives one of the split data), together with `row_split_phasesInjective` and `column_split_phasesInjective` for the distinct-phase predicate.

**Rows (`row_split_attracting`).** The state map of the split data equals that of the original data (`row_split_stateMap`, by `sinkhorn_grouped` and `groupMass_splitMass`). The run states are equal, and the phases are mapped by the injective map `lift g r'` (`row_split_phase_eq`), so two different phases stay different and pairwise distinct phases stay pairwise distinct. So the same `s`, the same derivative and the same constants work, and the period and rate are unchanged.

**Columns (`column_split_attracting`).** Write `E = (P₀ ι) × (P₀ ι)`, where `ι` repeats entries along the fibers of `g` (`liftState`). The proof uses three facts:

- `stateMap' ∘ E = E ∘ stateMap` (`column_split_comm`);
- the lifted Sinkhorn output is constant on fibers (`sinkhorn_fiber`), so `stateMap' ∘ stateMap' = E ∘ H` for an explicit smooth `H` (`liftH`, `column_split_fac`);
- `H ∘ E = stateMap ∘ stateMap` (`column_split_HE`).

The abstract lemma `semiconj_rate` then shows that the derivative `D'` of `stateMap'^[p]` at `E s` satisfies `D'^{k+1} = E D^k Y X` for fixed linear maps `Y`, `X`. Hence `‖D'^k‖ ≤ C' q^k` holds with the **same rate `q`**. The new cycle point is `E s`, the run states are `E` applied to the old ones, and the phases are the images under the injective map `matrixLift g β`, which again preserves both `phases_ne` and `PhasesInjective`.

What is proved is that the rate bound carries over, so the largest multiplier modulus of the new cycle is at most `q` whenever the old one is. The paper's stronger statement, that the largest modulus is *equal*, is not formalized for column splits. For row splits it holds trivially, because the derivative is the same map. Theorem A only needs the bound.

`attracting_counterexample_lift` composes a row split and a column split, as in the existing `periodic_counterexample_lift`. It carries an attracting counterexample of shape `m × n`, together with `CrossRatioLT M R` and `HasCrossRatioAbove M R'`, to every shape `m' × n'` with `m ≤ m'` and `n ≤ n'`. Period, rate and both cross-ratio bounds are unchanged. `distinct_attracting_counterexample_lift` does the same for `IsDistinctAttractingCounterexample`, and `attracting_counterexample_lift'` is the version without cross-ratio bookkeeping.

## Corollary 4.7: persistence

The core theorem is `attracting_persistence_cycle`. It takes positive data `θ₀`, `2 ≤ p`, `0 < q < 1` and an `IsAttractingCycle` at a state `s₀`, and returns the open set and limits described below, a bijection `τ` of `Fin p` with `Y i θ₀ = phase θ₀ (stateMap^[τ i] s₀)`, and the fact that every inequality `Y a θ₀ ≠ Y b θ₀` persists on `U`. Two corollaries are derived from it.

`attracting_persistence` takes `θ₀` with `IsAttractingCounterexample p q θ₀`. It gives the following.

- An open set `U` of `Data`, containing `θ₀`, with `U ⊆ posData`. All of `M`, `r`, `c` and `v` vary, and `U` is not restricted to split data.
- Maps `Y : Fin p → Data → matrices`, continuous on `U`.
- For every `θ ∈ U`, four conclusions:
  - all entries of `Y i θ` are positive;
  - the `Y i θ` are not all equal (`∃ a b, Y a θ ≠ Y b θ`);
  - the actual BDRS matrices satisfy `((bdrsStep θ.r θ.c)^[p j + i] (θ.M, θ.v)).1 → Y i θ` as `j → ∞`, for every `i < p`;
  - they do not converge.

`attracting_persistence_distinct` takes `IsDistinctAttractingCounterexample p q θ₀` and concludes in addition that `i ↦ Y i θ` is injective for every `θ ∈ U`: the limits at `θ₀` are the pairwise distinct cycle phases listed through `τ`, and distinctness persists.

`attracting_persistence_prob` and `attracting_persistence_distinct_prob` state the same with `U ∩ probData`, which is open in `𝒟_{m,n}` and contains `θ₀`.

The proof (in [AttractingRegularity.lean](AttractingRegularity.lean) and [AttractingPersistence.lean](AttractingPersistence.lean)) has six steps.

1. The state map and its iterates are jointly `C¹` in data and state on `posData × (J → ℝ)²`. So the partial derivative in the state is jointly continuous.
2. Choose `k ≥ 1` with `C q^k < 1`. Then `T_θ = (stateMap_θ)^[pk]` has derivative of norm less than 1 at `s`.
3. By continuity, all `T_θ` with `θ` near `θ₀` are contractions of one closed ball. The fixed point `s(θ)` is obtained from the Banach fixed point theorem. It is continuous in `θ`, and has period `p` by uniqueness.
4. The run enters the ball by continuity of `θ ↦ runState θ k₁`.
5. Convergence along multiples of `pk` extends to multiples of `p` by combining residue classes.
6. The limit matrices are `Y_i(θ) = phase θ (stateMap_θ^[i'] s(θ))` for the appropriate shift `i' = τ i`. An inequality between two limits is an open condition, so the pair of different phases at `θ₀` (or all pairs, for distinct phases) stays different, and two different limits rule out convergence.

The paper instead chooses an adapted norm. Using a power `k` gives the same conclusion.

## Theorem A

`four_by_three_attracting` proves that the 4×3 data are an attracting counterexample of period 22 with rate `q = 8901/10000`, with every cross-ratio below `2^158` and some cross-ratio above `2^157`. The 4×3 data are `inputMatrix u = K diag(w)`, `r`, `c` and `auxiliaryStart u`, taken from the shooting root of `exists_shooting_root`. The proof transfers the certified bound `‖chart⁻¹ A chart‖ ≤ 8901/10000` (`return_chart_bound`, the bound behind `attracting_twenty_two_cycle`) in four steps.

1. The map `toLog (cur, prev) = (P₀(log prev - log w), P₀(log cur - log w))` conjugates `positiveStateStep K r c 2` to `stateMap M r c` (`toLog_conj`).
2. With `ψ = toLog ∘ scaledState 0`, near the cycle point `stateMap^[22] ∘ ψ = ψ ∘ relativePrefix 22`, by the existing `physicalPrefix`.
3. The explicit smooth map `chi` satisfies `ψ ∘ chi = P₀ × P₀` and `chi(s*) = x*`. Together with `stateMap^[22] ∘ (P₀ × P₀) = stateMap^[22]`, this gives `D^k = Dψ A^k Dχ` for `k ≥ 1`, where `A` is the derivative of the return map in the original coordinates.
4. `A^k = chart (chart⁻¹ A chart)^k chart⁻¹` then gives `‖D^k‖ ≤ C (8901/10000)^k`.

The run starts on the cycle (`runState 0 = s*`), so `k₀ = 0`. `four_by_three_attracting` proves the stronger `IsDistinctAttractingCounterexample`: the distinct phases are the distinct matrices `X^1, …, X^22` of `four_by_three_period_twenty_two_realization`. Since `8901/10000 < 0.891`, every multiplier has modulus at most `0.8901`. This is at least as strong as the `0.891` spectral radius bound of `attracting_twenty_two_cycle`.

`four_by_three_attracting_every_shape` applies `distinct_attracting_counterexample_lift`. For every `m ≥ 4` and `n ≥ 3` it gives data of shape `m × n` that form an attracting counterexample of period 22 with rate `8901/10000`, with every cross-ratio below `2^158` and some above `2^157`.

`theorem_A` applies `attracting_persistence_distinct_prob` to these data and intersects with the open set `{θ | CrossRatioLT θ.M (2^158)}`. For every `m ≥ 4` and `n ≥ 3`, it gives an open `U` with `U ∩ 𝒟_{m,n}` nonempty, and maps `Y_0, …, Y_21` continuous on `U ∩ 𝒟_{m,n}`. For every `θ ∈ U ∩ 𝒟_{m,n}`:

- every cross-ratio of `M` is below `2^158`;
- the `Y_i(θ)` are positive and pairwise distinct;
- `X^{22j+i} → Y_i(θ)`;
- the BDRS matrices do not converge.

As the paper says, positive measure follows from openness and is not formalized.

## The 3×4 example

[A34Lift.lean](../../3x4/attracting_period_ten_forty_cycle/A34Lift.lean) moves the attraction proved by `BDRS.A34.three_by_four_attracting_cycle` (for the return map `Ret` of the reduced row state in the chart `chartR`) into `IsAttractingCounterexample`. The data are `M = K diag(w)`, `rR`, `cR` and `v = w / w_prev`, where `(w, w_prev) = sOf (chartR us)` is the normalized column state of the certified fixed point `us`: the same input as in the 3×4 main theorem.

The reduced state has 4 coordinates and the normalized log state 6, so the 4×3 right inverse `chi` has no analogue. The proof instead uses:

1. `psiS w σ = (P₀(log q(x - v) - log w), P₀(log q(x) - log w))`, with `x = xOf σ`, `v = vOf σ`, `q = qcol`. It conjugates `stepR` to `stateMap` (`psiS_conj`, from `step_conj` and `toLogS_conj`) and is injective (`psiS_injective`, from `sOf_injective`).
2. With three rows the log Sinkhorn map is `lcol w ∘ rhoS w` (`logSinkhorn_Mw`): every column factor is `q(x)` for row potentials `x`. Hence two steps of `stateMap` land in the image of `psiS`, `stateMap² = psiS ∘ HS` for an explicit smooth `HS` (`psiS_HS`), and `stateMap^p = psiS ∘ G` with `G = (HS ∘ psiS)^[p/2 - 1] ∘ HS` (`p = 10^40` is even). Injectivity gives `G(s₀) = σ₀`.
3. With `D`, `B`, `Y` the derivatives of `stateMap^p`, `psiS`, `G` at the cycle and `A` that of `stepR^[p] = chartR ∘ Ret ∘ unchartR` at `σ₀`, one has `D = B Y` and `D B = B A`, so `D^(k+1) = B A^k Y`.
4. `A^k = chartL (mvL J)^k unchartL`, `J^k = A_R (A_R⁻¹ J A_R)^k A_R⁻¹`, and the certified Euclidean bound `‖(A_R⁻¹ J A_R)^k x‖₂ ≤ θ^k ‖x‖₂` give `‖D^k‖ ≤ C θ^k` with the same `θ = fmb + feb = 1 - 1.39·10⁻³⁵`. The sup norm and the Euclidean norm on `ℝ⁴` differ by at most a factor 2 (`norm_le_eN`, `eN_le_two_norm`).

The run starts on the cycle (`runState 0 = psiS w σ₀`), so `k₀ = 0`. The phases are not all equal because otherwise `X^{n+1} = phase (stateMap^[n mod p] s₀)` would be constant, contradicting the nonconvergence in the main theorem. The `10^40` phases are not proved pairwise distinct, so the 3×4 data satisfy `IsAttractingCounterexample` but are not claimed to satisfy `IsDistinctAttractingCounterexample`.

`three_by_four_attracting_every_shape` applies `attracting_counterexample_lift'`: for every `m ≥ 3` and `n ≥ 4` there are data of shape `m × n` forming an attracting counterexample of period `10^40` with rate `θ`. `three_by_four_theorem_A` applies `attracting_persistence_prob`: for every `m ≥ 3` and `n ≥ 4` there is an open `U` with `U ∩ 𝒟_{m,n}` nonempty and maps `Y_i`, continuous on `U ∩ 𝒟_{m,n}`, such that for every `θ ∈ U ∩ 𝒟_{m,n}` the `Y_i(θ)` are positive and not all equal, `X^{pj+i} → Y_i(θ)`, and the BDRS matrices do not converge. No cross-ratio bound is stated: the 3×4 matrix has cross-ratios of order `e^(10^44)`.

## Checking

From the repository root,

    bash code/mxn/attracting_lifts/check_lean.sh

builds the generic modules and the 4×3 chain with the 4×3 check script, then compiles the six modules above one at a time and prints the axioms of every main theorem.

    bash code/3x4/attracting_period_ten_forty_cycle/check_lift_lean.sh

runs that script, then the 3×4 check script (data regeneration and the 3×4 development), into one build directory, and finally compiles `A34Lift.lean` and prints the axioms of its three main theorems.

## Run record

The record below is for the version of 2026-12-04, before `phases_distinct` was weakened to `phases_ne` and `A34Lift.lean` was added (2026-12-07). The 2026-12-07 version has not yet been rebuilt by a second agent; Claude's own runs are recorded in `results/general/provenance/CLAUDE_3X4_ATTRACTING_20261206.md`.

On 2026-12-04, a separate agent that did not write the proof rebuilt everything from an empty build directory with `check_lean.sh`, using Lean 4.35.0 and the repository's Mathlib project, one Lean process at a time.

- **Run:** 18:19:07–18:37:36 UTC, exit status 0, 109 modules, no errors.
- **4×3 stage:** 1070 s of module time, peak 5.9 GB.
- **Six new modules:** 37.5 s, peak 3.8 GB.
- **Axioms:** all fifteen printed lines list exactly `propext`, `Classical.choice` and `Quot.sound`.
- **Imports:** none of the Taylor modules, which use `native_decide`, are among the imports of `ReducedFourThreeTheoremA`.
- **Statement audit:** the same agent checked the statements against the paper. Its points are reflected above: equality of the largest multiplier modulus is not formalized; the derivative is taken on the full space; the 4×3 run starts on the cycle; and the shape lift uses the repository's splits rather than repeated halving.

An earlier attempt by the same agent (18:00–18:18) compiled all 103 modules of the 4×3 stage. Its shell then stopped because the script was edited during the run to add the 60 GB limit, so that attempt is not the record.
