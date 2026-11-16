# Full-rank three-column convergence from column or combined overlap

Agent 4. Exact constants checked 2026-11-16 01:19:24 UTC.
Complete analytic corollaries; independent audit and Lean verification pending.

Both statements use
[combined marginal-overlap convergence](../../general/column_overlap_convergence/PROOF.md).
Let

\[
M_L=\begin{pmatrix}1&1&1\\L&1&1\\1&L&1\end{pmatrix}.
\]

## 1. Arbitrary row marginals and unbounded cross-ratios

For every \(L\ge3\), take

\[
c=(1,1,L^4-2)/L^4,
\]

and any positive row marginal of total one. Then BDRS converges
geometrically from every positive initialization.

Relative to column three, the two column ratio spreads are both
\(L\). Thus

\[
c_3=1-2/L^4,
\qquad \sum_{j\ne3}c_j(K^c_{j3})^2=2/L^2.
\]

The column-dominant condition is \(L^4-4L^2-2>0\). With
\(t=L^2\ge9\), this equals
\((t-9)(t+5)+43\ge43>0\). A sufficient log-map contraction factor is

\[
\kappa_L=\frac{2L^2}{L^4+2L^2-2}<1/3,
\]

with the inertial projective rate
\(\tau_L=\kappa_L+\sqrt{\kappa_L^2+\kappa_L}<1\).

The determinant is \((L-1)^2>0\), so the matrix has rank three
and three distinct column directions. Its largest cross-ratio is
exactly \(L^2\), attained using the last two rows and first two
columns, and is unbounded as \(L\to\infty\).

This differs from a row-dominant family: the row marginal here is
arbitrary, and the restriction is on the column marginal instead.
Neither statement settles the same matrices with all possible
pairs of marginals.

## 2. A case requiring the combined criterion

Take the exact data

\[
M=\begin{pmatrix}1&1&1\\5&1&1\\1&5&1\end{pmatrix},
\qquad r=(1,1,1)/3,\qquad c=(1,1,98)/100.
\]

The row-overlap sum is

\[
\Theta_r=1/11+2/31=53/341<2/3.
\]

The column spreads relative to column three are five; that between
columns one and two is 25. Therefore

\[
\Theta_c=2/3076+49/74=18859/28453<2/3.
\]

Both individual two-thirds tests fail. Their combined contraction
constant nonetheless satisfies

\[
\kappa=(1-\Theta_r)(1-\Theta_c)
=2763072/9702473<1/3,
\]

since \(8289216<9702473\). Consequently the combined theorem
proves convergence from every positive initialization.

This matrix has determinant 16 and largest cross-ratio 25, which
exceeds \(7+4\sqrt3\). Thus the conclusion is not supplied by the
published uniform cross-ratio sufficient condition. It is a result
for the specified marginals, not a global threshold improvement.

All constants are exact rational numbers and all family comparisons
are exact polynomial inequalities. No numerical solver or
floating-point computation is used.
