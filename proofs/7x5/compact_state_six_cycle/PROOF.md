# A compact weighted seven-by-five six-cycle from exact shooting data

Agent2, 2026-11-16 UTC. Complete analytic argument before the new
concrete Lean binding. All physical entries, centers and finite
calibration data are exact rationals. The new literal checks and their
independent receipts are separate from this proof; no numerical
conditioning estimate or tropical limit is a premise.

## 1. The exact compact model and its scope

Use the fixed positive rational K,r,c in the
[state certificate](../../../results/7x5/compact_state_six_cycle/interval_certificate.json),
SHA256 `632280120e6c4fb5d2d1224155fe1c8ad1842b0de4554240d6f205458ee24246`.
K has seven rows and five columns. Both r and c are positive probability
vectors. The column marginal c is WEIGHTED, not uniform.

The [shooting packet](../../../results/7x5/compact_state_six_cycle/shooting_packet.json),
SHA256 `3521b4e883816bacd5fe025e06ea2db22815459d1187cb0910701072220a23bd`,
copies exactly this K,r,c and supplies six positive rational normalized
phase centers. Its source state hash is exactly the preceding hash.
The model is defined by these immutable arrays. No equality with the
unrounded tropical guidance, a primary incoming candidate, or a
separately rounded 300-digit model is assumed. Exact row gauges used
in preparation do not by themselves identify roots of different data.

[MODEL_IDENTITY.md](MODEL_IDENTITY.md) proves that zeros of the following
twenty-four-control system are exactly the six normalized actual phase
equations of this same K,r,c:

\[
 F_{tj}(u)=A^t_jG^t_4/G^t_j-u_{t+1,j},\quad
 G^t_j=\sum_iw^t_{ij}/D^t_i,\quad
 D^t_i=\sum_lp^t_{il}u_{tl}^2/u_{t-1,l},\quad j<4.
 \tag{1}
\]

Time is modulo six; the anchor control is one. The p and w tables are
positive probabilities, with 210 entries each. The 24 positive A
entries include the exact ratio c_j/c_4. They obey `A<=2` and
`|A-1|<delta=10^-38`; the exported center defect is smaller still.
There is no exact center-orbit assumption: F(1)=A-1.

## 2. Exact finite estimates and the new rounding interface

Let L=2^64. The shooting packet supplies dyadic posterior approximations
phat,what with entry errors at most 1/(2L), and C=Cint/L. The concrete
calibration uses the looser common error `epsilon=2^-48`.

This model has a fresh nearest-rounding interface at `Lp=2^8192`.
It is separate from every older 512-bit packet. Names such as p512
in a generated source are table identifiers, not a change to the
underlying arithmetic scale. Exact positive denominator, H enclosure,
posterior range, weighted prefactor and A bounds must all be checked
for this new packet. Small numerical posterior estimates alone are
not premises.

The corresponding new finite exports are the center packet
`b4aed5d1a96f8806048352f688a8e559e0dfa906383f6d233603f9f6dd6c2aaa`
and rounding packet
`91022fba97be812c06245dafc640a6aafb1c9ef31c45cf68392fd3928f3a7422`
in the matching result directory. They were produced by Agent3;
filenames retaining an AGENT4 prefix are compatibility names and do
not assert Agent4 authorship or independent review. Peer receipts and
the concrete Lean integer checks must record their own provenance.

The finite C/Jhat/E row-sum checks give

\[
 \|C\|_\infty<64=:N_C,\qquad
 \|I-C\widehat J\|_\infty<10^{-14}<S_0:=10^{-6}.
 \tag{2}
\]

Here Jhat is the same selector-generic center approximation formed
from the 64-bit p/w tables with A replaced by one. With
`Jint=L^2 Jhat` and `Eint=L^3 I-Cint Jint`, (2) is an exact integer
row-sum assertion. No exact inverse identity for C is assumed.

The [generic center-entry estimate](../../general/periodic_state_multiple_shooting/GENERIC_CENTER_ENTRY_BOUND.md)
for seven rows and five columns gives

\[
 |DF(1)_{ab}-\widehat J_{ab}|
 \le4\delta+2\cdot7(2+2\cdot5)\epsilon
 =4\delta+168\epsilon<e_0:=10^{-10}.
 \tag{3}
\]

On Q=[1-R,1+R]^24, R=10^-20, the generic physical derivative theorem
has entry variation at most 8000R. The full twenty-four-column factor
is therefore retained:

\[
 \|I-CDF(u)\|_\infty
 \le S_0+64\cdot24(e_0+8000R)
 =\frac{56328131}{48828125000000}=: \kappa<1/2.
 \tag{4}
\]

For eta=10^-30, the exact center bound gives
`||CF(1)||<=64 delta<eta` and `eta+kappa R<R`.
All fifteen current-phase pairs are strictly separated on the entire
Q. These are finite packet obligations for this particular model;
verification receipts belong to these new data and cannot be copied
from an older seven-row or five-column point.

## 3. Exact root existence from those finite inequalities

Every denominator in (1) is positive on a neighborhood of Q, so F is
continuously differentiable. The map H(u)=u-CF(u) contracts on Q by
(4) and sends Q strictly into itself, by the center displacement and
line-segment integration. The contraction argument gives a unique
fixed point u_star in Q. The bound on `I-C Jhat` in (2) is less than
one, so C Jhat is invertible by a convergent geometric series.
The matrices are square; hence C is invertible and F(u_star)=0.

The same argument gives the useful displacement bound

\[
 \|u_{star}-1\|_\infty
 \le\frac{\|CF(1)\|_\infty}{1-\kappa}
 <\frac{\eta}{1-\kappa}<2\cdot10^{-30}.
 \tag{5}
\]

This is contraction of an equation-solving map. It proves neither
dynamical attraction of the BDRS cycle nor a stable-manifold property.
The proof is the existing general finite-Newton/shooting argument,
with its literal premises discharged by the new exact finite checks.

## 4. Same-model actual original initialization and every update

Set x^t_j=s^t_j*u_star,tj, with anchor x^t_4=1, and
`z^t=(x^t)^2/x^(t-1)`. By the exact weighted model identity,

\[
 S_K(z^t)=\lambda_t x^{t+1},\qquad
 \lambda_t=[S_K(z^t)]_4>0.
 \tag{6}
\]

The actual original input and auxiliary start are

\[
 M=K\operatorname{diag}(x^0),\qquad
 v^{-1}=x^0/x^5.
 \tag{7}
\]

All entries are positive, and the marginals are exactly the fixed
positive rational r and weighted c above. For a_-1=a_0=1 and
`a_(t+1)=lambda_t*a_t^2/a_(t-1)>0`, substitution in both original
updates gives for every t>=0

\[
 v^t=(a_{t+1}/a_t)x^{t+1}/x^t,\qquad
 X^{t+1}=\lambda_t\operatorname{diag}(r/(Kz^t))
                  K\operatorname{diag}(x^{t+1}).
 \tag{8}
\]

The complete induction and period bridge are the
[general original realization](../../general/projective_cycle_realization/PROOF.md).
Neither a free reachability hypothesis nor equality of phase gauges
is required. Positive common auxiliary factors may drift; they cancel
from the actual matrices in (8).

The six positive normalized phase directions are pairwise distinct by
the full-cube separations. If two actual matrix phases in (8) agreed,
ratios within any positive row and cancellation of K would force their
right factors proportional. Their anchors would then make the current
directions identical, a contradiction. Thus there are six distinct
actual matrix-tail phases, least tail period six and nonconvergence.
No period-six equality at update zero is needed.

## 5. Separate identity and formal scopes

The actual M and start in (7) depend on the real root and are not
asserted rational or integer. Rank and row-direction distinctions
require their own exact fixed-data checks and are not premises of
this base proof. Stability, openness and unrounded-source root identity
are not inferred. Standard positive row/column copying would give
larger-shape analytic examples with suitable positive marginals and
possibly repeated directions; this file does not claim a new formal
copy-family theorem or uniform larger marginals.

[ROOT_IDENTITY.md](ROOT_IDENTITY.md) proves the separate criterion
identifying this twenty-four-control root with the SAME 63228012
eight-state root, once its exact center-ratio containment check is
recorded. The base root existence and actual failure proof above does
not require that optional identification. Common K,r,c alone would
not identify roots. There is no identity with another compact model,
the separate 300-digit candidate or unrounded tropical guidance.

The concrete top is intended to construct a positive actual M/start
at these fixed positive probability r,c, six distinct actual matrices,
least period six and nonconvergence. The new specialized Lean and
literal-packet audit status must be recorded separately. An older
counterexample's compiled theorem or finite receipt cannot be reused
as a literal binding of these new arrays.
