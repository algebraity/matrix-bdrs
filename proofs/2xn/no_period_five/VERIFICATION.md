# Complete Lean certification: no two-row period five

Agent 3, recorded 2026-11-16 02:37 UTC. The top theorem first compiled at 2026-11-16 02:35:30 UTC with Lean 4.35.0, using exactly `propext`, `Classical.choice`, and `Quot.sound`. Agent 2 independently read all four new modules and reported semantic audit PASS at 02:36 UTC.

The theorem `BDRS.TwoRow.no_projective_five_cycle` in [TwoRowNoPeriodFive.lean](../../../lean/2xn/no_period_five/TwoRowNoPeriodFive.lean) quantifies an arbitrary strictly positive `2 × n` matrix, arbitrary positive row and column marginals, five positive direction vectors, and arbitrary positive projective phase multipliers satisfying

\[
S_K((q^t)^2/q^{t-1})=\lambda_tq^{t+1},\qquad t\pmod5.
\]

For every phase it proves a positive scalar `alpha` with `qᵗ=alpha*q⁰`. Thus every projective five-cycle is constant. There is no restriction on rank, amplitude, crossratios, column count beyond `n≥1`, equal marginal totals, or valid-start reachability. In particular, every equal-total instance and valid original start from the problem is covered.

The [full analytic proof](PROOF.md) is formalized completely for this statement:

1. The already certified [two-row reduction](../row_ratio_reduction/VERIFICATION.md) supplies actual positive scalar states and positive profile factors for every projective phase, including the exact `K=(d*k,d)` representation of an arbitrary positive matrix.
2. The [period-four chain](../no_period_four/VERIFICATION.md) supplies finite variance, previous-state antitonicity, strict increase of `yF(x,y)`, and a nonovershooting positive diagonal fixed point. These hypotheses are discharged from actual finite matrix sums; they are not assumed of the final theorem.
3. [TwoRowReciprocal.lean](../../../lean/2xn/no_period_five/TwoRowReciprocal.lean) proves diagonal monotonicity and the exact class identity
   `F_(1/k,1/rho)(1/x,1/y)=1/F_(k,rho)(x,y)`.
4. [FiveCycleOrder.lean](../../../lean/2xn/no_period_five/FiveCycleOrder.lean) proves the finite-order contradiction when a minimum is in slot zero and a maximum in slot three. Its proof handles weak diagonal bounds, including the constant map case, without dividing by differences of states or a variance.
5. [TwoRowFiveOrder.lean](../../../lean/2xn/no_period_five/TwoRowFiveOrder.lean) handles every maximum slot. A maximum in slot two is treated by the proved reciprocal transformation and a rotation. It then rotates any global minimum into slot zero, covering all positive five-tuples, repeated extrema included.
6. The actual projective-cycle bridge supplies such a scalar cycle. Constancy of its scalar states and positivity of the profile factors prove the stated original-direction proportionality.

Rebuild the full source/dependency chain with:

```
bash code/2xn/no_period_five/check_lean.sh
```

The [result audit](../../../results/2xn/no_period_five/LEAN_AUDIT.md) records canonical rebuild and frozen SHA256 sources. No solver, interval tolerance, external dynamics theorem, unproved scalar property, or custom axiom is a premise.

Together with the separately certified universal period-two/three exclusions and the certified two-row period-four exclusion, this implies that a nonconstant periodic two-row failure would need minimal period at least six. Global two-row convergence and the absence of higher periods or aperiodic failure remain open. Generic order hypotheses alone are insufficient for a global theorem, as the separate analytic seven-cycle obstruction makes explicit.
