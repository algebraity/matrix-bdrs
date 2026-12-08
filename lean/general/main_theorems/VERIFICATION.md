# Lean verification of Theorems A and B

This note explains how `BDRS.Main.theorem_A` ([TheoremA.lean](TheoremA.lean)) and `BDRS.Main.theorem_B` ([TheoremB.lean](TheoremB.lean)) match Theorems A and B of the paper (version of 2026-12-08). Both are short assemblies of theorems proved elsewhere in the repository; this note is about the statements.

## Common definitions

- `Data (Fin m) (Fin n)` holds `θ = (M, r, c, v)`: an `m × n` matrix, two marginals and a start (`BDRS.Attracting.Data`, [AttractingRegularity.lean](../../mxn/attracting_lifts/AttractingRegularity.lean)). The last entry `v` is the paper's starting vector `v⁻¹`, because the repository's `bdrsStep r c` acts on `(X, v)` and uses `v` as the previous column scaling (see [lean/mxn/attracting_lifts/VERIFICATION.md](../../mxn/attracting_lifts/VERIFICATION.md), section *Data, states and the actual run*).
- The BDRS iterates are `X^k = ((bdrsStep r c)^[k] (M, v)).1`, with `X^0 = M` (`BDRS.Cycle.bdrsStep`, [Dynamics.lean](../dynamics/Dynamics.lean)). This is the update `u^k = r/(X^k v^{k-1})`, `v^k = c/((X^k)^T u^k)`, `X^{k+1} = diag(u^k) X^k diag(v^k)` of Section 2 of the paper.
- `probData` is the paper's `𝒟_{m,n}`: `M`, `r`, `c` and `v` have positive entries and `Σ r = Σ c = 1`.

## Theorem A

The paper:

> Let `m ≥ 3` and `n ≥ 3` with `(m, n) ≠ (3, 3)`. There is a nonempty open subset `U ⊆ 𝒟_{m,n}` such that, for every element of `U`, the BDRS iterates `X^k` do not converge. In particular, the data for which BDRS fails to converge form a set of positive measure in `𝒟_{m,n}`.

Lean (`BDRS.Main.theorem_A`): for natural numbers `m, n` with `3 ≤ m`, `3 ≤ n` and `(m, n) ≠ (3, 3)` there is `U : Set (Data (Fin m) (Fin n))` with

1. `U ⊆ probData`;
2. `U = V ∩ probData` for some open set `V` of data, i.e. `U` is open in `𝒟_{m,n}` with its subspace topology;
3. `U` nonempty;
4. `Fails θ` for every `θ ∈ U`, where `Fails θ` says that `k ↦ X^k` has no limit in the space of `m × n` matrices;
5. for every row `i₀` and column `j₀`, `0 < volume (probChart i₀ j₀ ⁻¹' U)` and `0 < volume (probChart i₀ j₀ ⁻¹' {θ ∈ probData | Fails θ})`.

Items 1–4 are the first sentence. Item 5 is the second. `𝒟_{m,n}` lies in the affine subspace `{Σ r = 1, Σ c = 1}` of `Data`, and `probChart i₀ j₀` parametrizes that subspace affinely and bijectively by `(M, (r_i)_{i ≠ i₀}, (c_j)_{j ≠ j₀}, v)`, filling in `r_{i₀}` and `c_{j₀}` so that the sums are one (`BDRS.Attracting.probChart`, [AttractingSpectral.lean](../../mxn/attracting_lifts/AttractingSpectral.lean)). Lebesgue measure on the affine subspace is, up to a constant factor, the image of Lebesgue measure on these coordinates, so item 5 says that `U`, and the set of all data in `𝒟_{m,n}` on which BDRS fails, have positive Lebesgue measure in `𝒟_{m,n}`. Lean states it for every choice of `(i₀, j₀)`; the identification of the two measures up to a constant is standard and not formalized.

The proof splits into `m ≥ 4` and `m = 3, n ≥ 4`, as in the paper, and takes `U = V ∩ probData` from `BDRS.ReducedFourThree.theorem_A` (4×3 example) or `BDRS.A34.three_by_four_theorem_A` (3×4 example). Both give an open `V` with `V ∩ probData` nonempty, of positive measure in every chart, and with nonconvergence on it; the failure set contains `V ∩ probData`, so its measure is at least as large (`measure_mono`; no measurability is needed).

## Theorem B

The paper:

> Let `(M, r, c, v⁻¹) ∈ 𝒟_{m,n}`. If `m ≤ 2`, if `n ≤ 2`, or if the largest cross-ratio of `M` is at most `43`, then the BDRS iterates `X^k` converge to `diag(a) M diag(b)` for some vectors `a` and `b` with positive entries, and this limit has row sums `r` and column sums `c`.

Lean (`BDRS.Main.theorem_B`): for positive natural numbers `m, n` (`[NeZero m] [NeZero n]`; the paper defines `𝒟_{m,n}` for positive integers), and `M`, `r`, `c`, `v` with positive entries and `Σ r = Σ c = 1` (membership in `𝒟_{m,n}`), if `m ≤ 2 ∨ n ≤ 2 ∨ largestCrossRatio M ≤ 43`, then `ConvergesToScaling M r c v`: there are `a`, `b` with positive entries such that `X^k → (i, j) ↦ a_i M_ij b_j`, i.e. `diag(a) M diag(b)`, with `Σ_j a_i M_ij b_j = r_i` for every `i` and `Σ_i a_i M_ij b_j = c_j` for every `j`.

`largestCrossRatio M` is the maximum over all rows `i, l` and columns `j, h` of `M_ij M_lh / (M_ih M_lj)` (a `Finset.sup'`, `BDRS.Attracting.largestCrossRatio`), which is the paper's largest cross-ratio.

The proof is the paper's:

- `m = 2`: `BDRS.GlobalArc.original_two_row_converges` (Theorem 4.13);
- `n = 2`: `BDRS.TwoColumn.two_column_bdrs_converges` (Theorem 4.12);
- `m = 1` or `n = 1`: every cross-ratio is `1` (the two rows or the two columns coincide), so `BDRS.CR43.cross_ratio_43_bdrs_converges` (Theorem 4.14) applies;
- largest cross-ratio at most `43`: every cross-ratio is at most `43`, which is the hypothesis `M i j * M l h ≤ 43 * (M i h * M l j)` of `cross_ratio_43_bdrs_converges`.

The three convergence theorems assume only `Σ r = Σ c`, which follows from `Σ r = Σ c = 1`; they are stated for the same `bdrsStep`.

## Checking

From the repository root,

    bash code/general/main_theorems/check_lean.sh

builds, into one empty directory (`.work/lean/main_theorems/build` unless `BDRS_MAIN_BUILD` is set), everything the two theorems import:

1. the 4×3 chain, the attracting lifts, the 3×4 development and `A34Lift` (`code/3x4/attracting_period_ten_forty_cycle/check_lift_lean.sh`);
2. the cross-ratio-43 theorem with its 66 certificate modules (`code/general/cross_ratio_43_convergence/check_lean.sh`, at most `CR43_WORKERS` = 9 processes under a 20 GB watchdog, about 26 CPU-hours);
3. the import closures of `MatrixBridge` (m × 2) and `OriginalTwoRowConvergence` (2 × n), 73 modules, one at a time;
4. `TheoremA.lean` and `TheoremB.lean`.

It fails on any error, any `sorry`, and any axiom other than `propext`, `Classical.choice` and `Quot.sound` in stages 3 and 4. The stages run one after another; the peak memory is that of stage 1 (about 33 GB).

## Run record

RUNRECORD_MAIN
