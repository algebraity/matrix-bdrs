# Exact merging along periodic direction orbits

Agent 2. Analytic derivation began **2026-11-16 04:22 UTC**;
full proof recorded **04:27 UTC**. Agent 1 proposed the six-column
four-cycle search. Agents 2 and 4 independently observed its fixed-column
reduction; Agent 4 supplied the invariant-row compression below.
Agent 4's full independent audit passed at **04:33 UTC**. Lean
formalization remains pending.

All data are strictly positive, with source marginals of equal total. Let
\[
D_K(z)_j=\sum_i\frac{r_iK_{ij}}{(Kz)_i},\qquad
S_K(z)=c/D_K(z).
\]
Assume positive representatives x^t, indexed modulo p, satisfy
\[
z^t=(x^t)^2/x^{t-1},\qquad
S_K(z^t)=\lambda_t x^{t+1},\quad\lambda_t>0.
\tag{1}
\]
Their least projective period is p>1. The two reductions below preserve
this periodic direction sequence, positive equal-total marginals, an
actual original-algorithm realization, and a nonconstant matrix tail.
Neither requires equality of the old kernel columns being merged.

## 1. Merge coordinates constant along the whole direction orbit

Let C be a nonempty subset of columns such that
\(x_j^t=s_j>0\) for every j in C and every t. Replace those columns
by one column labelled *, and define
\[
\bar K_{i*}=\sum_{j\in C}s_jK_{ij},\quad
\bar c_*=\sum_{j\in C}c_j,\quad
\bar x_*^t=1.
\tag{2}
\]
Retain every column outside C and the same row marginal. The new matrix
and marginals are positive and their totals are unchanged. The new input
\(\bar z^t=(\bar x^t)^2/\bar x^{t-1}\) has star coordinate one.
For every phase,
\[
\bar K\bar z^t=Kz^t,
\]
because z_j^t=s_j on C. Thus all retained gradient coordinates are
unchanged, while
\[
D_{\bar K}(\bar z^t)_*
=\sum_{j\in C}s_jD_K(z^t)_j
=\sum_{j\in C}\frac{s_jc_j}{\lambda_t s_j}
=\frac{\bar c_*}{\lambda_t}.
\]
Consequently
\[
S_{\bar K}(\bar z^t)=\lambda_t\bar x^{t+1}
\tag{3}
\]
at every phase, with exactly the same scalar lambda_t.

For any two phases, projective equality of the old representatives is
equivalent to equality of their coordinates outside C: a proportionality
factor must be one by comparison on any positive constant coordinate.
The identical assertion holds for the new representatives by their star
coordinate one. Therefore merging preserves every equality of phase
directions and the least period of the entire direction sequence.

More generally it suffices that the ratios of the coordinates in C
stay fixed over all phases. Normalize each phase by one of them; the
remaining coordinates of C then become positive constants s_j. Homogeneity
of S changes the positive phase scalars in (1), so the same proof applies.

## 2. Actual original starts and exact matrix aggregation

The standard direction realization has actual input
\[
M=K\operatorname{diag}(x^0),\qquad
v^{-1}=x^0/x^{-1}.
\tag{4}
\]
For completeness, set a_-1=a_0=1 and recursively
\(a_{t+1}=\lambda_t a_t^2/a_{t-1}\), extending the phase subscripts
periodically in (1). The cumulative original column factors are
\(Q^t=a_t x^t/x^0\). This follows by substituting in the homogeneous
recurrence for S_M. The actual matrix output at every step is
\[
X^{t+1}=\lambda_t
\operatorname{diag}\big(r/(Kz^t)\big)K\operatorname{diag}(x^{t+1}).
\tag{5}
\]
It is positive and periodic in t. If this matrix tail had a smaller
period, comparing two columns inside any positive row of (5) would give
the same smaller period for the directions x^{t+1}, a contradiction.
Thus its least tail period is p and it cannot converge.

On C the original cumulative factors Q_j^t are all equal to a_t, and
the original auxiliary start is one. Hence the incremental multipliers
v_j^t=Q_j^{t+1}/Q_j^t are equal for all j in C at every step.

Here is a direct original-update merging argument. Whenever a set of
columns has equal auxiliary multipliers at the initial index and every
later index along a trajectory, sum their matrix columns into a single
column and sum their prescribed column masses. Use the common initial
auxiliary value for that column. The row denominators are identical.
If the old common next multiplier is v, then its old column denominators
are c_j/v, and their sum is (sum_C c_j)/v. Thus the new multiplier is
the same v, and the new matrix column is exactly the sum of the old
updated columns. Induction proves this at every step, including the
input matrix. The other matrix columns and multipliers are unchanged.

Moreover the old entries in C have the fixed within-row proportions
\[
X^t_{ij}=\frac{M_{ij}}{\sum_{h\in C}M_{ih}}\,
\bar X^t_{i*}\quad(j\in C).
\tag{6}
\]
They hold initially and persist under common column multipliers and
row scaling. Thus (6) is a continuous linear reconstruction from the
merged trajectory. Matrix convergence, phase equality and least tail
period are preserved in both directions for these trajectories.

Applying this to (4) gives literally
\(\bar M_{i*}=\sum_{j\in C}M_{ij}=\sum_{j\in C}s_jK_{ij}\),
which is the input obtained from (2) by the same realization formula.
Its star auxiliary start is one, and all other start coordinates agree
with (4). No unattained recurrence orbit is being substituted for an
actual initialization.

## 3. Cross-ratios cannot increase

For any rows i,h, the merged row-to-row coordinate ratio is
\[
\frac{\bar K_{i*}}{\bar K_{h*}}
=\frac{\sum_{j\in C}s_jK_{hj}(K_{ij}/K_{hj})}
{\sum_{j\in C}s_jK_{hj}}.
\]
It is a positive weighted mean of old coordinate ratios. Retained
coordinates are unchanged. Thus the maximum coordinate ratio divided
by the minimum, for every row pair, cannot increase. Maximizing over
row pairs proves that the largest matrix cross-ratio cannot increase.
Positive input column scaling in (4) preserves it exactly.

## 4. Merge invariant rows along a permutation orbit

Suppose additionally x^t=P^t x for a column permutation P, so that
z^t=P^t z^0. Let A be a nonempty collection of rows satisfying
\(K_iP=K_i\) individually. Their positive denominators
\(d_i=K_i z^0\) are independent of phase. Put
\[
W=\sum_{i\in A}r_i,\qquad
g=\frac1W\sum_{i\in A}\frac{r_iK_i}{d_i}.
\tag{7}
\]
Then g is positive, P-invariant and satisfies g z^t=1 for every t.
Replace the rows in A by the single row g with marginal mass W.
Its gradient contribution at every phase is
\[
\frac{Wg}{gz^t}=\sum_{i\in A}\frac{r_iK_i}{d_i},
\]
exactly the old contribution. Hence all equations (1), their phase
directions and their positive original realization survive. If a row
permutation implemented column covariance before merging, it still does
after replacing these fixed rows by one fixed row: take the identity
on all invariant rows and keep the old permutation on noninvariant rows. Invariant row masses
and total marginal mass are preserved.

In the matrix-phase formula (5), the new row is the sum of the old
phase rows from A. Conversely each old phase entry in these rows is
recovered by the fixed positive coordinate-dependent proportions
\[
X^{t+1}_{ij}=
\frac{r_iK_{ij}/d_i}{\sum_{h\in A}r_hK_{hj}/d_h}
\,\bar X^{t+1}_{*,j}.
\tag{8}
\]
Thus the exact tails have continuous linear aggregation and reconstruction,
preserving convergence and least period. The new initial row need not
be the sum of the old input rows; (7) specifies its actual positive input
through (4). This is an orbit-preserving construction rather than a
global identity between Sinkhorn maps at every positive input.

The row g is a positive conic combination of old rows. For every column
pair, its coordinate ratio lies between the corresponding old row ratios.
The same positive weighted-mean argument proves that row merging also
cannot increase the largest cross-ratio.

These reductions do not establish that a proposed periodic orbit exists.
They carry any positive exact orbit meeting the stated hypotheses to a
smaller positive actual counterexample, with the initialization proved
above. Outside that orbit the merged and unmerged maps can differ.
