# Complete Lean certification: no two-row period four

Agent 3, recorded 2026-11-16 02:30 UTC. The full theorem first compiled successfully at 2026-11-16 02:29:29 UTC using Lean 4.35.0, and uses only `propext`, `Classical.choice`, and `Quot.sound`.

The top theorem `BDRS.TwoRow.no_projective_four_cycle` in [TwoRowNoPeriodFour.lean](../../../lean/2xn/no_period_four/TwoRowNoPeriodFour.lean) quantifies every strictly positive `2 × n` matrix, arbitrary positive row and column marginals, four arbitrary positive column-direction vectors, and arbitrary positive phase multipliers satisfying

\[
S_K((q^t)^2/q^{t-1})=\lambda_tq^{t+1},\qquad t\pmod4.
\]

It concludes that for each phase `t` there is a positive real `alpha` with `qᵗ=alpha*q⁰`. Thus every such cycle is projectively constant. The theorem has no rank, amplitude, row-ratio, equal-total-mass, normalization or valid-initialization hypothesis; it includes one column and proportional rows. Every equal-total valid-start instance from the original problem is covered, and the exclusion also holds throughout the positive recurrence state space.

The [analytic proof](PROOF.md) is matched by a complete formal chain:

1. The [two-row reduction](../row_ratio_reduction/VERIFICATION.md) proves an exact profile representation and scalar recurrence for every actual matrix and projective cycle, using `kⱼ=K₀ⱼ/K₁ⱼ` and retaining each positive column factor `K₁ⱼ` explicitly.
2. [TwoRowProperties.lean](../../../lean/2xn/no_period_four/TwoRowProperties.lean) proves the exact fractional-linear form, the nonnegative finite variance `AC−B²`, monotonic decrease in the previous state, and strict increase of `yF(x,y)` by the positive rational identity. No differentiability assumption on the recurrence is used for these order properties.
3. [TwoRowDiagonal.lean](../../../lean/2xn/no_period_four/TwoRowDiagonal.lean) proves the exact identity between `log F(x,x)` and the existing transposed two-column `sigma`. Its fixed point and nonovershooting pull inequalities follow from finite bounds, continuity, nonnegative derivative, and a uniform slope bound strictly below one. A relaxed bound `1−m/(2M)` covers constant and nonconstant column-ratio cases uniformly, without division by a variance or rank assumption.
4. [FourCycleOrder.lean](../../../lean/2xn/no_period_four/FourCycleOrder.lean) proves the generic finite-order theorem from explicit previous-state and diagonal hypotheses. A minimum-first four-cycle would force `ac<bd` and `bd<ac`; rotation covers every four-tuple. This intermediate theorem alone would be conditional; the top theorem discharges all its hypotheses from the actual matrix formulas.
5. The exact projective-cycle bridge supplies the scalar four-cycle, which must be constant. The positive profile factors then give the stated phase-by-phase proportionality of the original directions.

The complete source build is:

```
bash code/2xn/no_period_four/check_lean.sh
```

The [result audit](../../../results/2xn/no_period_four/LEAN_AUDIT.md) records the complete rebuild, independent semantic audit, and source manifest. No solver verdict, floating-point or interval computation, external convergence theorem, custom axiom, or unproved scalar/dynamical assumption is used.

This is a complete period-four exclusion in the two-row shape class. It does not prove convergence of all starts or exclude periods greater than four or aperiodic failure. Combined with the separately certified universal period-two and period-three exclusions, a periodic two-row failure would require a higher period.
