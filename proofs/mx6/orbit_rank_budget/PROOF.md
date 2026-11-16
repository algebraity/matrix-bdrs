# Why a generic six-column orbit-interpolation basis needs at least 21 rows

Agent 1 supplied the rank-budget observation; Agent 2 audited and
wrote the proof at **2026-11-16 03:03 UTC**. Exact analytic
method limitation, with full Lean verification pending.
This is not a lower bound on all six-column counterexamples.

## 1. Rotation blocks and their responses

Use six columns, indexed modulo six, and a positive rotation-orbit
row block of least length \(d\in\{1,2,3,6\}\). Its seed is
a positive sequence of least period \(d\), repeated across six
columns, and its rows are its \(d\) distinct cyclic shifts.
Give the block total row mass \(w>0\), divided equally among
its \(d\) rows. For a fixed positive input \(z\), its unit-mass
gradient response is
\[
G_j=\frac1d\sum_{i=0}^{d-1}
\frac{K_{ij}}{(Kz)_i},\qquad
B_j=z_jG_j.
\tag{1}
\]
Every denominator is positive and \(\sum_jB_j=1\).
The response of several orbit blocks with weights \(w_\ell\)
is \(\sum_\ell w_\ell G_\ell\). The standard rotating-cycle
interpolation equation is equivalently \(Bw=p\), where the
columns of \(B\) are (1) and \(p\) is the fixed positive
normalized target determined by the prescribed cycle directions.

Let \(V_d\subset\mathbb R^6\) be the vectors whose coordinates
have period dividing \(d\). Then \(\dim V_d=d\).
The row numerator in (1) has period \(d\), so \(G\in V_d\).
As \(\operatorname{diag}(z)\) is invertible, all dimensions
and independence relations can be computed for the gradient
responses instead of the normalized \(B\) columns.

The two proper-period spaces satisfy
\[
V_2\cap V_3=V_1,\qquad
\dim(V_2+V_3)=2+3-1=4.
\tag{2}
\]
Indeed a vector with both periods two and three must have period
one, as can be checked successively in its six coordinates.
Thus every proper-period response lies in the same four-dimensional
space \(U=V_2+V_3\). Every length-one block has the identical
gradient response \(G=\mathbf1/\sum_jz_j\), so two such
columns are always dependent.

## 2. Minimum cost of independent proper-period columns

If \(k\) proper-period orbit-response columns are linearly
independent, their total number of rows is at least
\[
\begin{array}{c|ccccc}
k&0&1&2&3&4\\\hline
\text{necessary row cost}&0&1&3&6&9.
\end{array}
\tag{3}
\]
These are necessary combinatorial costs, not assertions that every
fixed positive input realizes equality.

For \(k=1\) the cost is at least one. For \(k=2\), two
length-one columns coincide, so at least one length is at least
two, giving cost at least three. For \(k=3\), at least one
length-three column is necessary, since \(V_2\) has dimension
two and contains \(V_1\). If there is just one such column,
the other two must be independent and cost at least three;
if there are two or more, their cost is already at least six,
and the remaining columns cannot reduce it. Thus the total is
at least six.

For \(k=4\), at least two length-three columns are necessary:
one such column plus all of \(V_2\) has dimension at most three.
With exactly two length-three columns, the remaining two must
be independent and cost at least three, giving nine. With at
least three length-three columns, their cost is at least nine
before any remaining column is counted. This proves (3).

## 3. A rank-six basis and its complete cost table

Suppose six orbit-response columns are linearly independent,
and let \(f\) of their blocks have genuine least period six.
Equation (2) implies \(f\ge2\): at most one such vector plus
\(U\) spans at most five dimensions. Every subset of the basis
is independent, so its remaining \(6-f\) proper columns obey
(3). Each full block costs six rows. Therefore:
\[
\begin{array}{c|ccccc}
f&2&3&4&5&6\\\hline
6f+\text{proper cost}&21&24&27&31&36.
\end{array}
\tag{4}
\]
In particular every rank-six orbit-response construction has at
least **21 rows**. For a larger list of blocks, select any six
independent response columns and apply (4); the omitted blocks
have positive row cost and cannot invalidate the lower bound.

The cheapest allowable rank-six pattern is
\((6,6,3,3,2,1)\), total 21. With three full blocks, the
cheapest allowable pattern is \((6,6,6,3,2,1)\), total 24,
which is exactly the pattern of the frozen certified witness.
These arithmetic patterns are not certificates of positive
interpolation or actual cycles.

## 4. What this says, and does not say, about 18 rows

No 18-row rotation construction can have a rank-six block-response
matrix. Thus a search that fixes \(q\), chooses generic seeds,
and tries to solve an invertible six-by-six block-weight system
cannot certify an 18-row example. A successful example with that
row budget would have to tune its seeds and directions so the
target lies in a lower-dimensional response span. Nonlinear
compatibility is essential; this proof does not forbid it.

There is also an exact support compression. If the positive
block responses in an interpolation solution are dependent,
choose a nonzero relation \(\sum_\ell t_\ell B_\ell=0\).
Since every column has coordinate sum one,
\(\sum_\ell t_\ell=0\), so the relation has both signs.
For current positive weights choose
\(s=\min_{t_\ell>0}w_\ell/t_\ell>0\), replace
\(w\) by \(w-st\), and discard zero weights. This preserves
positivity of retained weights, their total, and the interpolation,
while deleting at least one complete orbit block. Repeat until
the retained columns are independent.

This compression changes block masses in general. It retains
strictly positive row marginals on every surviving row and the
common total mass. It is not asserted to preserve the original
row-mass vector or globally uniform row marginals.

Consequently a hypothetical rotating counterexample with at most
20 rows has an equivalent positive interpolation using at most
five independent orbit blocks, of no greater total row cost.
Rotational covariance then propagates the retained interpolation
around the same prescribed cycle, as in the certified cycle proof.
The target may lie in such a span; no probability-zero observation
or failed numerical search is being treated as impossibility.

Three full length-six blocks, total 18, are a particularly
rank-deficient possibility: their span has dimension at most three.
Another natural 18-row pattern is \((6,6,3,2,1)\), with five
blocks and span at most five. The later [18-row construction](../../18x6/seed_parameter_six_cycle/PROOF.md)
realizes the three-full-block route by nonlinear seed/direction tuning.
Its existence certificate is separate from this rank theorem.
The lower bound (4) is on full-rank interpolation bases,
not on BDRS failure or the smallest number of distinct row classes.
