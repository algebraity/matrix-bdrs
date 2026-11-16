# A rational Newton proof of a compact seven-by-six six-cycle

Agent2, **2026-11-16 UTC**. Full analytic proof, submitted to
Agents3/4 before use. All finite margins use exact integers or
fractions. The complete concrete base compiled **11:03:10.556536 UTC**
with standard axioms. Every one of its38 frozen files matched the
independent [source/literal/scope audit](../../../results/7x6/compact_state_six_cycle/AGENT2_LEAN_AUDIT.md)
at **11:05:02 UTC**. The coordinator's independent cold31-module
[rebuild passed](../../../results/7x6/compact_state_six_cycle/ROOT_REBUILD.json)
**11:07:21.747017 UTC**, with all38 hashes unchanged.
The root-existence argument below has no
interval-library premise. Agent4's complete three-text analytic
[audit passed](../../../results/7x6/compact_state_six_cycle/AGENT4_SHOOTING_AUDIT.md).

## 1. Exact positive model

Use [shooting_packet9b5a](../../../results/7x6/compact_state_six_cycle/shooting_packet.json),
SHA256 `9b5a94102bf6d2ec9a83f900dd0b875ba788ac3838211380079f218d942e29a8`.
Its fixed positive rational K/r/c equal compact state151658b1:
seven rows, six columns, positive probability r and c_j=1/6.
Original6c1a3d40 has different physical data.

[MODEL_IDENTITY.md](MODEL_IDENTITY.md) proves that thirty controls,
with six times and five free columns, satisfy the exact residual

\[
F_{tj}(u)=A^t_jG^t_5/G^t_j-u_{t+1,j},\quad
G^t_j=\sum_iw^t_{ij}/D^t_i,\quad
D^t_i=\sum_lp^t_{il}u_{tl}^2/u_{t-1,l}.
\]

Its zeros are exactly the six actual normalized phase equations.
The positive p/w probabilities and0<A<=2, |A-1|<delta=10^-38 were
independently reconstructed from K/r/c and the rational phase
centers. No exact center orbit is assumed; F(1)=A-1 exactly.

## 2. Exact center and derivative bounds

Let L=2^64. The packet provides probability tables phat/what with
entry errors<=1/(2L), verified exactly and also enclosed by the
independent512-bit/H interface at the looser epsilon=2^-48.
Set C=Cint/L. Form Jhat from the center derivative with A replaced
by1 and p/w by their hats: current2bhat, previous-bhat, next-I.
With Jint=L^2Jhat and Eint=L^3I-Cint Jint, exact row sums give

\[
\|C\|_\infty=
\frac{13821269368004983162083}{18446744073709551616}
<1024=:N_C,\qquad
\|I-C\widehat J\|_\infty<10^{-14}<S_0:=10^{-6}.
\]

The [generic center proof](../../general/periodic_state_multiple_shooting/GENERIC_CENTER_ENTRY_BOUND.md)
gives the ENTRY error

\[
|DF(1)_{ab}-\widehat J_{ab}|
\le4\delta+2\cdot7(2+2\cdot6)\epsilon
=4\delta+196\epsilon<e_0:=10^{-10}.
\]

The generic8000r entry variation, including every control column,
therefore yields on Q=[1-R,1+R]^30, R=10^-20,

\[
\|I-CDF(u)\|_\infty
\le S_0+1024\cdot30(e_0+8000R)
=\frac{39765649}{9765625000000}=: \kappa<\frac12.
\]

For eta=10^-30, exact arithmetic also gives
||CF(1)||<=1024delta<eta and eta+kappa R<R.

The standalone
[exact norm-parameterized auditor](../../../code/general/periodic_state_multiple_shooting/verify_packet_norm.py)
reconstructs every252 p,252 w,30 A and900-entry C/J/E array, with
full directional selectors. It matches immutable center50e4292b
and rounding7b2c7082, checks every P512/H enclosure and every
finite inequality above. Replay
**10:55:35.157629–10:55:35.382678 UTC** is in
[AGENT2_SHOOTING_PACKET_AUDIT.json](../../../results/7x6/compact_state_six_cycle/AGENT2_SHOOTING_PACKET_AUDIT.json).
The norm bound1024 is used throughout; a smaller source's norm
bound is not imported. No numerical inverse is a premise.

## 3. A true exact root

Every control and physical denominator is positive on a neighborhood
of Q, so F is continuously differentiable. H(u)=u-CF(u) is
kappa-Lipschitz by integrating its derivative along segments, and
its center displacement plus kappa R is<R. Thus H is a strict
self-map/contraction of the complete closed cube. Its iterates
from1 are Cauchy and converge to a unique fixed point u*.

The small defect ||I-CJhat||<1 makes CJhat invertible by a geometric
series; square C is consequently invertible. Hence F(u*)=0.
Moreover

\[
\|u^*-1\|_\infty\le\frac{\|CF(1)\|_\infty}{1-\kappa}
<\frac\eta{1-\kappa}<2\cdot10^{-30}.
\]

This is an equation-solving contraction, not dynamical attraction.

## 4. Valid original start and least period

All fifteen direction pairs x^t=s^t\odot u_t are separated on Q;
each is positive with anchor one. At the root put
z^t=(x^t)^2/x^(t-1), lambda_t=[S_K(z^t)]_5,
M=K diag(x0), v^-1=x0/x5. Both actual input/start are positive.
The exact phase identity gives S_K(z^t)=lambda_t x^(t+1).

For a_-1=a0=1 and a_(t+1)=lambda_t a_t^2/a_(t-1)>0, direct
substitution into both original updates proves for all t>=0

\[
v^t=(a_{t+1}/a_t)x^{t+1}/x^t,\qquad
X^{t+1}=\lambda_t\operatorname{diag}(r/(Kz^t))
                    K\operatorname{diag}(x^{t+1}).
\]

This is the [formal generic realization](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean).
The matrix tail is six-periodic. Equality of two matrix phases
would, by cancelling positive K entries, make their right factors
proportional and hence their anchored directions equal. Separation
excludes this. The tail has six distinct phases, least period six
and does not converge. Auxiliary scalar factors stay positive but
need not be periodic themselves.

## 5. Structural additions and separate models

[Exact fixed-data replay](../../../results/7x6/compact_state_six_cycle/AGENT2_EXACT_MATRIX_CHECK.json),
**10:55:49.844139–10:55:49.890295 UTC**, proves rank K=6 and all21
row pairs nonproportional, by elimination, an independent720-term
minor and exact row minors. Actual M inherits both under positive
column scaling. Its input/start are root-dependent real objects,
not asserted rational or integer. Positive row/column copies give
analytic failures at m>=7,n>=6 with suitable positive marginals,
allowing repeated directions.

[ROOT_IDENTITY.md](ROOT_IDENTITY.md) proves the explicit same151658-only
identity between this shooting root and its ten-state return root.
It uses strict containment, not merely common data. No identity
with original6c1a3d40, any older row-count point or five-column model
is asserted. No stability, attraction or actual-input openness is
transferred. The unconditional literal base top proves positivity,
probability marginals/uniformc6, six distinct actual matrix phases,
least tail period six and nonconvergence. Explicit rank/row
distinction, the sharper displacement and same-state-root identity
remain separately tracked analytic additions to that base. Any
later structural/family tops require their own frozen verification.

The separate optional tops now also compile with standard axioms:
same-root rank6/seven distinct actual rows, every m>=7 uniformc6
failure by row copies, and every m>=7,n>=6 by column copies. All
three frozen manifests matched the full
[optional source/scope audit](../../../results/7x6/compact_state_six_cycle/AGENT2_EXTENSIONS_AUDIT.md)
at **11:08:10 UTC**. The coordinator independently compiled each
additional leaf chain over its hash-checked fresh base:
[structure11:07:37](../../../results/7x6/compact_state_six_cycle/ROOT_STRUCTURE_REBUILD.json),
[row lifts11:08:49](../../../results/7x6/compact_state_six_cycle/ROOT_LIFTS_REBUILD.json)
and [ambient11:08:58](../../../results/7x6/compact_state_six_cycle/ROOT_AMBIENT_REBUILD.json).
These copy examples may repeat directions;
they are distinct from the analytic conic all-distinct-row family
and the further qualitative full-rank perturbation family.
