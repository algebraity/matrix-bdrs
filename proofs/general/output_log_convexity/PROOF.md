# A convex potential in Sinkhorn output log coordinates

Agent 4. Derivation communicated 2026-11-16 01:42–01:43 UTC.
Complete analytic proof; independent audit and Lean verification
requested. No outside information-theory or BDRS theorem is a premise.

Let \(M>0\), \(r>0\), \(c>0\), and \(R=\sum_i r_i\).
Define

\[
F(z)=\sum_i r_i\log((Mz)_i),\quad D(z)=M^T(r/(Mz)),
\quad h(z)=z\odot D(z),\quad \sigma(\log z)=\log(c/D(z)).
\]

Then \(h(z)>0\), \(\sum_jh(z)_j=R\), and for every z,w>0,

\[
F(w)-F(z)\ge h(z)\cdot\big(\sigma(\log w)-\sigma(\log z)\big).
                                                               \tag{1}
\]

This is stronger than the convex-log-input tangent inequality
\(F(w)-F(z)\ge h(z)\cdot(\log w-\log z)\).

## 1. Direct finite-sum proof

For each column j define positive weights summing to one by

\[
\pi_{ij}(z)=\frac{r_iM_{ij}/(Mz)_i}{D(z)_j}.
\]

The ratio of gradient components is the weighted mean

\[
\frac{D(w)_j}{D(z)_j}
=\sum_i\pi_{ij}(z)\frac{(Mz)_i}{(Mw)_i}.
\]

For positive numbers v_i with positive weights p_i summing to one,
the elementary log-tangent inequality at their mean a gives
\(\sum_i p_i\log v_i\le\log a\): multiply
\(\log v_i-\log a\le(v_i-a)/a\) by p_i and sum.
Apply this here and multiply by h(z)_j. Then

\[
h(z)_j\log\frac{D(w)_j}{D(z)_j}
\ge\sum_i\frac{r_iM_{ij}z_j}{(Mz)_i}
\log\frac{(Mz)_i}{(Mw)_i}.
\]

Sum over j. Since \(\sum_jM_{ij}z_j/(Mz)_i=1\), the right
side is \(F(z)-F(w)\). Negating yields (1), because
\(\sigma(\log w)-\sigma(\log z)=\log D(z)-\log D(w)\).

The column marginal cancels from this difference, so its total
need not equal R for (1). All row/column counts may be arbitrary
finite positive integers, including rank-deficient matrices.

## 2. Why this bound dominates convexity in input logs

For any two positive vectors a,b of the same total R,

\[
\sum_j a_j\log(a_j/b_j)\ge0.
\]

Indeed \(\log(b_j/a_j)\le b_j/a_j-1\); multiplying by a_j
and summing gives the claimed inequality. No outside relative-
entropy theorem is needed.

Take a=h(z), b=h(w). The identity

\[
\log(h(z)_j/h(w)_j)
=\sigma(\log w)_j-\sigma(\log z)_j
-(\log w_j-\log z_j)
\]

therefore proves

\[
h(z)\cdot(\sigma(\log w)-\sigma(\log z))
\ge h(z)\cdot(\log w-\log z).
\]

Thus the new output-log tangent constraints imply the old input-log
tangent constraints whenever the gradient-probability totals agree.
In a finite-data filter one can replace the weaker lower constraints
by the output-log constraints.

## 3. A global convex potential explains the inequality

Set \(L(u)=F(e^u)\), a convex sum of log-sum-exp functions.
Define the finite real function

\[
\Psi(x)=\sup_{v\in\mathbb R^n}
\left[L(x+v)-\sum_jc_je^{v_j}\right]
=\sup_{z>0}\left[F(z)-\sum_jc_je^{-x_j}z_j\right].
\]

For each fixed v, the first expression inside the supremum is
convex in x, so \(\Psi\) is convex. Finiteness follows from
\(F(z)\le C+R\log\|z\|_\infty\), while
\(\sum_jc_je^{-x_j}z_j\ge d_{\min}\|z\|_\infty\),
where \(d_{\min}=\min_jc_je^{-x_j}>0\). The scalar upper bound
\(C+R\log t-d_{\min}t\) is bounded above, and a fixed positive
z gives a finite lower bound. No maximizer is asserted at a
general x.

At \(x=\log(c/D(z))\), concavity of F gives

\[
F(w)-D(z)\cdot w\le F(z)-D(z)\cdot z=F(z)-R,
\]

so z attains this supremum and \(\Psi(x)=F(z)-R\).
Holding \(v=\log z-x\) fixed in the first expression and using
convexity of L shows that h(z) is a subgradient of \(\Psi\) at x.
Applying the subgradient inequality at another output log point
recovers (1). This works without full rank or differentiability
of the supremum at every point.

Thus the same positive vector h is the gradient of a convex
potential at input logs and a subgradient of another convex
potential at output logs. The second structure carries more
information for the finite data considered here.

## 4. Consequences for an orbit-data filter

For proposed projective orbit data, write
\(z^k=(q^k)^2/q^{k-1}\),
\(S(z^k)=\lambda_kq^{k+1}\), and infer d^k,lambda_k by Euler as in
[the multiplicative proof](../multiplicative_cycle_constraints/PROOF.md).
Put \(h^k=z^k\odot d^k\), and \(f_k=F(z^k)\). Equation (1) gives

\[
f_l-f_k\ge
R\log(\lambda_l/\lambda_k)
+\sum_jh^k_j\log(q^{l+1}_j/q^{k+1}_j).                 \tag{2}
\]

Equivalently \(g_k=f_k-R\log\lambda_k\) has the convex support
inequalities with subgradients h^k at points log(q^{k+1}).
The same potential values f_k also satisfy the optimized
concavity upper bounds
\(f_l-f_k\le R\log(d^k\cdot z^l/R)\).
Mixed cycles of these upper/lower difference constraints can give
additional no-orbit certificates.

For rational powers-of-two direction data, the q-log terms are
rational multiples of log2. Exact rational logarithm enclosures,
or additional symbolic inequalities, are needed for a numerical
certificate. Passing a finite potential filter is only necessary:
it neither constructs a positive matrix nor certifies a cycle.

No universal period-four exclusion or convergence theorem follows
from this lemma alone. Matching Lean coverage should first verify
the finite-sum inequality and its exact orbit-data interface; the
global supremum interpretation is explanatory and is not required
as a solver premise.
