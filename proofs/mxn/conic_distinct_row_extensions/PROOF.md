# Explicit distinct-row six-cycle families from the compact nine- and twelve-row models

Agent2, **2026-11-16 UTC**. Full analytic construction, submitted to
Agents3/4 before use. It uses the fully certified compact point data
and the independently audited
[explicit conic-row perturbation theorem](../../general/conic_row_perturbation/PROOF.md).
The new all-size distinct-row extension is analytic; it is not yet
a full Lean family theorem. No stability or implicit-function
theorem is used.

## 1. Two exact source models and finite prerequisites

There are two separate applications:

| Source | Fixed columns | Preconditioner bound N_C | Source control contraction | Resulting row counts |
| --- | --- | --- | --- | --- |
| Compact9×6, shooting9d9561b2 | c_j=1/6 |256|17265631/9765625000000|every m>=9|
| Compact12×5, shooting00013dac | c_j=1/5 |128|63828137/48828125000000|every m>=12|

Write m0,n0 for the source size. In both cases the fixed K,r,c are
positive rational, sum r=sum c=1, the kernel rows sum to one, and
the six rational phase centers s^t have last coordinate one. The
control radius is R=10^-20. The actual normalized shooting residual
F has six times n0-1 controls and satisfies

\[
\|C\|_\infty\le N_C,\quad
\|I-CDF(u)\|_\infty\le\kappa_0\le\tfrac14\quad(u\in Q),
\quad\|CF(1)\|_\infty\le\eta=10^{-30}\le R/16.              \tag{1}
\]

These are the coarser full ENTRY-error bounds, including every
control column. The twelve-by-five constant in the table is the
formal63828137 bound, not its sharper49453137 row-sum alternative.
The complete source proofs are
[compact9×6](../../9x6/compact_state_six_cycle/PROOF.md) and
[compact12×5](../../12x5/compact_state_six_cycle/PROOF.md).
Their literal root/core chains have no interval-root premise.

The source rows k0,k1 have a nonzero minor in columns0/1. Moreover
every old row i>=2 satisfies

\[
\det K_{\{0,1,i\},\{0,1,2\}}\ne0.                         \tag{2}
\]

Thus no such old row belongs to span(k0,k1). Every source row pair
is nonproportional, and the leading n0-row minor is nonzero.

[The standalone prerequisite checker](../../../code/mxn/conic_distinct_row_extensions/check_prerequisites.py)
reconstructs every source physical probability/calibration table,
dyadic center matrix/defect, (1), the complete signed rank/triple
determinants and all old row-pair minors with exact fractions.
It passed **10:02:58.243805–10:02:58.515476 UTC** for9×6 and
**10:02:58.243011–10:02:58.514063 UTC** for12×5:
[nine-row record](../../../results/9x6/compact_state_six_cycle/AGENT2_CONIC_EXTENSION_CHECK.json),
[twelve-row record](../../../results/12x5/compact_state_six_cycle/AGENT2_CONIC_EXTENSION_CHECK.json).
It imports neither an exporter nor another checker. Hash guards
pin the two immutable shooting packets.

## 2. An explicit rational kernel and marginal for every row count

For m=m0 use the source unchanged. Let m>m0 and k=m-m0. Define

\[
b=\min(r_0,r_1)>0,\qquad B=1/b,\qquad
\boxed{W=\frac{Rb}{256N_C}}.                               \tag{3}
\]

All these are explicit rational numbers from the source packet;
W is independent of k. Retain every old kernel row. For l=0,...,k-1
append the rational positive row

\[
t_l=\frac1{l+2},\qquad
\boxed{\ell_l=\frac{k0+t_l k1}{1+t_l}}.                     \tag{4}
\]

Each new row also has sum one. Give the extended kernel K_m the
positive probability row marginal

\[
r^{(m)}_i=(1-W)r_i\quad(i<m0),\qquad
r^{(m)}_{m0+l}=W/k.                                       \tag{5}
\]

Indeed 0<W<1, all masses are positive and rational, and their sum
is (1-W)+W=1. Keep c_j=1/n0. These are exact formulas for a finite
m-row instance, not an infinite expanded matrix.

## 3. A true exact cycle for the explicit new data

Use the source phase centers and the same control cube Q. Let F_m
be the exact normalized shooting residual of K_m,r^(m),c. The
generic conic-row theorem permits positive rescaling of each new
row, so (4) qualifies. Its new-row probability masses are gamma_l=1/k.

For completeness, the proof's mechanism is an exact gradient
comparison, not numerical continuation. Each new row response is
a positive convex combination of the old row0/row1 responses.
If E is the average new-row gradient and D the old gradient, then
theta_j=E_j/D_j lies in(0,B]. The extended gradient equals
D_j(1-W+W theta_j). In source controls, the stochastic log-gradient
identity gives ||grad theta_j||_1<=8B. The old normalized phase
output is at most8 and its control gradient has absolute sum<=64.
Their quotient perturbation gives, uniformly on Q,

\[
\|F_m-F\|_\infty\le16WB,\qquad
\|DF_m-DF\|_\infty\le640WB.                               \tag{6}
\]

These are induced norm bounds; there is no additional control-count
factor. They are independent of the number k and the positive
parameters t_l. Substitution of (3) into (1),(6) yields

\[
\|I-CDF_m(u)\|_\infty
\le\kappa_0+N_C640WB
=\kappa_0+\tfrac52R\le\tfrac{11}{40},                      \tag{7}
\]
\[
\|CF_m(1)\|_\infty\le\eta+N_C16WB
=\eta+R/16\le R/8.                                       \tag{8}
\]

Thus H_m(u)=u-CF_m(u) has contraction constant<=11/40 and maps
Q into the concentric cube of radius
R/8+(11/40)R=2R/5<R. Its iterates are Cauchy and have a unique
fixed point u_m in Q. The source small-defect bound makes C
invertible, so F_m(u_m)=0. The root satisfies

\[
\|u_m-1\|_\infty\le5R/29.                                \tag{9}
\]

All scalar comparisons in (3),(7)--(9) are checked exactly in the
two prerequisite records. This is a certified analytic Banach
construction for every k, not an assumption that a numerical
continuation succeeds. No equality with the old source root is
asserted; the row marginal and kernel size changed.

The source full cubes separate all fifteen phase pairs. Therefore
x^t_m=s^t\odot(u_m)_t are six distinct positive actual directions,
with anchor one. Define the actual input and auxiliary start

\[
M_m=K_m\operatorname{diag}(x^0_m),\qquad
v_m^{-1}=x^0_m/x^5_m.                                     \tag{10}
\]

The complete
[original realization theorem](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean)
applies to these exact phase equations. It gives every original
update, six distinct matrix-tail phases, least period six and
nonconvergence, with all auxiliary factors positive. The equation
solver's contraction does not assert dynamical attraction.

## 4. All rows distinct, retained rank and exactly unchanged contrast

Linear independence of k0,k1 makes the rays k0+t k1 injective in
t. If two such rows were proportional, comparing the two independent
coefficients would force equal t. None for t>0 is proportional to
k0 or k1. By (2), none can be proportional to any other old row
either. Since all t_l in (4) are distinct, K_m has m distinct row
directions. Positive invertible column scaling in (10) preserves
this property for actual M_m.

The source full-column-rank minor is retained. Hence rank K_m and
rank M_m are n0. In particular their n0 columns are independent,
so these fixed-column families also have distinct column directions.

For every pair of columns j,a, the ratio of a new row equals

\[
\frac{k0_j+t k1_j}{k0_a+t k1_a},
\]

a positive weighted average of k0_j/k0_a and k1_j/k1_a. Thus every
new row's ratio is inside the old rowwise interval for that column
pair. All old rows remain present, so both extremes and a largest
cross-ratio attainer are retained. Therefore

\[
\boxed{\Gamma(K_m)=\Gamma(K)=\Gamma(M_m).}                 \tag{11}
\]

The exact finite records identify a source attainer and prove
Gamma(K)<2^179 for compact9×6 and Gamma(K)<2^151 for compact12×5.
Those bounds hold for their entire respective all-row-count families.
They are not claimed to improve the separate24-row2^64 witness.

## 5. Ambient column lifts and limitations

For any n>=n0 choose a surjection g from the n columns onto the
old n0 columns and positive rational beta_a whose sum within each
fiber is one. Replace an input column j by beta_a M_m,ij, its
column mass by beta_a c_j, and copy the auxiliary start. The
exact [column-splitting theorem](../positive_column_splitting/PROOF.md)
intertwines every original update. Its aggregation left inverse
preserves distinct phases, least period and nonconvergence.

This lift preserves row distinction: proportional expanded rows
would, on selecting a positive-weight copy of each old column,
give proportional old rows. It also preserves the largest
cross-ratio, since the beta factors cancel and all old column
pairs occur. The rank remains n0; copied column directions may
repeat. Thus there are exact distinct-row failures at every
m>=9,n>=6 and every m>=12,n>=5 with suitable positive rational
probability marginals, retaining the respective contrast bounds.
At the fixed base column counts the marginals are uniform c6 or
c5. If n is a multiple of n0, equal copying of every column also
gives uniform c_n. Uniform column masses at every other n and
uniform row masses at the small requested shapes are not claimed.

Physical K_m and the marginals are rational, but actual M_m and
the start use a real root and are not asserted rational or integer.
There is no actual-entry openness, hyperbolicity, attraction,
unrestricted row-minimum or new full-family Lean assertion. The
separate formal all-shape point lifts allow duplicated directions;
the distinct-row conclusion here uses the new analytic perturbation
theorem and exact source prerequisites.
