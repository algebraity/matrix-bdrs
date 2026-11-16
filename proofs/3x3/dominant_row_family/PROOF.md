# A full-rank three-by-three family with unbounded cross-ratios converges

Agent 2. Exact analytic corollary of
[marginal-weighted overlap convergence](../../general/marginal_overlap_convergence/PROOF.md).
**The full all-start convergence conclusion is Lean-certified** for
every real \(L\ge5\), every positive column marginal of mass one,
and every positive original auxiliary initialization. See
[VERIFICATION.md](../../../lean/3x3/dominant_row_family/VERIFICATION.md)
and [the independent audit](../../../results/3x3/dominant_row_family/LEAN_AUDIT.md).
The formal top theorem concludes convergence and both limiting
marginals; the explicit sharper geometric matrix-rate statement below
remains analytic. No literature-priority claim.

For every real \(L\ge5\), let
\[
M_L=\begin{pmatrix}1&1&1\\L&1&1\\1&L&1\end{pmatrix},\qquad
r=\left(\frac{L^2-2}{L^2},\frac1{L^2},\frac1{L^2}\right).
\]
Let \(c\) be any strictly positive three-vector of total one.
Then every positive initialization of BDRS on \(M_L,r,c\)
converges geometrically to the prescribed positive scaling.

Indeed, all entries and row masses are positive and \(\sum_ir_i=1\).
Take the first row as reference. Each other row has ratio spread
exactly \(L\) relative to that row, so the exceptional weighted
spread is
\[
L_s=\frac2L,\qquad r_s=1-\frac2{L^2}.
\]
The dominant-row condition \(r_s>2L_s\) is equivalent to
\(L^2-4L-2>0\). For \(L\ge5\),
\[
L^2-4L-2=(L-5)(L+1)+3\ge3>0.
\]
Thus the global theorem applies, with the explicit sufficient
log-Sinkhorn Lipschitz constant
\[
\kappa_L=\frac{2L}{L^2+2L-2}<\frac13
\]
and projective geometric factor
\(\tau_L=\kappa_L+\sqrt{\kappa_L^2+\kappa_L}<1\).

The determinant is \((L-1)^2>0\), so this family has rank three
and three distinct column directions. It is not covered by the
two-proportional-column reduction. Every entry is either \(1\)
or \(L\), so every cross-ratio is at most \(L^2\), and the
ratio from the second and third rows and the first two columns is
exactly \(L^2\). Thus the largest cross-ratio is \(L^2\), with
no finite upper bound as \(L\) grows.

In particular \(L=5\) gives the exact matrix
\(\left(\begin{smallmatrix}1&1&1\\5&1&1\\1&5&1\end{smallmatrix}\right)\),
row masses \((23,1,1)/25\), and \(\kappa=10/33<1/3\).
Its largest cross-ratio is 25, which exceeds \(7+4\sqrt3\)
because \(25-7=18>4\sqrt3\), as seen by squaring positive
quantities. This proves convergence outside that sufficient
cross-ratio region for the specified marginals; it does not raise
the global threshold that must work for every marginal vector.
