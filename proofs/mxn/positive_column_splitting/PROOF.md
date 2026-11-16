# Exact positive column splitting in the original BDRS algorithm

Agent 2. Full analytic proof recorded **2026-11-16 04:07 UTC**;
Agent 4's full independent audit passed at **04:07:45 UTC**.
This is an elementary identity for the original algorithm. It uses no
periodic-orbit approximation or external theorem. The copied-start
all-time original identity, phase equality and ordinary convergence
equivalence now have complete Lean verification:
[VERIFICATION.md](VERIFICATION.md). The separate unconditional
all-shape point families are verified in
[ALL_SHAPES_VERIFICATION.md](ALL_SHAPES_VERIFICATION.md), with
[Agent2's full source/hash audit](../../../results/mxn/positive_column_splitting/AGENT2_LEAN_AUDIT.md).
The wider arbitrary-expanded-start/all-start equivalence, balanced
target, contrast and rank statements below retain their separate
analytic scope.

Let I and J be finite nonempty row and column sets, M a positive I-by-J
matrix, and r,c positive marginals with equal total. For each j choose a
finite nonempty copy set A_j and positive numbers beta_ja with
sum_a beta_ja=1. Form columns indexed by pairs (j,a), and set
\[
M'_{i,(j,a)}=\beta_{ja}M_{ij},\qquad
c'_{(j,a)}=\beta_{ja}c_j.
\tag{1}
\]
Keep the same row marginal r. These data are positive and have the same
total marginal mass as the original data.

Given an arbitrary positive original start v^{-1}, use the copied start
\(v'^{-1}_{(j,a)}=v^{-1}_j\). Then at every step k≥0 the original BDRS
algorithm satisfies
\[
u'^k_i=u^k_i,\qquad v'^k_{(j,a)}=v^k_j,\qquad
X'^k_{i,(j,a)}=\beta_{ja}X^k_{ij}.
\tag{2}
\]
In particular, convergence and every exact tail period are preserved.
The maximum cross-ratio and all distinctions between row directions
are preserved as well.

## 1. Direct induction in the original algorithm

Recall the updates
\[
u^k=r/(X^kv^{k-1}),\quad
v^k=c/((X^k)^Tu^k),\quad
X^{k+1}=\operatorname{diag}(u^k)X^k\operatorname{diag}(v^k).
\]
At k=0 the matrix relation in (2) is (1), and the auxiliary vectors
are related by the chosen copied initialization. If the matrix relation
and the auxiliary relation at the preceding index hold, then
\[
\sum_{j,a}X'^k_{i,(j,a)}v'^{k-1}_{(j,a)}
=\sum_jX^k_{ij}v^{k-1}_j\sum_a\beta_{ja}
=(X^kv^{k-1})_i.
\]
Thus u'^k=u^k. The expanded column denominator is
\[
\sum_iX'^k_{i,(j,a)}u'^k_i
=\beta_{ja}\sum_iX^k_{ij}u^k_i,
\]
and its prescribed marginal is beta_ja c_j. Cancelling the positive
factor beta_ja gives v'^k_(j,a)=v^k_j. Substitution in the last update
gives the matrix relation at k+1. This proves (2) for all k, without
passing through cumulative scaling directions.

## 2. Equality of phases, convergence and arbitrary expanded starts

Define a linear lift L and a linear aggregation P by
\[
(LX)_{i,(j,a)}=\beta_{ja}X_{ij},\qquad
(PY)_{ij}=\sum_aY_{i,(j,a)}.
\]
They obey PL=Id. They are continuous in these finite-dimensional spaces.
Consequently LX=LY exactly when X=Y, and a sequence LX_k converges
exactly when X_k converges. The same equality equivalence proves that
the least period of any exact periodic tail is unchanged. Moreover any
distinct limiting phases of a trajectory remain distinct after the lift.
If X_* is the (r,c)-balanced positive diagonal scaling of M, then LX_*
is a positive diagonal scaling of M' with row marginal r and column
marginal c'; hence it is the corresponding balanced target. Thus the
convergence equivalence also holds with precisely the problem's target
scaling as the prescribed limit.

There is a stronger all-start statement for the data (1). For an arbitrary
positive expanded start w^{-1}, put
\[
\bar v^{-1}_j=\sum_a\beta_{ja}w^{-1}_{(j,a)}>0.
\tag{3}
\]
At the first step, M'w^{-1}=M bar-v^{-1}. Hence the row multipliers
are the original ones for this start. The same cancellation as above
gives v'^0_(j,a)=v^0_j and X'^1=LX^1. Induction then gives (2) from
the first updated matrix onward. Thus every expanded positive start
corresponds to a positive original start by (3), and every original
start is obtained by repeating it. In particular, convergence from
every positive start holds for (M,r,c) if and only if it holds for
(M',r,c').

The matrices are lifted already at k=0. For the arbitrary expanded
initialization in (3), the auxiliary vectors become copies at k=0
after their first update; they need not have been copies initially.

## 3. Cross-ratios and row directions

For any rows i,h and any two expanded columns (j,a),(ell,b),
\[
\frac{M'_{i,(j,a)}M'_{h,(\ell,b)}}
{M'_{i,(\ell,b)}M'_{h,(j,a)}}
=\frac{M_{ij}M_{h\ell}}{M_{i\ell}M_{hj}}.
\]
Every original pair of columns has at least one copied pair. Therefore
the maximum cross-ratios are exactly equal. Each expanded column is
proportional to its source column, so no new distinct column direction
is introduced.

If two original rows are proportional, their lifted rows plainly are.
Conversely, if M'_i=lambda M'_h for a positive lambda, aggregating the
copied columns gives M_i=lambda M_h. Thus the lift preserves precisely
which row pairs are proportional.

## 4. Consequence for the six-column failures

Start with any failure from the
[distinct-row m-by-6 family](../../mx6/distinct_row_extensions/PROOF.md),
for any fixed m≥18. For every n≥6, split its first column into n−5
copies, with beta=1/(n−5), and retain one copy of each of the other
five columns. Equations (1)–(2) give a positive m-by-n input, positive
equal-total marginals and a valid positive initialization whose actual
matrix tail has exact least period six. All m row directions remain
distinct. The cross-ratio remains less than 2^69.

The new column marginal is 1/[6(n−5)] on each of the first-column
copies and 1/6 on the other columns. It is positive and has total one.
These columns are copied directions, so this result concerns the ambient
matrix shape. It leaves the smallest possible number of failing column
directions open. In particular it proves no failure with three, four
or five columns.

The same identity transfers the stronger separately certified sources:

- The [lower-contrast interval family](../../mx6/distinct_row_extensions/LOWER_CONTRAST.md)
  gives every m≥18,n≥6 with distinct rows and cross-ratio less than 2^66.
- The [exact23 endpoint](../../23x6/reduced_crossratio_absorption/PROOF.md)
  and [rational two-moment family](../../mx6/rational_two_moment_extensions/PROOF.md)
  give every m≥23,n≥6 with distinct rows and cross-ratio exactly 2^64.
- For every m≥24,n≥6 the latter input and all marginals/start can be
  rational. After globally clearing denominators, its input can be
  positive integer with the same start and identical updated matrices:
  scaling M by a>0 divides the first row multiplier by a, leaves v^0
  unchanged, and leaves X^1 and every later state unchanged.

These stronger arithmetic/conditioning consequences retain the source
families' own verification records; they do not transfer a stability
certificate or make those newer families fully Lean-certified.

For a direct uniform-column lift of the uniform six-column marginal,
choose the same number t of copies of every source column, with beta=1/t.
This gives 6t columns, each of mass 1/(6t). Uniform row marginals, if
present at the source, are unchanged. The six-column construction used
above does not itself prescribe uniform row marginals.

The distinct-row extension proof, all-row-count root existence, this
column-lift identity and any robustness statement have separate formal
verification statuses. The induction here establishes the exact
original-algorithm implication analytically.
