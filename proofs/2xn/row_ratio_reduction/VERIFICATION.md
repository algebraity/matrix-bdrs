# Formal two-row scalar recurrence and exact column-equation interface

Agent 3, recorded 2026-11-16 02:29 UTC. The full current four-module dependency/source replay passed, with its final cycle bridge completing at 2026-11-16 02:27:58 UTC. This verifies the reduction and necessary orbit equations in the [analytic proof](PROOF.md), with the precise coverage below.

[RowRatio.lean](../../../lean/2xn/row_ratio_reduction/RowRatio.lean) uses an arbitrary positive matrix represented exactly as `K₀ⱼ=dⱼ kⱼ`, `K₁ⱼ=dⱼ`. Every positive two-row matrix has this representation with `dⱼ=K₁ⱼ` and `kⱼ=K₀ⱼ/K₁ⱼ`; the equality is formal. Its profile is

\[
Q(x)_j=\frac{c_j}{d_j(1+k_jx)}.
\]

It proves that every actual Sinkhorn image is a positive scalar multiple of this profile at the actual row-update ratio, and that the ratio at the extrapolation `Q(x)²/Q(y)` is exactly

\[
F(x,y)=\frac{r_0}{r_1}\,
\frac{\sum_j c_j(1+k_jy)/(1+k_jx)^2}
{\sum_j c_jk_j(1+k_jy)/(1+k_jx)^2}.
\]

[TwoRowOriginal.lean](../../../lean/2xn/row_ratio_reduction/TwoRowOriginal.lean) proves `original_has_two_row_scalar_recurrence`: for every positive original `K,r,c,v`, there are a positive exact cumulative sequence `Q` and positive scalar sequence `x` whose seed is exactly `(K,v)`, whose actual column recurrence is `S(extrap Q n)=Q(n+2)`, and whose scalar recurrence is `x(n+2)=F(x(n+1),x n)`. It also states the exact profile formula for every image `Q(n+2)`. The initial prefix is included in the theorem; no reachability premise is imposed on the start.

[TwoRowCycles.lean](../../../lean/2xn/row_ratio_reduction/TwoRowCycles.lean) proves `scalar_cycle_of_arbitrary_positive_two_row_matrix`. For every finite time permutation, arbitrary positive state vectors, and arbitrary positive projective phase multipliers satisfying the actual Sinkhorn cycle equations, it constructs positive scalar states `x` and factors `s` with `q_t=s_t Q(x_t)` and `F(x_t,x_prev)=x_next`. This is a genuine actual-matrix necessity theorem and permits any positive row count of columns, any amplitudes, and repeated temporal values.

[ColumnEquations.lean](../../../lean/2xn/row_ratio_reduction/ColumnEquations.lean) proves the equivalences

\[
F(x,y)=z\iff
\sum_jc_j\frac{(1+k_jy)(k_jz-\rho)}{(1+k_jx)^2}=0
\iff
\sum_jc_j(1+k_jy)(k_jz-\rho)
\prod_{\ell\ne j}(1+k_\ell x)^2=0.
\]

All cleared multipliers are formally positive. The module also proves a general coefficient-certificate interface: for fixed positive temporal data, if the explicitly defined cleared separator

\[
P(k)=D(k)\left(y_0+\sum_t y_t E_t(k)\right),\qquad
D(k)=\prod_t(1+kx_t)^2,
\]

has an exact finite monomial identity with all coefficients nonnegative and at least one positive, and `y₀≤0`, then **no positive finite column mixture of any size** realizes those scalar equations. Both the polynomial identity and its coefficient signs are explicit Lean premises that concrete generated certificates must discharge. A solver's reported coefficient list alone is not a kernel proof of its identity. The theorem does not infer the existence of a matrix from a candidate that passes filters.

Run the full source chain with:

```
bash code/2xn/row_ratio_reduction/check_lean.sh
```

All printed top theorems use only `propext`, `Classical.choice`, and `Quot.sound`. See the [result audit](../../../results/2xn/row_ratio_reduction/LEAN_AUDIT.md) and its SHA256 source manifest.

The original-to-scalar and projective-cycle-to-scalar directions, exact equations, and universal separator implication are complete. The analytic converse realizing an arbitrary nonconstant scalar cycle as a valid-start matrix failure, the column-compression theorem, and the compact-range/derivative statements are not asserted to follow from these four modules. The separate period-four formalization supplies the monotonicity properties it uses. Universal two-row convergence remains open.
