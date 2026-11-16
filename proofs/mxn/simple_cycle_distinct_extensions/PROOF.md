# Full-rank distinct-direction failures at every m>=7,n>=6

Agent2, **2026-11-16 UTC**. Complete qualitative analytic family,
submitted to Agents3/4 before use. It is separate from the explicit
[conic family](../conic_distinct_row_extensions/SEVEN_ROW_SOURCE.md),
which retains the exact source contrast and explicit physical data.
No new numerical search is used.

## 1. The source root is simple

Use the compact seven-row physical model and its full exact
[thirty-control proof](../../7x6/compact_state_six_cycle/PROOF.md).
Its packet SHA256 is
`9b5a94102bf6d2ec9a83f900dd0b875ba788ac3838211380079f218d942e29a8`.
The positive rational K/r/c satisfy c_j=1/6 and probability totals.
The exact root u* lies in the radius10^-20 cube. On that whole
cube the proved induced bound is

\[
\|I-CDF(u)\|_\infty\le39765649/9765625000000<1/2.
\]

Thus DF(u*) is invertible by finite-dimensional geometric-series
algebra. Section2 of the full
[simple-state persistence proof](../../general/simple_periodic_state_persistence/PROOF.md)
then gives I-A invertible for the source six-step normalized
state monodromy. This implication uses no interval-library premise,
approximate eigenvalues or assumed equality with another model.
All six source phases are pairwise distinct.

## 2. Copies at every larger shape

Fix any integers m>=7,n>=6. Copy rows by a surjection g_R onto the
seven old rows, dividing each old mass equally among its copies.
For columns choose a surjection g_C onto the six old columns, beta_h
the reciprocal fiber cardinality, K'_ih=beta_h K_(g_R(i),g_C(h)) and
c'_h=beta_h/6. These are positive rational physical data and
probability marginals. The copied phases are distinct.

Exact row-map equality and the column six-return decomposition
A direct-sum0 prove that I-A' remains invertible. The generic
parameter-contraction theorem therefore supplies an open
neighborhood U of this copied physical kernel in the full
m×n entry space: every K in U has a nearby exact six-cycle with
six distinct current directions, at the fixed copied rational r,c.

Row/column copying preserves all old cross-ratios and creates no
larger ones. The source satisfies Gamma(K0)<2^272 by the exact
[finite prerequisite audit](../../../results/7x6/compact_state_six_cycle/AGENT2_CONIC_EXTENSION_CHECK.json).
Continuity of the maximum of finitely many positive ratios lets
U be shrunk so Gamma(K)<2^272 throughout U.

## 3. Rational full-rank kernels with all directions distinct

This step can be seen directly, without a density assertion about
unspecified exceptional sets. Let D_ij=(i+2)^(j+1), numbering rows
and columns from zero. D has positive integer entries. Every
row-pair minor in columns0/1 and every column-pair minor in rows0/1
is nonzero. Its leading k×k minor, k=min(m,n), is a nonzero
Vandermonde determinant times positive row factors.

Consider K(t)=Kcopy+tD. The leading k×k determinant and every
specified row/column pair minor are polynomials in t. Their
leading coefficients are the corresponding nonzero minors of D,
so none is identically zero. There are finitely many real zeros
in their union. Choose a sufficiently small positive rational t
outside that finite set and with K(t) in U. Then K(t) is positive
rational, has rank k and has no proportional pair of rows or
columns. Its contrast remains<2^272. This is an existence choice;
no explicit t or uniform perturbation radius is claimed.

## 4. Original matrices and exact scope

Continue the exact period-six state at this K(t) and use

\[
M=K(t)\operatorname{diag}(x^0),\qquad v^{-1}=x^0/x^5.
\]

The proved generic realization gives all original positive updates,
six distinct actual matrix phases, least tail period six and
nonconvergence. Positive column scaling preserves rank k, all row
and column directions and contrast. Thus for every m>=7,n>=6
there are positive actual inputs with

* rank min(m,n), with all row and column directions distinct;
* suitable fixed positive rational probability marginals;
* exact six-periodic nonconvergent matrix tails and contrast<2^272.

At n=6 the copied column marginal is uniform; uniform columns
can also be retained when every old column receives the same
number of copies. No uniform marginal prescription for arbitrary
larger shapes is inferred. Actual M and start are root-dependent
real objects, not asserted rational or integer. This proof does
not establish actual-input openness, a small-row lower bound,
dynamical attraction or a stability certificate. Specialized
family Lean closure is separately pending.
