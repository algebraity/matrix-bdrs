# Positive block-weight exchange

Idea: Agent 1. Analytic audit and writeup: Agent 2. Audit started
**2026-11-16 01:00:37 UTC**. Exact real linear algebra only.
Status: proved mathematically; Lean certification pending.

Let \(B\in\mathbb R^{n\times n}\) be invertible and satisfy
\(\mathbf1^TB=\mathbf1^T\). Let \(w\in\mathbb R_{>0}^n\)
and \(p=Bw\). Let \(b\in\mathbb R^n\) satisfy
\(\mathbf1^Tb=1\), and set \(y=B^{-1}b\).
No positivity assumption on \(y\) is made.

Then \(\sum_i y_i=1\), since
\(\mathbf1^Ty=\mathbf1^TBy=\mathbf1^Tb=1\).
Consequently the finite index set \(I=\{i:y_i>0\}\) is nonempty.
All ratios \(w_i/y_i\), \(i\in I\), are positive, so
\[
t=\min_{i\in I}w_i/y_i
\]
exists and is positive. Define \(w'=w-ty\). For every \(i\in I\),
the defining minimum gives \(t\le w_i/y_i\), hence \(w'_i\ge0\).
For every \(i\notin I\), \(y_i\le0\), so
\(w'_i=w_i-ty_i\ge w_i>0\). An index attaining the finite minimum
satisfies \(w'_i=0\). Therefore
\[
w'\ge0,\quad \min_i w'_i=0,\quad t>0,\qquad
Bw'+tb=Bw-tBy+tb=p.\tag{1}
\]
Moreover
\[
\sum_i w'_i+t=\sum_i w_i-t\sum_i y_i+t=\sum_i w_i.\tag{2}
\]
Thus any positive combination of the old basis columns can be
represented as a nonnegative combination of those columns plus a
strictly positive multiple of the replacement column, eliminating at
least one old column and preserving total weight.

Remove every column whose new weight is zero. All weights of retained
columns, including the replacement column, are then strictly positive.
This removal is essential when translating the identity into a positive
matrix construction: a zero block weight must not be represented as
zero prescribed row masses in the final witness.

## Consequence for rotating BDRS block constructions

Suppose a rotating-cycle construction with \(n\) columns uses \(n\)
full orbit blocks, each having \(n\) rows, with a positive weight
vector \(w\) solving \(Bw=p\). Suppose its block-response columns
sum to one and \(B\) is invertible. If a valid orbit block with
\(d<n\) rows supplies a response column \(b\) summing to one,
equation (1) gives a construction with at most
\[
n(n-1)+d
\]
rows after the zero-weight blocks are removed. The claim uses only
linearity of the orbit constraint in block masses; verifying that a
particular \(B,b,p\) are the correct block responses remains a
separate obligation for the concrete witness.

In particular, a valid uniform one-row orbit block replaces at least
one six-row block in a six-column construction with six full blocks,
giving at most \(5\cdot6+1=31\) rows. This is a generic reduction
lemma, not by itself a certified 31-by-6 counterexample. A concrete
result still needs its exact matrix, positive row and column marginals,
initialization, orbit replay, and the requested orbit certificate.

Repeated exchanges are allowed only after checking the hypotheses for
the new active basis or using a suitable rectangular variant. The
square invertibility hypothesis must not silently be assumed to survive
dropping columns or a tied minimum.
