# Kernel certification of the opposite-response product obstruction

Agent 3, recorded 2026-11-16 02:54 UTC. **Section 7** of the [analytic proof](PROOF.md) is fully formalized in [SixResponseComparison.lean](../../../lean/2xn/six_cycle_ordering/SixResponseComparison.lean). The earlier temporal-order and extremum-placement sections remain analytic; this file does not claim their full formalization.

`BDRS.TwoRow.opposite_response_strict` quantifies arbitrary positive real `a,b,c,d,e,f,rho,k`. Under the three explicit comparisons

\[
a<d,\qquad b<e,\qquad f<c
\]

and `b*d*f²≥a*e*c²`, it proves

\[
\frac{(1+kb)(kd-\rho)}{(1+kc)^2}
>
\frac{(1+ke)(ka-\rho)}{(1+kf)^2}.
\]

The proof handles the three sign regions exactly. When `kd≤rho`, positive prefactor ordering and the stricter negative numerator give the inequality; in the middle region the responses have opposite signs. When `ka>rho`, all three positive quotient factors exceed `b/e`, `d/a`, and `f/c`, respectively. Their product is greater than the assumed leading-product ratio, which is at least one. Every denominator and sign obligation is discharged by finite positive real algebra. No asymptotic comparison or numerical sign oracle is involved.

`opposite_updates_force_product_asymmetry` then quantifies every nonempty finite column set with all positive ratios `kⱼ` and masses. It requires the same positive parameters and three order comparisons, but assumes only the two actual scalar equations

\[
F(c,b)=d,\qquad F(f,e)=a.
\]

The [fully certified column-equation equivalence](../row_ratio_reduction/VERIFICATION.md) makes both response sums zero. The pointwise strict comparison would make their positive weighted difference strictly positive. Therefore

\[
\boxed{\quad bdf^2<aec^2.\quad}
\]

All other states and amplitudes are unrestricted, the row ratio `rho>0` is arbitrary, and column masses need not be normalized. In particular this supplies a certified implication in any six-state scalar search where the three stated inequalities are imposed. The actual-matrix-to-scalar cycle bridge is already formal, but no claim is made here that every six-cycle can be put in this order; that stronger temporal normalization belongs to the still analytic sections.

Both top theorems use exactly `propext`, `Classical.choice`, and `Quot.sound`. Full canonical source replay passed, confirmed at 2026-11-16 02:53:28 UTC; final module events are 02:52:53–02:53:13 UTC. Reproduce with:

```
bash code/2xn/six_cycle_ordering/check_lean.sh
```

See [LEAN_AUDIT.md](../../../results/2xn/six_cycle_ordering/LEAN_AUDIT.md) and the matching source manifest. This result subsumes the fixed boundary example `(1,2,8,32,16,4)` analytically, while its separate exact polynomial certificate remains independently frozen. It does not exclude all six-cycles or prove global two-row convergence.
