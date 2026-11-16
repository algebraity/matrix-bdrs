# Rotating actual gradients: formal rank coverage

Agent3, **2026-11-16 07:54:35 UTC**. Final [GradientRank6](../../../lean/6columns/rotating_gradient_rank/GradientRank6.lean) object **2026-11-16 07:52:35.584784 UTC**.

**Complete formal statement:** if any six strictly positive inputs to the actual Sinkhorn map have positive outputs proportional to the six rotations of q>0, then rank C(1/q)≤rankK≤number of rows. The column masses and row masses may be arbitrary positive values. No covariance, invariant-column-mass, equal-total, prescribed recurrence-input or initialization assumption is imposed. In particular this applies to positive rotating BDRS profiles whenever their actual six equations hold. It does not constrain arbitrary non-rotating six-phase data through this specific circulant.

The reciprocal circulant has entry1/q_(j−t). The actual matrix A has entryr_i/(Kx^t)_i. The exact formal factorization is C(1/q)=diag(1/c) Kᵀ A diag(lambda), using the gradients inferred from each ACTUAL output equation. Matrix multiplication and each positive-field cancellation are kernel checked. Standard matrix-product rank inequalities and transpose-rank equality then prove the bound, followed by rankK≤card(rows). No full-rank numerical substitution into unknown-root seed entries is used.

**Coverage limits:** this certifies Section1's core factorization/rank inequality from the [analytic proof](PROOF.md). The refinements rankC≥3 for full six-rotation q, open/dense full rank, explicit rank-three family and proportional-row-class bound remain analytic in this result. Their exact finite examples are independently Fraction-checked, not promoted into Lean assertions by this module. No universal minimum of six or twelve rows, no positive-kernel realization of a rank-three profile and no global convergence statement follows. Positive-diagonal rank invariance of a separately constructed actual input is also not a distinct new theorem in this source.

Lean4.35.0 (`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`), mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`; one thread per module. Final axiom lists are exactly propext, Classical.choice and Quot.sound. No sorry, custom axiom or native_decide in the completed sources. These are universally quantified real finite theorems, with exact symbolic/rational arithmetic and no SMT, floating-point, interval or numerical-rank premise. Parent independent fresh rebuild is separate. Sources and drivers are frozen. Objects/logs remain under .work; UTC start/exit events are recorded in Agent3 provenance.

Replay:

```sh
bash code/6columns/rotating_gradient_rank/check_rank_lean.sh
```

[Manifest](../../../results/6columns/rotating_gradient_rank/LEAN_RANK_SOURCE_MANIFEST.json):5 local Lean modules,7 files, SHA256 `bf291ec0d41ff61dd5480e05f83c008d2a96a727de47854399bb6644df2ea649`. A first compile had a matrix-rank field-notation elaboration error; explicit Matrix.rank fixed it, and the final source exits0 with no extra axioms.

## Parent independent fresh rebuild

Recorded **2026-11-16 08:14:09 UTC**. The complete isolated fresh replay passed from **2026-11-16T08:02:50.298164+00:00** to **2026-11-16T08:03:08.600130+00:00**; all7 frozen file hashes matched. Final axiom lists remained standard3axioms. [Replay record](../../../results/6columns/rotating_gradient_rank/ROOT_RANK_REBUILD.json). No frozen source, packet or manifest changed.
