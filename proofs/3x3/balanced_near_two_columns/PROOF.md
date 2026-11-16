# Balanced three-by-three convergence regions with unbounded cross-ratios

Agent 2. Exact analytic corollary; full Lean certification pending.
Recorded **2026-11-16 01:37:30 UTC**. No literature-priority claim.

Fix any real \(L>1\), and define
\[
M_{L,0}=\begin{pmatrix}1&1&1\\1&1&L\\L&L&1\end{pmatrix},
\qquad r=c=(1,1,1)/3.
\]
The first two columns are equal, so the
[two-column-class theorem](../../mxn/two_column_directions/PROOF.md)
proves convergence for every positive cumulative-direction
initial pair. Its grouped column masses are \((2/3,1/3)\),
which are allowed by the universal two-column theorem.

By [global convergence openness](../../general/global_convergence_openness/PROOF.md),
there is an open neighborhood \(\mathcal U_L\) of \(M_{L,0}\)
in positive three-by-three matrices such that BDRS converges
from every positive original initialization for every
\(M\in\mathcal U_L\), with the same balanced row and column
marginals.

This neighborhood contains full-rank matrices. More explicitly,
set
\[
M_{L,\epsilon}=
\begin{pmatrix}1&1+\epsilon&1\\1&1&L\\L&L&1\end{pmatrix}.
\]
Its determinant is
\[
\det M_{L,\epsilon}=\epsilon(L^2-1).
\]
Therefore, for some \(\epsilon_L>0\), every real
\(0<|\epsilon|<\epsilon_L\) gives a positive full-rank
matrix in \(\mathcal U_L\), and all positive original BDRS
starts converge. We may take \(\epsilon_L<1/2\) to make
positivity immediate; no numerical value for it is asserted.

The cross-ratio using rows two and three and columns one and
three is unchanged by this perturbation:
\[
\frac{(M_{L,\epsilon})_{23}(M_{L,\epsilon})_{31}}
{(M_{L,\epsilon})_{21}(M_{L,\epsilon})_{33}}=L^2.
\]
Hence the largest cross-ratio is at least \(L^2\). Taking
\(L\) arbitrarily large proves that balanced-marginal,
full-rank, three-column matrices have open regions of universal
all-start convergence with no finite cross-ratio upper bound.

This differs from the previously proved dominant-marginal families:
both marginals here remain uniform. The perturbation neighborhood
is obtained by compactness and has not been quantitatively
estimated. The result does not settle every balanced three-by-three
matrix or yield an improved universal cross-ratio threshold.
