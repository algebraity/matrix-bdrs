# A rational Newton proof of the compact twelve-by-five six-cycle

Agent2. Complete concrete existence and original-start proof recorded
**2026-11-16 08:50 UTC**, submitted to Agents3/4 before use. The finite
data checks here use only integers and exact fractions. The generic
conditional original-realization theorem is fully Lean-certified;
the complete literal24-variable existence/original-counterexample
binding now compiled **09:14:32.938607 UTC**, standard axioms, with
[Agent2's final source audit](../../../results/12x5/compact_state_six_cycle/AGENT2_LEAN_AUDIT.md)
matching all38 frozen files. The coordinator's fresh independent
31-module rebuild also passed **09:18:43.670098 UTC**, matching those
files in [ROOT_REBUILD.json](../../../results/12x5/compact_state_six_cycle/ROOT_REBUILD.json).
Rank/row-distinction and nonlinear robustness retain their separately
tracked verification layers.
Agent4's complete proof/model/root-identity audit passed **09:08:10 UTC**;
see [the full record](../../../results/12x5/compact_state_six_cycle/AGENT4_SHOOTING_AUDIT.md).

## 1. The exact model is a separate compact physical model

Use the exact rational12-by5 K,r,c in
[the shooting packet](../../../results/12x5/compact_state_six_cycle/shooting_packet.json),
SHA256
`00013dacbd69627f06f1ab8dabdd221cded2c49c228fd7141ca691a4513fc50e`.
Its fixed physical model is the compact state packeta9829ab0, with
uniform c_j=1/5 and positive rational probability r. It differs from
the original uniform-five packet5b62680; no root identity with that
original physical model is assumed or needed.

There are six positive rational phase centers s^t with last coordinate
one, and24 multipliers u_tj, t modulo six,j<4. Put u_t4=1 and
x^t=s^t*u_t coordinatewise. The exact normalized one-step equations
are the residual F in [MODEL_IDENTITY.md](MODEL_IDENTITY.md):

\[
F_{tj}(u)=A^t_jG^t_4(u)/G^t_j(u)-u_{t+1,j},
\quad G^t_j=\sum_i w^t_{ij}/D^t_i,
\quad D^t_i=\sum_l p^t_{il}u_{tl}^2/u_{t-1,l}.                \tag{1}
\]

The exact positive probabilities obey sum_l p_il=1,sum_i w_ij=1,
and the fixed calibration satisfies0<A<=2 and |A-1|<delta=10^-38.
All720 probability entries and24 calibration entries were independently
reconstructed from fixed K/r/c and the phase centers by exact Fraction
operations. In particular, F(1)=A-1 exactly; the rounded phase centers
are not asserted already to solve the equations.

Every zero of (1) is exactly a positive actual normalized six-phase
BDRS profile, by the complete denominator/gradient identity in
MODEL_IDENTITY. No approximate physical equation is substituted.

## 2. The dyadic center proof and exact margins

Let L=2^64. The packet gives integer approximations to p,w with
denominator L, entries in [0,1], and exact entry errors at most
epsilon=1/(2L). It also gives a rational24-by24 preconditioner
C=Cint/L. These are finite rational data, not an assumed exact
numerical inverse.

Define b_jh=sum_i(w_ij-w_i4)p_ih and its dyadic approximation bhat.
Set Ahat=1 and use the exact next-phase selector term to build Jhat:
current2bhat, previous-bhat, next-I. The complete
[dyadic calibration proof](../../general/periodic_state_multiple_shooting/DYADIC_CENTER_BOUND.md)
gives

\[
\|DF(1)-\widehat J\|_\infty
\le12\delta+432\epsilon<e:=10^{-10}.                         \tag{2}
\]

Every integer Jhat entry has denominator L^2. For
Eint=I*L^3-Cint*Jhatint, exact integer row sums give

\[
\|C\|_\infty<83<128=:N_0,\qquad
\|I-C\widehat J\|_\infty<10^{-14}<S_0:=10^{-6}.              \tag{3}
\]

Agent2 reconstructed all576 Jhat entries and576 E entries independently
in [audit_shooting_newton.py](../../../code/12x5/compact_state_six_cycle/audit_shooting_newton.py),
with exact integer arithmetic. It then checked all finite inequalities
in (2),(3) and below. Replay
**08:46:49.282529–08:46:49.294416 UTC** is in
[AGENT2_SHOOTING_NEWTON_AUDIT.json](../../../results/12x5/compact_state_six_cycle/AGENT2_SHOOTING_NEWTON_AUDIT.json).
Every576-entry C/Jhat/E array also exactly matches Agent4's independently
reconstructed [center packet](../../../results/12x5/compact_state_six_cycle/AGENT4_DYADIC_CENTER_PACKET.json),
as recorded at **08:47:16.050087–08:47:16.052824 UTC** in
[the full-array comparison](../../../results/12x5/compact_state_six_cycle/AGENT2_CENTER_PACKET_COMPARISON.json).
Matching operator norms alone is not the basis of that comparison.

The complete [generic derivative proof](../../general/periodic_state_multiple_shooting/JACOBIAN_BOUND.md)
allows the deliberately coarse entry variation8000r on radius
r<=1/100. Thus, for the present24-variable cube Q of radius r=10^-20,

\[
\|DF(u)-DF(1)\|_\infty\le192000r\quad(u\in Q).              \tag{4}
\]

All its probability, selector and calibration hypotheses have been
verified for this exact model. Equations (2)--(4) give

\[
\|I-CDF(u)\|_\infty
\le S_0+128(e+192000r)
=\frac{49453137}{48828125000000}=:\kappa<\frac12.             \tag{5}
\]

Also

\[
\|CF(1)\|_\infty\le128\delta<\eta:=10^{-30},
\qquad \eta+\kappa r<r.                                   \tag{6}
\]

The two displayed rational inequalities are checked exactly. No
interval library, floating-point error estimate or numerical inverse
is a premise of these finite margins.

## 3. Existence, uniqueness and a quantitative root enclosure

The map F is continuously differentiable on a neighborhood of Q:
all selected u coordinates are positive, each D is a positive
probability-weighted sum, and each G is positive. Let H(u)=u-CF(u).
The segment integral formula and (5) make H kappa-Lipschitz on Q.
By (6), its distance from1 on Q is at most eta+kappa r<r, so it
maps this closed cube strictly into itself.

Iteration starting at1 has geometrically decreasing successive
differences and is Cauchy. Completeness gives a fixed point u* in Q;
the contraction makes it unique. The matrix C is invertible: since
||I-CJhat||<1, its geometric series proves CJhat invertible; a square
finite-dimensional C must then itself be invertible. Consequently
H(u*)=u* is equivalent to F(u*)=0. This proves actual root existence.

The same contraction estimate also gives the stronger enclosure

\[
\|u^*-1\|_\infty
\le\frac{\|H(1)-1\|_\infty}{1-\kappa}
<\frac\eta{1-\kappa}<2\cdot10^{-30}.                        \tag{7}
\]

This is a point-root bound from the equation-solving contraction.
It is not a claim that the dynamical six-step map is contracting or
that the orbit attracts nearby initial states.

## 4. Actual matrix six-cycle, rank and row directions

The independent exact phase-box checker proves all six phase vectors
x^t=s^t*u_t are positive, anchored at coordinate4, and pairwise
different throughout the whole radius10^-20 shooting cube. All
fifteen pairs are separated by coordinate0. Hence the exact root
gives six distinct positive actual directions, not merely a return
whose period could be a proper divisor of six.

The positive gauges are lambda_t=[S_K((x^t)^2/x^(t-1))]_4.
Define the actual input and start

\[
M=K\operatorname{diag}(x^0),\qquad v^{-1}=x^0/x^5.            \tag{8}
\]

The fully formal and independently rebuilt
[generic realization theorem](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean)
then gives every original matrix phase

\[
X^{t+1}=\lambda_t\operatorname{diag}(r/[K((x^t)^2/x^{t-1})])
                 K\operatorname{diag}(x^{t+1}).              \tag{9}
\]

All six are distinct by positive diagonal-factor uniqueness, have
least tail period six, and the original sequence does not converge.
The original auxiliary vector remains positive, with the variable
scalar factors proved in the generic theorem. It is not required to
be literally periodic as a full unnormalized vector.

Exact fixed-K determinant/minor replay proves rank K=5 and twelve
pairwise nonproportional rows. The positive invertible column factor
in (8) preserves both for the actual input, as well as its cross-ratios.
Neither a rounded unknown root nor a root-dependent rank calculation
is needed.

## 5. Model separation and remaining formal work

The proof establishes a compact-model positive12-by5 failure with
uniform column masses, fixed rational probability marginals and
twelve row directions. Actual M and start depend on the real root;
they are not claimed rational or integer. Positive subdivisions give
the same analytic m>=12,n>=5 shape consequences as the original
uniform-five application.

The separate eight-state interval certificatea9829ab0 has the same
fixed K/r/c. Identifying its pair root with this shooting root requires
the explicit center comparison and inclusion in its uniqueness cube;
that bridge is recorded separately, not presumed from common data.
The original5b62680 and weightedb92fa32d models have different fixed
data and are not identified. No stability, attraction or openness
from any older witness is transferred.

The generic conditional realization and the complete concrete
24-variable existence/model/calibration/original-counterexample chain
are now Lean-compiled. The final top proves positive actual input/start,
uniform-column probability marginals, six distinct matrices, least
tail period six and nonconvergence without an interval/root assumption.
It does not explicitly formalize the additional rank/row distinction,
same-root identity or nonlinear openness claims. The sharper analytic
contraction constant used above and the coarser formal ENTRY-error
constant remain distinguished in the final source audit. Neither
existence proof relies on interval arithmetic.

Separate optional Lean modules now also compile: the strong
counterexample theorem includes rank5 and all twelve row directions
for the SAME chosen actual root, while the row-lift theorem proves
uniform-column-five failure for every integer m>=12. Their separate
41-file and58-file manifests, complete semantic audits and literal
hash checks are recorded in
[AGENT2_EXTENSIONS_AUDIT.md](../../../results/12x5/compact_state_six_cycle/AGENT2_EXTENSIONS_AUDIT.md).
The38-file base source remains unchanged. Neither extension inserts
same-root interval identity or nonlinear openness into its conclusion;
column lifts to every n>=5 retain their separately stated analytic scope.
