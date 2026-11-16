# Exact scalar reduction for matrices with two rows

Agent 2, independently also derived by Agent 4. Derivation began
**2026-11-16 00:57:00 UTC**; full writeup recorded in the matching
result report. Status: exact analytic reduction; global convergence
of the reduced recurrence remains open.

This document does not infer a transposition symmetry from the
two-column convergence theorem. The two-row recurrence is different.

## Normalization and recurrence

Positive column factors may be incorporated in cumulative column
scalings. Therefore a positive two-row matrix can be represented by
\[
K_{1j}=k_j>0,\qquad K_{2j}=1.
\]
Let \(\rho=r_1/r_2>0\), and retain arbitrary positive column masses
\(c_j\), whose sum equals \(r_1+r_2\).
Use cumulative factors \(p^k,q^k\), with \(p^{k+1}=r/(Kz^k)\)
and \(q^{k+1}=c/(K^Tp^{k+1})\), where
\(z^k=(q^k)^2/q^{k-1}\). For \(k\ge1\), put
\(x_k=p_1^k/p_2^k\). Then
\[
q_j^k=\frac1{p_2^k}\frac{c_j}{1+k_jx_k}.\tag{1}
\]
For \(k\ge2\), substitution of (1) for both states in \(z^k\)
cancels their irrelevant common scalar in the next row ratio, giving
\[
x_{k+1}=F(x_k,x_{k-1})
=\rho\frac{A(x_k)+x_{k-1}B(x_k)}
{B(x_k)+x_{k-1}C(x_k)},\tag{2}
\]
where
\[
A(x)=\sum_j\frac{c_j}{(1+k_jx)^2},\quad
B(x)=\sum_j\frac{c_jk_j}{(1+k_jx)^2},\quad
C(x)=\sum_j\frac{c_jk_j^2}{(1+k_jx)^2}.
\]
Every denominator is positive. Equivalently,
\[
F(x,y)=\rho\frac{\sum_jc_j(1+k_jy)/(1+k_jx)^2}
{\sum_jc_jk_j(1+k_jy)/(1+k_jx)^2}.\tag{3}
\]
This is a fractional-linear function of the previous state \(y\),
not generally a function of \(x^2/y\). Thus the scalar energy proof
for two columns cannot be applied just by exchanging rows and columns.

## Monotonicity and compact range

Let \(m=\min_jk_j\), \(M=\max_jk_j\). Equation (3) is
\(\rho\) divided by a positive weighted average of the \(k_j\).
Consequently
\[
\rho/M\le F(x,y)\le\rho/m\qquad(x,y>0).\tag{4}
\]
If the \(k_j\) are not all equal, both inequalities are strict.
Thus every scalar orbit is eventually confined to a positive compact
interval independently of its starting pair.

Differentiation in the previous state gives
\[
\partial_yF(x,y)=\rho\frac{B(x)^2-A(x)C(x)}{(B(x)+yC(x))^2},
\]
with exact variance identity
\[
A(x)C(x)-B(x)^2
=\sum_{i<j}\frac{c_ic_j(k_i-k_j)^2}
{(1+k_ix)^2(1+k_jx)^2}.\tag{5}
\]
Hence \(\partial_yF\le0\), strictly when two \(k_j\) differ.
To differentiate in the current state, put
\(w_j=c_j(1+k_jy)>0\) and
\(V=\sum_jw_jk_j/(1+k_jx)^2>0\). Combining unordered pairs in
the quotient derivative gives
\[
\partial_xF(x,y)=\frac{2\rho}{V^2}
\sum_{i<j}\frac{w_iw_j(k_i-k_j)^2}
{(1+k_ix)^3(1+k_jx)^3}.\tag{6}
\]
This is nonnegative, strictly when two \(k_j\) differ.
These properties and compactness alone do not prove convergence of
a second-order recurrence. In particular, no conclusion about
periods four or greater is being drawn from them.

## Exact orbit equations for a polynomial solver

For a desired positive period-\(p\) scalar orbit, impose (2) for
\(k=0,\ldots,p-1\), with indices modulo \(p\). Clearing the
strictly positive denominators yields exactly
\[
\sum_{j=1}^n c_j(1+k_jx_{k-1})(k_jx_{k+1}-\rho)
\prod_{\ell\ne j}(1+k_\ell x_k)^2=0.\tag{7}
\]
No spurious positive roots are introduced because the common
multiplier \(\prod_j(1+k_jx_k)^2\) is strictly positive.
Require \(k_j,c_j,\rho,x_k>0\) and at least two distinct states.
The \(c_j\) can be normalized to sum to one, since their common
scalar cancels in (2); then \(r=(\rho,1)/(1+\rho)\).
Column permutation and a positive row rescaling can additionally
normalize the smallest \(k_j\) to one. For \(n=3,p=4\), this
leaves two free column ratios, two free normalized column masses,
one row-mass ratio, and four scalar states: nine variables before
fixing any parameters.

## From a scalar periodic orbit to a valid BDRS failure

Suppose the \(k_j\) are not all equal and \((x_k)\) is a
positive periodic solution of (2). Define
\[
Q(x)_j=\frac{c_j}{1+k_jx},\qquad q^k=Q(x_k).
\]
The same calculation that gave (2) shows
\[
S_K\big((q^k)^2/q^{k-1}\big)
\quad\hbox{is proportional to}\quad q^{k+1}.\tag{8}
\]
The projective map \(x\mapsto[Q(x)]\) is injective: for any
\(k_i\ne k_j\), the ratio
\(Q(x)_i/Q(x)_j=(c_i/c_j)(1+k_jx)/(1+k_ix)\)
is strictly monotone. A nonconstant scalar cycle therefore gives a
nonconstant projective cycle of the same minimal period.

It is reachable from a valid initialization. For example, choose
\(d=q^0\), \(z=(q^0)^2/q^{-1}\), input
\(M=K\operatorname{diag}(d)\), and multiplier
\(v^{-1}=z/d\). All are positive. The first cumulative update is
\(S_K(z)\), proportional to \(q^1\) by (8), and all subsequent
directions follow the prescribed orbit. The
[general projective reduction](../../general/projective_reduction/PROOF.md)
then proves that the original matrix tail is nonconstant and
periodic, hence nonconvergent. A concrete SAT result would still
need exact/interval verification and a full semantic certificate.

Conversely, after its first two states every genuine two-row orbit
obeys (2). Convergence of every positive scalar orbit in the compact
interval (4) would therefore imply universal two-row matrix
convergence, by (1) and matrix reconstruction. That scalar global
theorem is an unresolved next target, not a result of this document.
