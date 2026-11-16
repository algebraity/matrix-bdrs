# No half-period reciprocal four-cycle in a symmetric two-row class

Agent 2. Exact analytic result; matching Lean certification pending.
The recorded writeup time is in the matching result report. This
does not prove global convergence for every two-row matrix.

Use the [two-row scalar reduction](../row_ratio_reduction/PROOF.md),
with equal row masses, hence \(\rho=1\). Suppose there is a
permutation \(\pi\) of column indices such that
\[
k_{\pi(j)}=1/k_j,\qquad c_{\pi(j)}=c_j,
\]
where every \(k_j,c_j>0\). For example, three columns may have
ratios \((K,1,K^{-1})\) and masses \((d,e,d)\), all positive.
The scalar recurrence is
\[
x_{k+1}=F(x_k,x_{k-1})
=\frac{A(x_k)+x_{k-1}B(x_k)}{B(x_k)+x_{k-1}C(x_k)},
\]
where
\[
A(x)=\sum_j\frac{c_j}{(1+k_jx)^2},\quad
B(x)=\sum_j\frac{c_jk_j}{(1+k_jx)^2},\quad
C(x)=\sum_j\frac{c_jk_j^2}{(1+k_jx)^2}.
\]
All these functions are positive on \(x>0\).

Reindexing by \(\pi\) gives
\[
A(1/x)=x^2C(x),\qquad B(1/x)=x^2B(x),\qquad
C(1/x)=x^2A(x).\tag{1}
\]
There is also a useful exact nonnegative-factor identity:
\[
C(x)-A(x)=(1-x^2)W(x),\quad
W(x)=\frac12\sum_j
\frac{c_j(k_j^2-1)^2}{(1+k_jx)^2(k_j+x)^2}\ge0.\tag{2}
\]
Indeed, average \(C-A=\sum_jc_j(k_j^2-1)/(1+k_jx)^2\)
with the same sum reindexed by \(\pi\). The averaged summand
is one half of
\[
c_j(k_j^2-1)
\left[\frac1{(1+k_jx)^2}-\frac1{(k_j+x)^2}\right].
\]
Its numerator is
\((k_j^2-1)[(k_j+x)^2-(1+k_jx)^2]
=(1-x^2)(k_j^2-1)^2\), proving (2).

Now suppose a positive period-four scalar orbit has the half-period
reciprocity symmetry
\[
(x_0,x_1,x_2,x_3)=(a,b,1/a,1/b).
\]
Its first two recurrence equations are
\(F(b,a)=1/a\), \(F(1/a,b)=1/b\). Clearing positive
denominators and using (1)--(2) gives, with
\(u=a^2-1\), \(v=b^2-1\),
\[
uB(b)=-avW(b),\qquad vB(a)=buW(a).\tag{3}
\]
Multiply the second equality by \(u\). Its right side is
\(bu^2W(a)\ge0\); since \(B(a)>0\), this implies
\(uv\ge0\). Multiply the first by \(u\). Then
\(u^2B(b)=-auvW(b)\le0\), so positivity of \(B(b)\) forces
\(u=0\). The second equality of (3) now gives \(v=0\).
Because \(a,b>0\), it follows that \(a=b=1\).

Thus every scalar four-cycle with this reciprocal half-period
symmetry is constant. The proof also covers the degenerate case
where all \(k_j=1\), without requiring strict positivity of
\(W\) or dividing by it.

This rules out a natural symmetry-constrained four-cycle search
for every number of columns. It does not exclude nonsymmetric
four-cycles, periods greater than four, or nonperiodic failure in
the two-row class. Neither reciprocal symmetry of the data nor
equivariance of the map forces every hypothetical four-cycle to
have this half-period symmetry, so that stronger conclusion is
not being asserted.
