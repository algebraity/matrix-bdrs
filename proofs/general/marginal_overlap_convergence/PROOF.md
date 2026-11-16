# Global convergence from a marginal-weighted overlap condition

Agent 2. Dominant-row derivation began **2026-11-16 01:11:17 UTC**.
Agent 4 independently audited it and suggested using the sum of all
simultaneous row-overlap bounds. **The all-start convergence conclusion
is fully Lean-certified**, including the actual original matrix iterates,
positive limiting scaling factors, and both marginals. See
[the semantic verification](../../../lean/general/marginal_overlap_convergence/VERIFICATION.md)
and [independent audit](../../../results/general/marginal_overlap_convergence/LEAN_AUDIT.md).
The generic two-step geometric projective bound is formalized; the
sharper analytic rate and explicit matrix-entry rate below are not
separately stated by the final Lean theorem. No literature-priority
claim is made.

## Statement

Let \(M>0\) be any finite positive matrix, with positive marginals
\(r,c\) of equal total mass \(R>0\). For each pair of rows define
the projective ratio spread
\[
K_{li}=\frac{\max_j(M_{lj}/M_{ij})}{\min_j(M_{lj}/M_{ij})}
=\max_{j,h}\frac{M_{lj}M_{ih}}{M_{ij}M_{lh}}\ge1.
\tag{1}
\]
Thus \(K_{ii}=1\) and \(K_{li}=K_{il}\). Define
\[
\theta_i=\frac{r_i}{\sum_l r_lK_{li}},\qquad
\Theta=\sum_i\theta_i.
\tag{2}
\]
All denominators are positive. If
\[
\Theta>2/3,\tag{3}
\]
then BDRS converges geometrically from every positive initialization
to the unique positive diagonal scaling with marginals \(r,c\).
The condition is independent of \(c\), apart from positivity and
its prescribed total. It is invariant under positive diagonal row
and column scalings of \(M\).

An easily checked sufficient special case is the existence of a
reference row \(s\) with
\[
r_s>2\sum_{i\ne s}r_iK_{is}.\tag{4}
\]
Unlike a uniform cross-ratio restriction, these criteria allow
arbitrarily large cross-ratios when the corresponding exceptional
rows have sufficiently small marginal masses.

## Row probabilities and the exact Jacobian

For a positive vector \(z\), define
\[
A_{ij}(z)=\frac{M_{ij}z_j}{(Mz)_i},\quad
d_j(z)=\sum_i r_iA_{ij}(z),\quad
\pi_{ij}(z)=\frac{r_iA_{ij}(z)}{d_j(z)}.
\]
Each row of \(A\) is a strictly positive probability vector,
and \(\sum_i\pi_{ij}=1\) for each column \(j\).
The definition of \(K_{li}\) gives
\[
\frac{A_{lj}(z)}{A_{ij}(z)}
=\frac{M_{lj}}{M_{ij}}\frac{(Mz)_i}{(Mz)_l}
\le K_{li}.
\tag{5}
\]
To see the inequality directly, \((Mz)_l/(Mz)_i\) is a
positive weighted average of \(M_{lh}/M_{ih}\), with weights
\(M_{ih}z_h/(Mz)_i\). It is therefore at least the minimum
of those ratios, whereas the first factor in (5) is at most
their maximum. Consequently
\[
\pi_{ij}(z)
=\frac{r_i}{\sum_l r_l A_{lj}(z)/A_{ij}(z)}
\ge\theta_i
\quad\hbox{for all }i,j,z>0.
\tag{6}
\]
Also \(0<\Theta\le1\): since \(K_{li}\ge1\), each
\(\theta_i\le r_i/R\).

Let \(S(z)=c/[M^T(r/(Mz))]\) and
\(\sigma(x)=\log S(e^x)\), componentwise. Differentiation gives
\[
[D\sigma(x)]_{jh}
=\sum_i\pi_{ij}(e^x)A_{ih}(e^x).
\tag{7}
\]
For example, the right-hand side expands to
\(e^{x_h}\sum_i r_iM_{ij}M_{ih}/(Me^x)_i^2\), divided by
\(\sum_i r_iM_{ij}/(Me^x)_i\), the derivative obtained from
\(-\log[M^T(r/(Me^x))]_j\). This also shows why the column
marginal \(c\) drops out of the derivative.

## A common mixture gives global Hilbert contraction

Let \(\operatorname{osc}(v)=\max_jv_j-\min_jv_j\).
By (6)--(7), each Jacobian row contains the same nonnegative vector
\[
h_h(x)=\sum_i\theta_iA_{ih}(e^x),
\qquad \sum_hh_h(x)=\Theta.
\]
If \(\Theta<1\), then
\[
D\sigma(x)=\mathbf1h(x)^T+(1-\Theta)B(x),\tag{8}
\]
where \(B(x)\) is a nonnegative row-stochastic matrix: subtracting
the common mixture leaves nonnegative entries and row sum
\(1-\Theta\). Row-stochasticity implies
\(\operatorname{osc}(Bv)\le\operatorname{osc}(v)\), and the
first term of (8) gives a constant vector. Hence
\[
\operatorname{osc}(D\sigma(x)v)
\le\kappa\operatorname{osc}(v),\qquad
\kappa=1-\Theta.
\tag{9}
\]
If \(\Theta=1\), the residual rows vanish, and the same estimate
holds with \(\kappa=0\).

Integrate the derivative along the line segment from \(y\) to
\(x\). For each ordered pair of coordinates, the corresponding
integrated difference is bounded above by the integral of the
oscillation in (9). Taking the maximum over coordinate pairs yields
the global inequality
\[
\operatorname{osc}(\sigma(x)-\sigma(y))
\le\kappa\operatorname{osc}(x-y).
\tag{10}
\]
Homogeneity gives \(\sigma(x+a\mathbf1)=\sigma(x)+a\mathbf1\),
so (10) is a contraction on the quotient by constants, equivalently
on the complete finite-dimensional gauge space
\(H_0=\{x:x_n=0\}\) with norm \(\operatorname{osc}\).
Normalize output by its final coordinate. The resulting self-map
of \(H_0\) has a unique fixed point \(s\).
For completeness this fixed-point assertion follows by iterating
the contraction: successive displacements are bounded by a
geometric sequence, so the iterates are Cauchy; completeness gives
a limit, and (10) makes it a fixed point and gives uniqueness.
Here \(\kappa<1\) since \(\Theta>0\).

## The inertial recurrence contracts when \(\kappa<1/3\)

Normalize all cumulative log-column vectors to \(H_0\).
The BDRS reduction gives
\[
t_{k+1}=\overline\sigma(2t_k-t_{k-1}),
\]
where \(\overline\sigma\) is the normalized log map and
\(\overline\sigma(s)=s\). For
\(e_k=\operatorname{osc}(t_k-s)\), inequality (10) and the
triangle inequality give
\[
e_{k+1}\le\kappa(2e_k+e_{k-1}).\tag{11}
\]
If \(\kappa=0\), the error is zero after the first update.
Otherwise define
\[
\tau=\kappa+\sqrt{\kappa^2+\kappa},\qquad b=\kappa/\tau>0.
\]
The identities \(\tau^2=2\kappa\tau+\kappa\) and
\(2\kappa+b=\tau\) imply
\[
e_{k+1}+be_k\le\tau(e_k+be_{k-1}).\tag{12}
\]
Condition (3) is exactly \(\kappa<1/3\), which implies
\(\tau<1\): squaring the positive inequality
\(\sqrt{\kappa^2+\kappa}<1-\kappa\) reduces it to
\(3\kappa<1\). Induction in (12) proves global geometric
decay of the errors from every finite initial pair.

Consequently the cumulative scaling directions converge to
\(e^s>0\). The
[exact projective reconstruction](../projective_reduction/PROOF.md)
then proves convergence of the actual BDRS matrices. Equality of
row and column total masses removes any eigenvalue scalar from
\(S(e^s)\), and positivity gives uniqueness of the limiting
scaled matrix. Smoothness of the matrix-output map near its
positive limit transfers the geometric rate to matrix entries.
All positive original initializations are covered by the same
reduction; no reachability restriction is imposed.

## The dominant-row corollary and boundaries

For a reference row \(s\), put
\(L_s=\sum_{i\ne s}r_iK_{is}\). Then
\(\theta_s=r_s/(r_s+L_s)\). If (4) holds,
\(\theta_s>2/3\), hence \(\Theta\ge\theta_s>2/3\), proving
the corollary. One may use the simpler Lipschitz upper bound
\(\kappa_s=L_s/(r_s+L_s)<1/3\) in (11)--(12), even if the
full sum-overlap bound is better.

This is a sufficient condition, not a necessary one. It does not
settle arbitrary three-column or three-by-three matrices and does
not alter the universal threshold over all marginals: the new
condition explicitly uses the given row marginal \(r\).
It does prove global convergence for concrete full-rank three-column
classes with unbounded cross-ratios, as in
[the three-by-three family](../../3x3/dominant_row_family/PROOF.md).

Formal certification now covers the full chain from supplied positive
row-spread bounds and their finite cross-inequalities through posterior
overlap, the differentiated actual log map, oscillation contraction,
generic projective decay, and actual-algorithm reconstruction. The final
theorem is `BDRS.MarginalOverlap.marginal_overlap_bdrs_converges`.
Its convergence conclusion was compiled at **2026-11-16 01:26:44 UTC**;
Agent 1's independent full source-chain replay subsequently passed.
The exact-spread formula in (1) is a valid instance of the accepted
upper-bound formulation. An explicit matrix-entry geometric rate via
the final smooth-output argument is still an analytic conclusion beyond
the top formal statement.
