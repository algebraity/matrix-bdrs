# A rational Newton proof of a compact eight-by-six six-cycle

Agent2, **2026-11-16 UTC**. Full analytic proof, submitted to
Agents3/4 before use. All finite margins use exact integers or
fractions. The complete concrete eight-row literal chain now
compiled **10:17:16.984178 UTC**, standard axioms. All38 frozen
files matched the independent
[source/literal/scope audit](../../../results/8x6/compact_state_six_cycle/AGENT2_LEAN_AUDIT.md)
at **10:18:58 UTC**. The coordinator's fresh31-module rebuild also
passed **10:22:21.617921 UTC** in
[ROOT_REBUILD.json](../../../results/8x6/compact_state_six_cycle/ROOT_REBUILD.json).
The existence proof below has no interval premise.
Agent4's complete proof/model/root-identity audit
[passed](../../../results/8x6/compact_state_six_cycle/AGENT4_SHOOTING_AUDIT.md).

## 1. Exact positive model

Use [shooting_packeta925](../../../results/8x6/compact_state_six_cycle/shooting_packet.json),
SHA256 `a925d8c4eea2d9cc14e4d185a72880ae1b0f34020de88e57af1645f52d398bf9`.
Its fixed positive rational K/r/c equal compact statec254b3df:
eight rows, six columns, positive probability r and c_j=1/6.
Original9f981073 is a different physical model.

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
\|C\|_\infty<256=:N_C,\quad
\|I-C\widehat J\|_\infty<10^{-14}<S_0:=10^{-6}.
\]

The [generic center proof](../../general/periodic_state_multiple_shooting/GENERIC_CENTER_ENTRY_BOUND.md)
gives the ENTRY error

\[
|DF(1)_{ab}-\widehat J_{ab}|
\le4\delta+2\cdot8(2+2\cdot6)\epsilon
=4\delta+224\epsilon<e_0:=10^{-10}.
\]

The generic8000r entry variation, including every control column,
therefore yields on Q=[1-R,1+R]^30, R=10^-20,

\[
\|I-CDF(u)\|_\infty
\le S_0+256\cdot30(e_0+8000R)
=\frac{17265631}{9765625000000}=:\kappa<\frac12.
\]

For eta=10^-30, exact arithmetic also gives
||CF(1)||<=256delta<eta and eta+kappa R<R.

The standalone
[exact norm-parameterized auditor](../../../code/general/periodic_state_multiple_shooting/verify_packet_norm.py)
reconstructs every288 p,288 w,30 A and900-entry C/J/E array, with
full directional selectors. It matches immutable center3831ba5b
and rounding fe45c571, checks every P512/H enclosure and every
finite inequality above. Replay
**10:14:05.038083–10:14:05.324317 UTC** is in
[AGENT2_SHOOTING_PACKET_AUDIT.json](../../../results/8x6/compact_state_six_cycle/AGENT2_SHOOTING_PACKET_AUDIT.json).
No numerical inverse or interval-library accuracy is a premise.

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

[Exact fixed-data replay](../../../results/8x6/compact_state_six_cycle/AGENT2_EXACT_MATRIX_CHECK.json)
proves rank K=6 and all28 row pairs nonproportional, by elimination,
an independent720-term minor and exact row minors. Actual M
inherits both under positive column scaling. Its input/start are
root-dependent real objects, not asserted rational or integer.
Positive row/column copies give analytic failures at m>=8,n>=6,
allowing copies and suitable positive marginals.

[ROOT_IDENTITY.md](ROOT_IDENTITY.md) proves the explicit samec254-only
identity between this shooting root and its ten-state return root.
It uses strict containment, not merely common data. No identity
with original9f98, any nine-/ten-row point or five-column model
is asserted. No stability/openness is transferred. The complete
eight-row literal base top is unconditional for actual positive
input/start, fixed probability r/uniformc6, six distinct actual
matrix phases, least tail period six and nonconvergence. Explicit
rank/row distinction, displacement and same-state-root identity
remain separately tracked additions to that frozen base.

Separate optional formal tops now also prove rank6/eight distinct
actual rows for the SAME chosen root, every m>=8 uniformc6 failure
by row copies, and every m>=8,n>=6 by column copies. Their full
source/hash audits and independently rebuilt extensions are in
[AGENT2_EXTENSIONS_AUDIT.md](../../../results/8x6/compact_state_six_cycle/AGENT2_EXTENSIONS_AUDIT.md).
The copy-family theorem permits repeated directions and is distinct
from the new analytic conic all-distinct-row construction.
