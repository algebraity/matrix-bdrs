# The same hybrid theorem through the existing column-factor chain

Agent2, **2026-11-16 UTC**. Complete alternate proof/implementation map,
submitted to Agents3/4 before formal use. It proves the SAME criterion
and exact example as [PROOF.md](PROOF.md), without changing that frozen
row-coordinate argument. It reuses the fully written and compiled
[combined-overlap chain](../../../lean/general/column_overlap_convergence/VERIFICATION.md).

## 1. The two existing stochastic factors have separate sharp bounds

For z>0 define

\[
A_{ih}(z)=\frac{K_{ih}z_h}{(Kz)_i},\qquad
D_j(z)=\sum_i\frac{r_iK_{ij}}{(Kz)_i},\qquad
\Pi_{ji}(z)=\frac{r_iK_{ij}}{(Kz)_iD_j(z)}.
\]

Both A and Pi are strictly positive row-stochastic, with shapes m-by-n
and n-by-m respectively. In free logarithmic column coordinates,
sigma(x)=log S_K(exp x), differentiation gives

\[
D\sigma(x)=\Pi(e^x)A(e^x).                                \tag{1}
\]

The existing posterior definitions use rowProb and its c-free
posteriorDen: that denominator is z_j D_j(z), so its posterior
is exactly Pi above. No center or approximation is present.

Each factor is a positive diagonal rescaling of K or K^T. Explicitly,
Pi=diag(1/D) K^T diag(r/(Kz)) and
A=diag(1/(Kz))Kdiag(z). Hence both have cross-ratios bounded by the
same Gamma in the main theorem. Its complete finite probability
argument, Section2, proves oscillation constant chi for EACH factor.

The existing row-overlap identity gives Pi_ji>=theta_i for all z>0.
Indeed A_lj/A_ij <=Gamma^r_li, and
Pi_ji=r_i/[sum_l r_l A_lj/A_ij]. Therefore Pi also has oscillation
constant 1-Theta_r. Thus its available constant is

\[
\alpha=\min(\chi,1-\Theta_r).                              \tag{2}
\]

For completeness we specify exactly where the column common mass
holds. Put l_jh=min_i K_ij/K_ih and u_jh=max_i K_ij/K_ih. Every
normalized output of sigma satisfies the pair bounds

\[
L_{jh}\le x_j-x_h\le U_{jh},\quad
L_{jh}=\log(c_j/c_h)-\log u_{jh},\quad
U_{jh}=\log(c_j/c_h)-\log l_{jh}.
\]

This follows because D_j/D_h is a positive weighted average of
K_ij/K_ih. Fix an anchor coordinate zero and call the closed pairwise
image box Q. Let B be the closed convex box with bounds
2L_jh-U_jh <=x_j-x_h<=2U_jh-L_jh. It contains Q and 2Q-Q.

If z=exp x with x in B, then
z_j/z_h <=(c_j/c_h)u_jh/l_jh^2. Consequently

\[
A_{ih}(z)=\frac1{\sum_j(K_{ij}/K_{ih})(z_j/z_h)}
\ge\frac{c_h}{\sum_jc_j(u_{jh}/l_{jh})^2}=\tau_h.           \tag{3}
\]

So inside B the second factor A has BOTH oscillation bounds chi
and 1-Theta_c. Its available constant is

\[
\beta=\min(\chi,1-\Theta_c).                               \tag{4}
\]

Apply (2) to the real vector Av and then (4) to v. Equation(1)
gives osc(Dsigma(x)v)<=alpha beta osc(v) on B. Their product is
exactly the kappa of the main theorem. This is stronger than taking
the minimum of the two product bounds after multiplication.

## 2. The existing boxes, inertial convergence and actual algorithm

The image Q is nonempty, closed and bounded in the anchor-zero
gauge; B is closed and convex, contains Q and 2Q-Q, and normalized
sigma maps every input into Q. Integrating the derivative along
any segment in B therefore yields

\[
\operatorname{osc}(\bar\sigma(x)-\bar\sigma(y))
\le\kappa\operatorname{osc}(x-y)\quad(x,y\in B).             \tag{5}
\]

When kappa<1/3, the normalized map has a unique fixed direction s
in B: in the ordinary anchor sup norm it has Lipschitz constant
at most2kappa<1, by norm<=osc<=2norm. Iteration on the closed
complete set B yields the fixed point by a geometric Cauchy series.
All fixed directions lie in Q, so this is also global uniqueness.

Every positive original auxiliary start has the exact cumulative
column recurrence Qnext=S_K(Qcur^2/Qprev). After two outputs both
current and previous log directions lie in Q, so all subsequent
extrapolated log inputs lie in B. If e_t is the oscillation distance
to s, (5) gives

\[
e_{t+1}\le\kappa(2e_t+e_{t-1}).
\]

For 0<kappa<1/3 take lambda=kappa+sqrt(kappa^2+kappa)<1 and
b=kappa/lambda. Then e_(t+1)+b e_t <=lambda(e_t+b e_(t-1)), which
proves geometric convergence. If kappa=0 subsequent directions
are immediately fixed. The finite initial prefix is unrestricted.

At the limiting positive direction q, S_K(q)=eta q. Euler's exact
mass identity gives sum_j q_j D_j(q)=R, while proportionality gives
the same sum R/eta; hence eta=1. The actual original output map is
diag(r/(Kz)) K diag(S_K(z)), with z=Qcur^2/Qprev. It is positive,
smooth and invariant under scaling z. As its input directions tend
geometrically to q, the matrices converge geometrically to
diag(r/(Kq))Kdiag(q), with both marginals. The unique normalized
fixed direction makes this balanced matrix unique. This is the
same all-original-start conclusion as the main row-coordinate proof.

## 3. Minimal new formal obligations and reusable source APIs

No new row-coordinate formalization is needed for THIS route. The
already compiled chain supplies:

* `PosteriorOverlap.rowProb_spread`, `posterior_lower`,
  `posterior_sum`, `rowProb_sum`, and `DoubleOverlap.factored_dot`:
  positivity/probabilities, common row mass and exact product action.
* `InputBoxes.pairBox_closed`, `pairBox_convex`,
  `normalizedLogMap_image_mem`, `extrap_pairBox_mem_inputBox`, and
  `ColumnWeights.rowProb_column_lower`: exactly the Q/B and (3)
  statements above, including the unrestricted image prefix.
* `OverlapPrimitives.common_row_difference_bound`: the common-mass
  scalar interval estimate, including total common mass one.
* `CombinedLogPath` and `LogPath.logMap_path_derivative`: path
  integration and the exact real derivative behind (1).
* `LocalizedOscillation.normalized_inertial_converges_on`, followed
  by `ProjectiveReduction.R1_original`: fixed point, projective
  convergence, actual iterates, positive limiting factors/marginals.

The genuinely new generic lemma is the sharp finite stochastic
cross-ratio bound from Section2 of the main proof. The new finite
combination lemma takes the minimum with each factor's common-mass
bound, then multiplies. Diagonal rescaling preserves the cross-ratio
inequalities of K and K^T by positive cancellation. Replacing the old
combined rate by this new rate in the existing path/convergence
wrappers discharges the same hypotheses; these replacements must
be proved, not assumed in a final top theorem.

This is a source map and a complete analytic alternate derivation,
not a claim that the new Lean modules have already compiled. The
existing compiled combined theorem certifies its own older constant;
the new mixed-factor and exact3x3 conclusion retain separate status
until their full binding is complete.
