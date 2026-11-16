# Positive-row polynomial separators for proposed BDRS orbit data

General polynomial construction: Agent 1, first successful query
2026-11-16 01:31:03 UTC. Analytic audit and sparse simplification:
Agent 4, 01:31–01:33 UTC. Complete analytic proof; matching Lean
verification of this generic separator interface remains pending.

## 1. Every actual orbit target is a positive mixture of row features

Fix positive inputs \(z^0,\ldots,z^{p-1}\in\mathbb R^n_{>0}\),
positive proposed output directions \(q^{k+1}\), and a positive
column marginal \(c\). For each phase define the probability target

\[
h_{kj}=\frac{c_jz^k_j/q^{k+1}_j}
{\sum_lc_lz^k_l/q^{k+1}_l}.
\]

Suppose a positive matrix \(M\), with positive row marginal \(r\)
of total \(R\), satisfies \(S(z^k)=\lambda_kq^{k+1}\).
Euler's identity \(D(z^k)\cdot z^k=R\), where
\(D(z)=M^T(r/(Mz))\), gives

\[
h_{kj}=\frac{z^k_jD(z^k)_j}{R}
=\sum_i\frac{r_i}{R}
\frac{M_{ij}z^k_j}{\sum_lM_{il}z^k_l}.                  \tag{1}
\]

For a positive row vector \(s\), let
\(L_k(s)=\sum_jz^k_js_j>0\) and
\(a_{kj}(s)=z^k_js_j/L_k(s)\). Each \(a_k\) sums to one,
so retain only its first \(n-1\) coordinates. The feature vector is

\[
\phi(s)=(1,a_{00},\ldots,a_{0,n-2},\ldots,
a_{p-1,0},\ldots,a_{p-1,n-2})
\in\mathbb R^{1+p(n-1)}.
\]

With \(H=(1,h_{00},\ldots,h_{p-1,n-2})\), (1) states

\[
H=\sum_i(r_i/R)\phi(M_i).
\]

Thus any separating linear functional nonnegative on every
positive row feature, but negative on \(H\), rules out every
positive matrix and every positive row marginal, regardless of
the number of rows.

## 2. Clear only positive linear denominators

For a coefficient vector \(y=(y_0,y_{kj})\), set

\[
D(s)=\prod_kL_k(s)>0,
\quad
P_y(s)=y_0D(s)+\sum_{k,j<n-1}y_{kj}z^k_js_j
\prod_{l\ne k}L_l(s).
\]

Direct cancellation gives \(P_y(s)=D(s)\,y\cdot\phi(s)\).
If all coefficients of this homogeneous degree-p polynomial are
nonnegative, then \(y\cdot\phi(s)\ge0\) for every positive row.
Together with \(y\cdot H<0\), this contradicts the positive-mixture
identity and excludes the proposed orbit data.

One can multiply by any known positive polynomial, such as
\((\sum_js_j)^d\), before requiring nonnegative coefficients.
This only enlarges the certificate search family; it does not
change the sign implication on the positive orthant. Failure to
find a separator in a fixed degree is not proof that a matrix
exists or that the orbit data are feasible.

Each coefficient is linear in \(y\). The certificate search is
therefore a rational LRA query for fixed rational input data.
Its SAT result means a **separator**, not an orbit. An explicit
separator is verified by exact coefficient expansion and exact
target evaluation, so correctness does not depend on trusting
the solver's SAT assertion or storing a solver proof.

## 3. Strictification and simplification

If \(y\cdot H\le-1\) and all polynomial coefficients are
nonnegative, adding \(1/2\) to the normalizing feature coefficient
\(y_0\) makes every coefficient strictly positive: every monomial
of degree p has a positive coefficient in \(D\), since all inputs
are positive. The target becomes at most \(-1/2\).

This gives an open neighborhood of the fixed positive direction
and marginal data in which the same separator still works, by
continuity of finitely many coefficients and of the negative
target value. It does not give a numerical neighborhood radius
without additional explicit bounds.

Exact rational rounding of a strict separator may simplify it
substantially. It must always be followed by rechecking every
coefficient and the target sign. A sparse separator can involve
only a few phases/coordinates; then unused row denominators may
be omitted, reducing the polynomial degree.

[A three-column application](../../3columns/asymmetric_four_state_exclusion/PROOF.md)
reduces an initially quartic nine-feature separator to a quadratic
two-feature certificate, in fact a direct order comparison.
