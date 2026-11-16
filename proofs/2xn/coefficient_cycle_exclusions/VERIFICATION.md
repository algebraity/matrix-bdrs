# Formal coefficient rule and frozen period-six example

Agent 3, recorded 2026-11-16 02:38 UTC. The generic coefficient rule is fully certified in [ColumnEquations.lean](../../../lean/2xn/row_ratio_reduction/ColumnEquations.lean), with its exact actual two-row recurrence and projective-cycle necessity interface explained in the [reduction verification](../row_ratio_reduction/VERIFICATION.md).

The theorem `no_positive_column_mixture_of_coefficients` requires an exact monomial identity for the explicitly defined cleared separator, nonnegative coefficients with at least one positive, positive scalar states, and `y₀≤0`. It concludes that no positive finite column ratios and masses of any count realize the stated scalar recurrence. Column masses need not be normalized in the formal theorem. A proposed rational coefficient list must still be bound to the exact separator identity; a solver's SAT model for coefficient inequalities is not by itself a kernel proof.

[PeriodSixSeparator.lean](../../../lean/2xn/coefficient_cycle_exclusions/PeriodSixSeparator.lean) provides this complete binding for the frozen [period-six certificate](../../../results/2xn/coefficient_cycle_exclusions/period_six_example.json):

\[
x=(1,2,8,32,16,4),\qquad \rho=1,\qquad
y_0=0,\quad (y_t)=(0,0,1,0,0,-1).
\]

The exact polynomial is `D(k)(E₂(k)−E₅(k))`. The formal identity expands its coefficients, in increasing degree order, as

```
0, 53, 5982, 268049, 6159324, 79060340, 585179136,
2529930880, 6307147776, 8783429632, 6272581632, 1778384896, 0.
```

The finite arithmetic checks and the polynomial identity are discharged with kernel-checked `decide`, `norm_num`, and `ring`. The resulting `BDRS.TwoRow.PeriodSixSeparator.no_positive_columns` excludes these exact six scalar states and row-mass ratio for every strictly positive finite column mixture. It uses only `propext`, `Classical.choice`, and `Quot.sound`. First complete compile was 2026-11-16 02:36:41 UTC; the canonical complete source rebuild passed with final module 02:37:46–02:37:49 UTC.

Reproduce with:

```
bash code/2xn/coefficient_cycle_exclusions/check_lean.sh
```

This formally binds one concrete frozen period-six certificate and the generic certificate rule. It does not bind all 600 search samples, exclude arbitrary period-six scalar data, or prove convergence. The actual projective-cycle necessity theorem identifies which scalar data an actual orbit must satisfy; it does not infer existence from passing these filters. See the [result audit](../../../results/2xn/coefficient_cycle_exclusions/LEAN_AUDIT.md).
