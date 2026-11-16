# Every nonconstant positive scalar cycle yields a valid two-row BDRS failure

Agent 3. This isolates and fully certifies the realization direction from the [two-row reduction](../row_ratio_reduction/PROOF.md). Recorded 2026-11-16 02:44 UTC; the complete equal-total Lean wrapper first compiled at 02:43 UTC. It is a conditional equivalence tool, not the assertion that a scalar periodic orbit exists.

Let `J` be a nonempty finite column set. Suppose `kⱼ,cⱼ,rho>0`, `p≥1`, and a positive scalar sequence `xₙ` is periodic with period `p`, nonconstant, and satisfies

\[
x_{n+2}=F(x_{n+1},x_n),\qquad
F(x,y)=\rho\frac{\sum_j c_j(1+k_jy)/(1+k_jx)^2}
{\sum_j c_jk_j(1+k_jy)/(1+k_jx)^2}.
\]

Put `R=Σcⱼ`, `r=(rho R,R)/(1+rho)`, and let the positive kernel have rows `k` and `1`. Thus `Σr=Σc` and `r₀/r₁=rho`. Define the positive profile

\[
q(x)_j=\frac{c_j}{1+k_jx}.
\]

For the more general kernel `K₀ⱼ=dⱼkⱼ`, `K₁ⱼ=dⱼ` with `dⱼ>0`, use `q(x)ⱼ=cⱼ/[dⱼ(1+kⱼx)]`; the calculation below is unchanged.

The exact row ratio of `r/(K(q(x)²/q(y)))` is `F(x,y)`. Every positive two-row Sinkhorn image has the profile at that ratio, up to a positive scalar. Consequently

\[
S_K(q(x)^2/q(y))=\alpha(x,y)q(F(x,y)),\qquad \alpha(x,y)>0.
\]

Construct the exact cumulative recurrence `Q₀=q(x₀)`, `Q₁=q(x₁)`, `Qₙ₊₂=S_K(Qₙ₊₁²/Qₙ)`. Positivity is preserved. Two-step induction and positive homogeneity of `S_K` show that `Qₙ=aₙq(xₙ)` for some `aₙ>0`. Hence every normalized direction of `Q` is `p`-periodic.

If all column ratios equaled one value `k₀`, then `F` would be the constant `rho/k₀`. The scalar recurrence would be constant after two terms, and periodicity would force every scalar state to equal that same value. Nonconstancy therefore guarantees two distinct column ratios.

For distinct `kᵢ,kⱼ`, the coordinate ratio of the profile is

\[
\frac{q(x)_i}{q(x)_j}
=\frac{c_i d_j}{d_i c_j}\frac{1+k_jx}{1+k_ix}.
\]

Equality of the normalized profiles at `x,y` gives `(kᵢ−kⱼ)(x−y)=0` after multiplication by positive denominators. Thus `x=y`. The profile is projectively injective, so the normalized `Q` sequence is nonconstant.

Now take the actual positive input and auxiliary multiplier

\[
M_{ij}=K_{ij}q(x_1)_j,\qquad
v_j=\frac{q(x_1)_j}{q(x_0)_j}.
\]

This is exactly the cumulative seed `(K diag Q₁,Q₁/Q₀)` from the general projective reduction. Its original matrix iterates, after one step, are the actual reconstructed outputs `scaledOutput K r c (extrap Q n)`. Homogeneity and periodicity of the normalized cumulative sequence make this matrix-output sequence periodic. If it converged, every periodic phase would be identical. Positive matrix entries identify its normalized cumulative column factors uniquely; their directions would then be constant. This contradicts profile injectivity and scalar nonconstancy. Equivalently, this is the [fully certified general `R2_original` theorem](../../general/projective_reduction/PROOF.md) applied to the exact constructed `Q`.

Therefore this explicit positive input, positive initialization and positive equal-total marginal pair give original BDRS matrix nonconvergence. No scalar-cycle reachability assumption is needed: the input and initialization are constructed from the cycle.

The argument uses exact positive real algebra and the general locally certified original-iteration reduction. It does not prove the existence of any nonconstant scalar cycle, global two-row convergence, or a new counterexample.
