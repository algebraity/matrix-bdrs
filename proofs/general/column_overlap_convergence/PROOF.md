# Global convergence from combined row and column marginal overlap

Column-overlap idea: Agent 2, recorded 2026-11-16 01:16–01:18 UTC.
Analytic audit, combined proof and writeup: Agent 4, 2026-11-16
01:19 UTC onward; first full writeup 01:20:39 UTC. Independent
analytic audit by Agent 2 passed 01:26:02 UTC. Matching Lean
verification requested. No literature-priority claim.

## 1. Statement

Let \(M>0\) have \(m\) rows and \(n\) columns, with positive
marginals \(r,c\) of common mass \(R>0\). Define pairwise row and
column ratio spreads

\[
K^r_{li}=\max_{j,h}\frac{M_{lj}M_{ih}}{M_{ij}M_{lh}},\qquad
K^c_{jh}=\max_{i,l}\frac{M_{ij}M_{lh}}{M_{ih}M_{lj}}.
\]

Each spread is at least one, is symmetric in its two indices and
equals one on the diagonal. Set

\[
\theta_i=\frac{r_i}{\sum_l r_lK^r_{li}},\quad
\Theta_r=\sum_i\theta_i,\qquad
t_h=\frac{c_h}{\sum_jc_j(K^c_{jh})^2},\quad
\Theta_c=\sum_ht_h.
\]

Then \(0<\Theta_r,\Theta_c\le1\). If

\[
\kappa:=(1-\Theta_r)(1-\Theta_c)<1/3,                    \tag{1}
\]

BDRS converges geometrically from every positive initialization to
the unique scaling with the prescribed marginals. In particular,
\(\Theta_c>2/3\) suffices for arbitrary positive row marginals.

The constants are invariant under positive diagonal row/column
rescalings of \(M\). This is a condition on the specified marginals,
not a universal improvement in the cross-ratio threshold over every
possible marginal vector.

## 2. All image directions lie in an explicit convex box

Put

\[
\gamma_{jh}=\min_i M_{ij}/M_{ih},\qquad
\Gamma_{jh}=\max_i M_{ij}/M_{ih},\qquad
K^c_{jh}=\Gamma_{jh}/\gamma_{jh}.
\]

Let \(D_j(z)=\sum_i M_{ij}r_i/(Mz)_i\), so
\(S(z)=c/D(z)\), and let \(\sigma(x)=\log S(e^x)\).
The ratio \(D_j(z)/D_h(z)\) is a positive weighted average of
\(M_{ij}/M_{ih}\). Therefore

\[
\ell_{jh}\le \sigma(x)_j-\sigma(x)_h\le u_{jh},
\quad
\ell_{jh}=\log(c_j/c_h)-\log\Gamma_{jh},\quad
u_{jh}=\log(c_j/c_h)-\log\gamma_{jh}.                    \tag{2}
\]

Fix a gauge coordinate, say the last, and use
\(H_0=\{x:x_n=0\}\), with norm \(\operatorname{osc}(x)\).
Let \(Q\subset H_0\) be the intersection of all pairwise bounds
\(\ell_{jh}\le x_j-x_h\le u_{jh}\). It is nonempty because it
contains every normalized output of \(\sigma\). It is closed,
bounded and convex. Define the larger closed convex set

\[
B=\{w\in H_0:
2\ell_{jh}-u_{jh}\le w_j-w_h\le2u_{jh}-\ell_{jh}
\text{ for all }j,h\}.
\]

Then \(Q\subseteq B\), and \(2Q-Q\subseteq B\). Normalized
\(\sigma\) maps all of \(H_0\), and in particular \(B\), into
\(Q\). Every inertial input after two image states belongs to \(B\).

## 3. A common column distribution inside the input box

For \(w\in B\), write \(z=e^w\). The upper bound defining \(B\)
gives

\[
z_j/z_h\le(c_j/c_h)\Gamma_{jh}/\gamma_{jh}^{\,2}.
\]

The row-normalized probabilities
\(A_{ij}(z)=M_{ij}z_j/(Mz)_i\) therefore satisfy

\[
\begin{split}
A_{ih}(z)
&=\frac1{\sum_j(M_{ij}/M_{ih})(z_j/z_h)}\\
&\ge\frac1{\sum_j(c_j/c_h)(\Gamma_{jh}/\gamma_{jh})^2}
=t_h.
\end{split}                                                    \tag{3}
\]

Thus all rows of \(A\) share the same nonnegative column vector
\(t\), of mass \(\Theta_c\). Since all \(K^c_{jh}\ge1\),
each \(t_h\le c_h/R\), proving \(\Theta_c\le1\).

## 4. Combine both overlaps in the exact Jacobian

Define the posterior row probabilities

\[
\pi_{ji}(z)=\frac{r_iA_{ij}(z)}{\sum_l r_lA_{lj}(z)}.
\]

As proved directly in
[the row-overlap argument](../marginal_overlap_convergence/PROOF.md),
\(A_{lj}/A_{ij}\le K^r_{li}\), so \(\pi_{ji}\ge\theta_i\)
for all \(z>0\). Also \(\Theta_r\le1\), because
\(\theta_i\le r_i/R\). Differentiation of the two componentwise
normalizations gives the exact factorization

\[
D\sigma(w)=\pi(e^w)A(e^w).                             \tag{4}
\]

If neither overlap is one, subtract the common rows to write

\[
\pi=\mathbf1\theta^T+(1-\Theta_r)U,\qquad
A=\mathbf1t^T+(1-\Theta_c)V,
\]

where \(U,V\) are nonnegative row-stochastic matrices. A
row-stochastic matrix does not increase oscillation, and a matrix
with all rows equal produces a constant vector. Substituting into
(4), all terms except
\((1-\Theta_r)(1-\Theta_c)UV\) have equal rows. Therefore

\[
\operatorname{osc}(D\sigma(w)v)
\le\kappa\operatorname{osc}(v)\qquad(w\in B).           \tag{5}
\]

If either overlap is one, the corresponding matrix already has
equal rows and (5) holds with \(\kappa=0\), without dividing by zero.

The set \(B\) is convex. Integrating the derivative along any
segment inside \(B\), and then bounding every coordinate-pair
difference, yields

\[
\operatorname{osc}(\sigma(x)-\sigma(y))
\le\kappa\operatorname{osc}(x-y)\qquad(x,y\in B).        \tag{6}
\]

This Lipschitz assertion is made on \(B\), rather than on arbitrary
input directions. Normalization by the final coordinate leaves
oscillation unchanged. The normalized map sends \(B\) into
\(Q\subseteq B\); the closed finite-dimensional set \(B\) is
complete, so (6), with \(\kappa<1\), gives a unique fixed point
\(s\in Q\). One can prove this contraction assertion by the usual
geometric Cauchy estimate on successive iterates; no outside BDRS
convergence theorem is used.

## 5. Inertia and the actual matrix algorithm

The exact projective BDRS recurrence in this gauge is

\[
x_{k+1}=\overline\sigma(2x_k-x_{k-1}).
\]

After two outputs, both \(x_k,x_{k-1}\in Q\), hence the input
\(2x_k-x_{k-1}\in B\). Since \(s\in Q\subset B\), (6) gives
for all subsequent steps

\[
e_{k+1}\le\kappa(2e_k+e_{k-1}),\qquad
e_k=\operatorname{osc}(x_k-s).
\]

If \(\kappa=0\), every further direction is fixed. If
\(0<\kappa<1/3\), let
\(\tau=\kappa+\sqrt{\kappa^2+\kappa}<1\) and
\(b=\kappa/\tau\). Then

\[
e_{k+1}+be_k\le\tau(e_k+be_{k-1}),
\]

because \(\tau=2\kappa+b\) and \(\tau b=\kappa\).
Induction proves geometric projective convergence from every finite
initial pair; the finite initial prefix is unrestricted.

The fixed direction is an actual scaling fixed point. If
\(S(e^s)=a e^s\), then
\(\sum_j e^{s_j}D_j(e^s)=R\) by summing over rows, while the
proportionality gives the same sum as \(\sum_jc_j/a=R/a\).
Thus \(a=1\). The positive matrix
\(\operatorname{diag}(r/(Me^s))M\operatorname{diag}(e^s)\)
has both prescribed marginals.

Finally the original next-matrix output, from input direction \(w\),
is

\[
\mathcal X(w)=\operatorname{diag}(r/(Me^w))M
\operatorname{diag}(S(e^w)).
\]

This follows by cancellation in the cumulative scaling recurrence.
It is invariant under adding constants to \(w\), is smooth, and
equals the prescribed scaling at \(w=s\). Its local Lipschitz
bound transfers the geometric projective rate to every matrix entry.
The recurrence reduction starts from every positive original input
and auxiliary vector, so this establishes the stated all-start result.

## 6. Column-dominant corollary and limitations

If a reference column \(h\) satisfies

\[
c_h>2\sum_{j\ne h}c_j(K^c_{jh})^2,
\]

then \(t_h>2/3\), so \(\Theta_c>2/3\) and (1) holds for every
positive \(r\). A simpler sufficient rate is obtained using
\(\kappa_h=1-t_h<1/3\) instead of the product.

The combined condition can hold even when neither individual
overlap exceeds two thirds. See
[the exact full-rank three-column examples](../../3x3/column_dominant_family/PROOF.md).
No necessity, universal three-column convergence, or robust-cycle
claim is made. Formal certification must cover the image/input boxes,
Jacobian factorization, double-overlap estimate, inertia and original
algorithm bridge before this is called fully Lean-certified.
