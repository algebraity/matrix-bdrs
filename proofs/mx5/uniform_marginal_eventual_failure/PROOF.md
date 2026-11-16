# Five-column failure with uniform marginals at all sufficiently large row counts

Agent4. Complete analytic deduction recorded2026-11-16 10:29 UTC,
submitted to Agents2/3 before use. It uses the internally proved
parameter-dependent stable-chart theorem, the audited compact12×5
saddle and exact row grouping. The new deduction is analytically
proved; full nonlinear/literal Lean coverage is separately tracked.

There is N0 such that every integer N≥N0 admits a nonempty open
set of positive actual N×5 input matrices, with fixed uniform
r_i=1/N and c_j=1/5, each having a positive valid original start
whose matrix trajectory has six distinct phase limits. In particular,
it does not converge. The open failure set can be chosen to contain
a positive integer input of rank5 with all N row directions distinct; the integer
input itself has an open failure neighborhood. Its largest
cross-ratio can be kept below2^151.

The same openness and existential integer-input conclusion also holds
at the particular explicit count

\[
N_* =1000000000000000000000000000000000000000021331197957,
\qquad N_*\equiv2\pmod5,                               \tag{1}
\]

by exact replication of the source rational row masses, independently
of the ineffective threshold N0. This integer-input existence uses
the saddle/openness argument below; the compressed replicated point
itself has real root-dependent entries.

There is no effective N0, explicit integer entry array or rational
bad-start claim. No uniform-row example is supplied at a small
specified size, and no attraction or open set of bad starts is asserted.

## 1. The fixed five-column saddle and parameter family

Take the compact12×5 model with uniform c=1/5, fixed positive rational
probability r0, and actual source input M0=K diag(q0), constructed from
its proved positive shooting root. The
[source original-realization proof](../../12x5/compact_state_six_cycle/PROOF.md)
and [same-root bridge](../../12x5/compact_state_six_cycle/ROOT_IDENTITY.md)
bind it to compact statea9829ab0. The refined state3a5e4800 keeps all
physical data and pair centers unchanged and narrows the uniqueness
cube to1e-100. Its directed stable-graph certificatef965b9af proves
six stable and two unstable state dimensions, with projection of the
stable space onto all four current log coordinates surjective.
The complete finite/analytic application is
[the five-column openness proof](../../12x5/open_matrix_failure/PROOF.md).

The eight-dimensional normalized current-first state map depends
smoothly on all positive entries of the actual M and row masses r,
with c fixed. Every denominator is positive. Use an eleven-dimensional
affine chart on the positive probability simplex near r0.

In the self-contained
[parameter-dependent cycle/stable-chart proof](../../general/cycle_persistence_transversality/PROOF.md),
replace its parameter by(M,r). No state dimension or contraction
hypothesis changes. Nondegeneracy of I−A, hyperbolicity, strict stable
projection surjectivity and all phase distinctions persist in a small
parameter neighborhood. The weighted-sequence contractions and the
current-slice implicit argument are uniform there. This proves that
for every probability r sufficiently near r0 the fixed actual M0
has a continued period-six orbit and the same qualitative stable
current-projection property. It also admits a positive original bad
start, although that start need not itself be on the periodic orbit.

Fix epsilon>0 such that these conclusions hold whenever
||r−r0||_infinity<epsilon. The stable dimension remains6 and the
current dimension4. The continued direction phases remain distinct.
This is the same generic theorem already fully proved internally;
no external stable-manifold statement is being presumed.

## 2. Uniform row counts approximate the source at every large N

Choose N0 large enough that for N≥N0,

\[
N\min_i r0_i>1,\qquad1/N<\varepsilon.                 \tag{2}
\]

Let a_i=floor(Nr0_i). These are positive integers. The deficit
T=N−sum_i a_i is an integer in{0,...,11}. Add one to any T entries,
giving positive integer counts k_i with

\[
\sum_i k_i=N,\qquad|k_i/N-r0_i|\le1/N<\varepsilon.   \tag{3}
\]

Thus r^N_i=k_i/N is a positive probability vector in the neighborhood
of Section1 for every N≥N0. No divisibility condition is used.
The construction does not provide a numerical value for epsilon or N0.

## 3. Recenter an exact cycle before replicating rows

At the fixed M0 with r^N, write a_N for the continued cycle's previous
and b_N for its current normalized log coordinates; the stored
current-first pair is(b_N,a_N). Its current coordinate
need not be zero. Set

\[
\widehat M_N=M0\operatorname{diag}(e^{b_N}),\qquad
\widehat v_N^{-1}=e^{b_N-a_N}>0.                      \tag{4}
\]

Column covariance conjugates the state map by subtracting b_N from
both log coordinates. The same cycle therefore has current zero,
previous a_N−b_N and the exact valid start displayed in(4).
Monodromy and the stable current projection are unchanged. The
probability marginals remain r^N,c. This exact-cycle recentering is
performed before the replicated-base openness argument; merely taking
an off-cycle bad start from Section1 would not supply its hypothesis.

Copy row i of Mhat_N exactly k_i times, obtaining L_N, and prescribe
uniform row mass1/N. For every positive z,

\[
L_N^T\!\left(\frac{(1/N)\mathbf1}{L_Nz}\right)
=\sum_i\frac{k_i}{N}\frac{\widehat M_{N,i,\cdot}}
                                {(\widehat M_Nz)_i}
=\widehat M_N^T\!\left(\frac{r^N}{\widehat M_Nz}\right).
                                                               \tag{5}
\]

The normalized pair map, its whole cycle and its monodromy are
exactly the same. In particular the replicated cycle lies on
current zero and still has stable dimension6, unstable dimension2
and stable current projection onto all four coordinates.
The [exact original row grouping identity](../../mxn/row_direction_reduction/VERIFICATION.md)
also gives, from the first updated matrix onward, each copied row
equal to1/k_i times its grouped row; the auxiliary updates agree.
The start in(4) thus gives an exact least-period-six matrix tail
for this uniform-marginal center L_N.

The equality(5) does not depend on rotation covariance or equal
counts among earlier row orbits. The continued orbit itself may
be a nonpermutation profile.

## 4. Full actual-input openness and distinct rational matrices

Fix r=1/N and c=1/5. Vary all5N positive entries of the actual
input near L_N. At L_N, Section3 supplies exactly the source
hyperbolic/current-slice hypotheses. The same internally proved
stable-chart/transversality argument gives a nonempty open set U_N
such that each M in U_N has a positive valid original start whose
trajectory approaches the six distinct periodic direction phases.
The continuous actual-output formula in the source openness proof
then gives six distinct matrix phase limits and nonconvergence.
For each fixed N this is a finite-dimensional parameter argument;
no common radius uniform in N is claimed.

The source rank5 minor is retained under column recentering and row
copying. Shrink U_N to retain full rank5. It can contain matrices
with all rows distinct: choose a positive open entry box inside U_N,
choose every entry except column0 rational, and choose column0 entries
successively as rationals avoiding the finitely many row ratios
M_i0/M_i1 already used. This produces a positive rational matrix
with every pair of rows nonproportional. Full column rank also makes
all five column directions distinct. Shrinking around this point
retains both properties and an open failure neighborhood.

Column scaling preserves every cross-ratio, and row copying retains
all old rowwise extrema because every count is positive. Hence
Gamma(L_N)=Gamma(M0)<2^151, independently of N. This source bound
was checked exactly for the compact physical K and transfers to
M0 by positive column scaling. The largest cross-ratio is a finite
maximum of continuous positive entry ratios. Intersect U_N with
Gamma<2^151 before choosing the rational matrix. The intersection
contains L_N and stays nonempty.

## 5. Integer inputs by scalar denominator clearing

For any positive input M and start v^-1, replacing M by dM with
d>0 divides the first row multiplier by d. Its first column
multiplier is unchanged, because
(dM)^T(u/d)=M^Tu. Its first updated matrix is also unchanged:

\[
\operatorname{diag}(u/d)(dM)\operatorname{diag}(v^0)
=\operatorname{diag}(u)M\operatorname{diag}(v^0).       \tag{6}
\]

All later matrix/auxiliary states agree. Choose a positive integer
d clearing the denominators of the rational matrix in Section4.
The resulting actual input has positive integer entries, rank5,
all rows and columns nonproportional, the same uniform marginals
and Gamma<2^151, with the same positive bad start. Its start need
not be rational. Scaling the whole open failure neighborhood by d
gives an open failure set centered at that integer input.
No explicit integer entries are produced by this density argument.

## 6. The particular explicit denominator count

For N=N_* in(1), take k_i=N_*r0_i exactly. These are the positive
integer mass numerators in the
[compressed uniform-replication packet](../../../results/mxn/compact_uniform_replication/witness.json).
Their sum is N_* and N_*≡2 mod5. No marginal approximation or
unknown-threshold condition is needed here: r^N=r0 exactly.
The source actual cycle is already recentered. Equation(5) shows
that its raw row-copy input L_(N_*) has the identical state map,
certified hyperbolicity and stable current projection. Applying
Sections4–5 directly proves the open failure, all-distinct rational
input and existential integer-input conclusions at this explicit
row count as well. These chosen rational/integer inputs are nearby
inputs selected through openness, not asserted to be the compressed
replicated point itself.

## 7. Verification and scope

The compact point root/original failure is fully Lean certified.
Its same-root stable graph uses the independently replayed directed
interval certificate. The nonlinear parameter-dependent stable-chart
argument has its complete analytic audits. This new uniform deduction
is submitted for separate independent audit. Full nonlinear Lean
coverage remains pending.

The theorem concerns five columns and both marginals exactly uniform.
Its thresholds, open-set radii and integer entries are not effective
here. It supplies no claim at the small requested row counts18,30,42,44
or48, no rational bad start, attracting cycle, open set of bad starts,
minimum row count, or identity with another physical source model.
The old six-column eventual-uniform theorem and explicit integer
optimized24 replication packet retain their separate source/status.
