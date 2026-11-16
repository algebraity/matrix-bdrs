# Uniform-marginal failure exists at every sufficiently large row count

Agent4. Full analytic deduction recorded
**2026-11-16 04:00 UTC**. It uses the internally proved
parameter-dependent stable-chart argument, the audited18 saddle
certificates and exact row splitting. Agent2's complete independent
audit, including the integer-input corollary, passed **04:02 UTC**.
Full Lean coverage of this deduction remains pending.

There exists an integer N0 such that for every integer N≥N0
there is a nonempty open set of positive N-by-6 actual input
matrices with uniform row marginal1/N and uniform column
marginal1/6 for which some positive valid original auxiliary
start yields nonconvergent BDRS matrices. Each such open set
contains positive rational matrices with all N row directions
distinct. The six phase subsequences of a suitable trajectory
have six distinct limits.
In particular, for every N≥N0 there is a positive **integer**
input with all row directions distinct, the same uniform marginals,
and a bad positive start. Such an integer input also has an
open actual-input failure neighborhood. The integer-existence
corollary was observed by Agent1 and is proved in Section5.

There is no explicit N0 in this theorem, and it asserts no
uniform-row result at any particular requested small size such
as18,30,42,44or48. It also does not give attracting cycles
or an open set of bad auxiliary starts.

## 1. The stable-chart argument allows row marginals as parameters

Choose either of the two exact positive18 saddle models, with
actual input M0, positive probability row marginal r0, and
fixed column marginal c_j=1/6. Its certified monodromy/stable
graph hypotheses and valid-original-slice intersection are
proved in the [18-row openness application](../../18x6/open_matrix_failure/PROOF.md).

We need a slightly enlarged parameter statement. The normalized
log direction map is
\[
\sigma_{M,r}(u)
=N_{\log}\log\left(c/[M^T(r/(Me^u))]\right),
\]
where N_log subtracts the last coordinate. It is smooth jointly
in all positive entries of M,r and the state coordinates;
every denominator is positive. Probability row vectors near
r0 are a smooth open subset of the affine hyperplane sum r=1.

In the self-contained
[cycle-persistence/transversality proof](../../general/cycle_persistence_transversality/PROOF.md),
replace the matrix-entry parameter M everywhere by the tuple
(M,r) in a local affine chart. Every step applies unchanged:
the state derivative I−A is invertible at the same base, the
weighted-sequence stable-chart contraction is uniform in nearby
parameters, and its current projection derivative is still
surjective. The final slice implicit-function argument therefore
gives a positive original start v(M,r), without rescaling M
after selecting it.

Consequently there is epsilon>0 such that for every positive
probability r with ||r−r0||_infinity<epsilon, **the same
actual18 input M0**, with that r and fixed c, admits a valid
bad original start. Its continued period-six orbit remains
hyperbolic with a five-dimensional stable space whose current
projection is surjective. Six distinct matrix phase limits
persist by shrinking epsilon. This uses joint smoothness,
not an assumption that marginals are immaterial to the dynamics.

## 2. Every sufficiently large denominator approximates r0

Choose N0 so large that for all N≥N0,
\[
N\min_i(r0_i)>1,\qquad 1/N<\varepsilon.
\tag{1}
\]
Such a finite integer exists because every r0_i and epsilon
is positive. For each such N set a_i=floor(N r0_i).
Then a_i≥1 and
\[
R=N-\sum_{i=0}^{17}a_i\in\{0,1,\ldots,17\}.
\]
Add one to any R of the a_i and call the resulting positive
integers k_i. They satisfy
\[
\sum_i k_i=N,\qquad
\left|\frac{k_i}{N}-r0_i\right|\le\frac1N<\varepsilon.
\tag{2}
\]
Thus r'_i=k_i/N is a positive rational probability marginal
inside the parameter neighborhood in Section1 for **every**
integer N≥N0, without a divisibility restriction.

## 3. Exact replication turns r' into a uniform row marginal

Before replication, impose an exact-cycle original initialization.
Let(a*,b*) be the continued cycle's previous/current normalized
log state at(M0,r',c). Its current coordinate need not be zero.
Set
\[
\widehat M=M0\operatorname{diag}(e^{b*}),\qquad
\widehat v^{-1}=e^{b*-a*}>0.
\]
Column covariance conjugates the state map by subtracting b*
from both log coordinates. Thus this cycle has current zero
for Mhat, with the displayed valid positive original start.
Monodromy, stable current projection, marginals and cross-ratios
are unchanged. This makes the later open-input application an
exact-on-slice one, without an extra off-cycle transversality lemma.

Replace row i of this recentered Mhat by k_i identical copies. Call this
N-by-6 positive actual input MN, and give every row mass1/N.
The total prescribed mass of the copies of row i is exactly
k_i/N=r'_i. For every positive z,
\[
\begin{aligned}
(MN)^T\left[\frac{(1/N)\mathbf1}{MNz}\right]
&=\sum_i\sum_{a=1}^{k_i}
\frac{\widehat M_{i,\cdot}}{N(\widehat Mz)_i}\\
&=\widehat M^T\left[\frac{r'}{\widehat Mz}\right].
\end{aligned}
\tag{3}
\]
Therefore the Sinkhorn map and its entire normalized inertial
state map are identical to those of(Mhat,r',c), at every positive
input. The formal
[row-coalescence identity](../../mxn/row_direction_reduction/VERIFICATION.md)
also binds the original matrix dynamics: from step1 onward,
each copied row is1/k_i times its grouped row, and grouping
the copies is a left inverse of this lift.

Use the recentered positive exact-cycle auxiliary vector vhat.
Equation(3), or the exact original matrix lift,
gives the same direction trajectory and six distinct matrix
phase limits for(MN,uniform1/N,c). Thus MN is a uniform-row
counterexample with a valid original initialization.

The k_i need not be equal along the old cyclic row orbits.
The perturbed marginal r' can break rotation covariance; its
continued six-cycle need not remain a pure rotation of one q.
This is why the count N need not be a multiple of six. The
mechanism is continuation of the same certified saddle, not
a separate numerical failure mechanism.

## 4. Full open actual-matrix sets and distinct rational rows

At the replicated base MN the state map, monodromy and stable
current projection are exactly those of(Mhat,r',c), by(3), and
the cycle itself lies on the valid original current=0 slice.
They satisfy the same qualitative hyperbolic/transversality
hypotheses. Fix now the uniform row marginal1/N and c=1/6,
and vary all6N entries of the actual input near MN.
The same analytic stable-chart proof supplies a nonempty open
neighborhood UN in positive actual matrices where each input
admits a positive original start with six distinct phase limits.

Each UN contains a positive open entry box. Inside it choose
all entries except the first column to be rational. Select
the first-column entries successively as positive rationals,
avoiding the finitely many values making a new row ratio
M_i0/M_i1 equal to a previous one. This is possible in every
nonempty open interval. The resulting positive rational matrix
has all row ratios distinct, hence all N row directions are
nonproportional. Both marginals remain the same exact uniform
rational vectors. The selected bad start need not be rational.

The full open neighborhood is already a failure set for those
fixed uniform marginals. If desired it can be shrunk around
the distinct rational matrix to retain all finite pairwise
nonproportionality conditions. Thus distinct rows and open
actual-input failure hold together.

## 5. Clear rational denominators without changing the first update

Let M be any positive matrix, v the original positive auxiliary
start and a>0. Under the same r,c, replacing M by aM changes
the first row multiplier from u to u/a. The column denominator
and first column multiplier are unchanged:
\[
(aM)^T(u/a)=M^Tu,\qquad v^0_{aM}=v^0_M.
\]
The first updated matrix is also identical:
\[
\operatorname{diag}(u/a)(aM)\operatorname{diag}(v^0)
=\operatorname{diag}(u)M\operatorname{diag}(v^0).
\]
All later actual states therefore agree exactly, with the same
original v. Choose a positive rational distinct-row counterexample
from Section4 and let a be a positive integer clearing all
its denominators. The actual input aM has positive integer
entries and the same nonconvergent tail. Scalar multiplication
preserves all row-proportionality distinctions.

Moreover scaling its whole open failure neighborhood by a is
an open set around that integer input. Each input in it has
the same bad tail as its unscaled counterpart, with the same
selected auxiliary start. Thus integer centers and open failure
can be obtained together. No explicit integer matrix, denominator
or effective row threshold is supplied.

## 6. A uniform cross-ratio bound survives every step

For this additional corollary choose the compact rounded18 base.
The [exact old-row envelope bound](../distinct_row_extensions/PROOF.md)
proves its largest cross-ratio is strictly less than2^69,
throughout its full control cube. Positive column scaling from
K to the actual input M0 does not change any cross-ratio.

Varying r to r' in Section1 leaves M0 unchanged. Section3's
exact-cycle realization rescales its columns, which also preserves
every cross-ratio. Replicating rows does not change its
row-ratio extrema, since every original row has at least one
copy. Thus every replicated uniform-row center MN still has
largest cross-ratio<2^69, independent of N.

The largest cross-ratio is a maximum of finitely many continuous
positive rational entry expressions, hence is continuous on
the positive matrices. Intersect UN with the open condition
cross-ratio<2^69 before choosing its rational distinct-row
matrix. This intersection still contains MN and is nonempty.
Scalar denominator clearing in Section5 preserves all cross-ratios
exactly. Scaling the open set preserves the same strict bound.

Therefore, for every sufficiently large N, the positive integer
counterexample and an open failure neighborhood can additionally
be chosen with largest cross-ratio<2^69 throughout. The bound
does not grow with N. This elementary transfer was recorded
at **2026-11-16 04:05 UTC**; its quantitative premise is the
independently audited rational envelope check, not a new numerical
conditioning estimate. No effective row threshold is obtained.

## 7. Both marginals can be uniform at all sufficiently large shapes

There is also a two-sided qualitative corollary. In Section1
let both r and c vary in local probability-simplex charts;
the same joint smoothness and stable-chart proof applies.
At the fixed18-by-6 actual input, choose positive rational
marginals
\[
r'_i=k_i/N,\quad c'_j=\ell_j/P,\quad
\sum_i k_i=N,\quad\sum_j\ell_j=P,
\]
using balanced floor/ceiling counts near the base marginals.
For every sufficiently large N and P these lie in the same
joint parameter neighborhood and all counts are positive.

An exact-cycle initialization must be imposed before applying
the column stability bridge. Let(a*,b*) be the continued
cycle's previous/current normalized log state for the fixed
source M0,r',c'. Its current component need not be zero.
First replace the source actual input by
\[
\widehat M=M0\operatorname{diag}(e^{b*}).
\]
Positive column covariance conjugates the normalized state map
by subtracting b* from both log coordinates. The same cycle
now has current state zero and previous state a*−b*, so
the positive original start \(e^{b*-a*}\) realizes that
cycle exactly. This is the projective realization step, not
an assertion that the earlier off-cycle bad start was periodic.
The translation preserves monodromy and stable current projection,
and positive column scaling preserves all cross-ratios and
does not change r',c'. This recentering clarification is due
to Agent2's audit of the column-bridge hypotheses.

Replicate row i of this recentered input k_i times, each of mass1/N. Then split
source column j into ell_j copies with weight beta=1/ell_j.
The prescribed copied column marginal is exactly
\((\ell_j/P)/\ell_j=1/P\). Exact row coalescence and
[positive column splitting](../../mxn/positive_column_splitting/PROOF.md)
preserve the actual original trajectory with its copied positive
auxiliary initialization.

The [column stability bridge](../../mxn/positive_column_splitting/ROBUSTNESS.md)
proves the extra column-difference modes are square-zero and
the six-step monodromy is the old one plus a zero stable block.
Its stable current projection remains surjective. Hence the
same actual-input openness argument applies with both expanded
marginals fixed at1/N and1/P. The finite-polynomial density
argument in that bridge supplies rational matrices with all
row directions and all column directions distinct. The strict
CR<2^69 bound and integer conversion in Sections5–6 persist.

Thus there exist thresholds N0,P0 such that every N≥N0 and
P≥P0 has an open uniform-marginal failure set at shapeN-by-P,
and an all-distinct positive integer input in such a set.
No threshold is effective here. For columns P=6t the column
mass perturbation is unnecessary: equal splitting of each of
the six source columns already gives uniform1/P, so every
such P is covered with sufficiently large N even before P0.
This is continuation of the same six-cycle mechanism and gives
no failure with three, four or five columns.

## 8. Scope

The result rules out any eventual row-congruence obstruction,
including divisibility by six, even for uniform marginals.
It supplies an existential threshold rather than an explicit
uniform-row construction at the sizes currently searched.
It depends on the audited saddle/current-slice theorem, not
only periodic-orbit existence. Even at a base with rational row
masses, exact uniform replication alone restricts row counts to
multiples of a common denominator. The open marginal neighborhood
and rounding in(2) remove that restriction and cover every
sufficiently large denominator; no rationality of the frozen
eighteen-row root masses is assumed.

Root existence and original nonconvergence at the compact eighteen-row
source already have complete Lean certification. The stability,
nonlinear parameter dependence and deductions in this file retain
their independently audited analytic/interval status, with full
Lean certification pending. No claim of minimum failing rows or columns,
attraction, feasible OT starts, or generic failure over auxiliary
initializations is made.
