# A period-p two-row failure needs at most p+1 columns

Agent 2. Exact analytic reduction; Lean certification pending.
Recorded **2026-11-16 01:58:01 UTC**. No solver or numerical experiment
is used, and no counterexample is asserted to exist.

## Linear orbit equations in the column masses

Use [the two-row scalar reduction](../row_ratio_reduction/PROOF.md).
After column normalization the base matrix has rows \((k_j)_j\)
and \((1)_j\), where every \(k_j>0\). Fix row-mass ratio
\(\rho=r_1/r_2>0\), common total \(R=r_1+r_2\), and a
positive scalar period-\(p\) orbit \(x_0,\ldots,x_{p-1}\).
The column masses \(c_j>0\), of total \(R\), satisfy
\[
\sum_j c_jV_j(t)=0\qquad(0\le t<p),
\quad
V_j(t)=\frac{(1+k_jx_{t-1})(k_jx_{t+1}-\rho)}
{(1+k_jx_t)^2},
\tag{1}
\]
where time indices are modulo \(p\). This is exactly the
scalar recurrence after multiplication by its positive denominator.
For fixed \(k_j,x_t,\rho\), it is linear in \(c\).

Augment each column response by its mass coordinate:
\(G_j=(V_j(0),\ldots,V_j(p-1),1)\in\mathbb R^{p+1}\).
Then
\[
\sum_jc_jG_j=(0,\ldots,0,R).
\tag{2}
\]

## Positive support elimination

If more than \(p+1\) columns have positive masses, their
vectors \(G_j\) are linearly dependent. Choose nonzero
coefficients \(\alpha_j\) with \(\sum_j\alpha_jG_j=0\).
The final coordinate gives \(\sum_j\alpha_j=0\), so both
positive and negative coefficients occur. Let
\[
\tau=\min_{\alpha_j>0}c_j/\alpha_j>0,\qquad
c'_j=c_j-\tau\alpha_j.
\]
For positive \(\alpha_j\), minimality implies \(c'_j\ge0\),
with equality at least once. For nonpositive \(\alpha_j\),
\(c'_j\ge c_j>0\). Equation (2) and total mass are preserved.
Drop every zero-mass column and repeat. Each step removes at
least one column, while positive total mass prevents all columns
from disappearing. Eventually there are at most \(p+1\)
retained columns, all with strictly positive masses.

The retained ratios \(k_j\), the original row masses, and the
entire scalar orbit \(x_t\) have not changed. Thus all scalar
equations (1) still hold. If the data are rational, all Gaussian
elimination and ratio steps can be performed rationally.

## A nonconstant orbit stays a genuine reachable failure

If all retained ratios equalled one common \(k\), their scalar
map would be the constant \(\rho/k\), forcing every \(x_t\)
equal. Therefore a nonconstant scalar orbit retains at least two
distinct ratios. For the reduced column set define
\[
q^t_j=\frac{c'_j}{1+k_jx_t}.
\]
The map \(x\mapsto[q(x)]\) is projectively injective whenever
two ratios differ, since the ratio of those two coordinates is
a strictly monotone fractional-linear function. Hence the
nonconstant scalar orbit gives a nonconstant projective orbit
of the same minimal period for the reduced positive matrix.

It is realized by original BDRS on
\(K'\operatorname{diag}(q^0)\) with positive initialization
\(v^{-1}=q^0/q^{p-1}\), by the exact realization argument in
the two-row reduction. The original row masses remain \(r_1,r_2\),
and the new positive column masses have the same total \(R\).
Its matrix tail is nonconstant periodic, so it does not converge.

Conversely any nonconstant positive projective periodic orbit
on a two-row matrix with independent rows has the scalar form
used above: after its first image \(q=c/(K^Tp)\), the row-ratio
parameter is unique. If the two rows are proportional there
is no nonconstant orbit, by the rank-one case. Thus every
period-\(p\) two-row counterexample admits a positive two-row
counterexample with at most \(p+1\) columns.

In particular a hypothetical period-four two-row failure can
be sought among at most five columns. The already certified
two-column theorem excludes one and two columns, leaving
three, four or five as the only needed column counts for
this specific period. Nonperiodic failure is outside this
finite-orbit compression theorem.
