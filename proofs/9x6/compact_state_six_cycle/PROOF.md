# An exact rational Newton proof of a compact nine-by-six six-cycle

Agent2, **2026-11-16 09:45 UTC**. Complete analytic proof, submitted
to Agents3/4 before use. All finite checks use unbounded integers
and fractions. The generic calculus/Newton/original-realization
layers and the complete concrete nine-row literal chain now compiled
with standard axioms, final top **09:46:57.478777 UTC**. All38 frozen
files matched the independent
[source/scope audit](../../../results/9x6/compact_state_six_cycle/AGENT2_LEAN_AUDIT.md)
at **09:48:18 UTC**. A fresh independent compilation remains a
separate event. No interval-library premise is needed for the
shooting existence proof below.
Agent4's full three-file independent analytic audit
[passed](../../../results/9x6/compact_state_six_cycle/AGENT4_SHOOTING_AUDIT.md).

## 1. Exact model

Use [shooting_packet.json](../../../results/9x6/compact_state_six_cycle/shooting_packet.json),
SHA256 `9d9561b216af1b1f9e9e202d0d339760d7847778a7f6093540f1a72d7d94fbba`.
Its fixed physical K,r,c exactly equal compact state5e8b5fd2:
positive rational9×6 K, positive probability r, c_j=1/6. These
physical data differ from the original nine-row701820a0 certificate.

The full algebra in [MODEL_IDENTITY.md](MODEL_IDENTITY.md) proves
that the thirty-variable residual

\[
F_{tj}(u)=A^t_jG^t_5(u)/G^t_j(u)-u_{t+1,j},\quad
G^t_j=\sum_iw^t_{ij}/D^t_i,\quad
D^t_i=\sum_lp^t_{il}u_{tl}^2/u_{t-1,l}                     \tag{1}
\]

vanishes exactly when x^t=s^t\odot u_t gives all six actual phase
equations. The anchors u_t5 and s^t_5 are one. Fixed p,w are
positive probabilities,0<A<=2 and |A-1|<delta=10^-38, so
F(1)=A-1 exactly. No exact center orbit is assumed.

## 2. Exact rational center bounds

Let L=2^64, phat,what be the dyadic probability tables and
C=Cint/L the rational preconditioner. Exact reconstruction checks
their probability errors <=1/(2L). Independent512-bit/H enclosures
also prove the looser epsilon=2^-48 interface without assuming
numerical accuracy.

Construct Jhat from the center derivative of (1), replacing A by1
and p,w by phat,what. Define Jint=L^2 Jhat and
Eint=L^3 I-Cint Jint. Exact induced row sums show

\[
\|C\|_\infty<256=:N_0,\qquad
\|I-C\widehat J\|_\infty<10^{-14}<10^{-6}=:S_0.             \tag{2}
\]

No exact inverse is assumed. The
[selector-generic center proof](../../general/periodic_state_multiple_shooting/GENERIC_CENTER_ENTRY_BOUND.md)
gives the ENTRY bound

\[
|DF(1)_{ab}-\widehat J_{ab}|
\le4\delta+2\cdot9(2+2\cdot6)\epsilon
=4\delta+252\epsilon<e_0:=10^{-10}.                         \tag{3}
\]

The [generic derivative proof](../../general/periodic_state_multiple_shooting/JACOBIAN_BOUND.md)
gives entry variation8000r on radius r<=1/100. Hence on the
thirty-variable cube Q of radius r0=10^-20, (2),(3) imply

\[
\|I-CDF(u)\|_\infty
\le S_0+256\cdot30(e_0+8000r_0)
=\frac{17265631}{9765625000000}=:\kappa<\frac12.             \tag{4}
\]

The full thirty-column factor in (4) is essential because e0 is an
entry bound. With eta=10^-30, exact comparisons also give

\[
\|CF(1)\|_\infty\le256\delta<\eta,\qquad
\eta+\kappa r_0<r_0.                                      \tag{5}
\]

The independent
[norm-parameterized auditor](../../../code/general/periodic_state_multiple_shooting/verify_packet_norm.py)
imports no exporter, solver or other checker. It reconstructs all
324 p,324 w,30 A and every900-entry C/Jint/Eint array, and checks
every512/H enclosure with Fraction endpoints. Its complete result
[AGENT2_SHOOTING_PACKET_AUDIT.json](../../../results/9x6/compact_state_six_cycle/AGENT2_SHOOTING_PACKET_AUDIT.json)
passed **09:43:28.701934–09:43:29.050942 UTC**. All finite values
match the separate immutable center19e42bbc and rounding e8e5e319
packets exactly.

## 3. Actual root existence

All selected controls are positive on a neighborhood of Q, and
every row denominator and column average in (1) is positive. F is
therefore continuously differentiable. Let H(u)=u-CF(u). The
segment integral formula and (4) make H kappa-Lipschitz on Q;
(5) makes it a strict self-map. Its iterates from1 are Cauchy with
geometrically decreasing successive differences. Completeness
gives a unique fixed point u* in Q.

Since ||I-CJhat||<1, the geometric series proves CJhat invertible.
A square C with an invertible product is itself invertible, so the
fixed point satisfies F(u*)=0. Moreover

\[
\|u^*-1\|_\infty
\le\frac{\|CF(1)\|_\infty}{1-\kappa}
<\frac\eta{1-\kappa}<2\cdot10^{-30}.                        \tag{6}
\]

This is a contraction of the equation-solving map H, not a claim
that the BDRS cycle dynamically attracts nearby starts.

## 4. Valid original start, six phases and structure

The finite audit separates all fifteen pairs of x^t=s^t\odot u_t
on the entire radius10^-20 control cube; all are positive and have
last coordinate one. At the root define

\[
z^t=(x^t)^2/x^{t-1},\quad\lambda_t=[S_K(z^t)]_5>0,\quad
M=K\operatorname{diag}(x^0),\quad v^{-1}=x^0/x^5.            \tag{7}
\]

The exact model identity gives S_K(z^t)=lambda_t x^(t+1). The
[generic formal original realization](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean)
then proves all original updates. Explicitly a_-1=a0=1 and
a_(t+1)=lambda_t a_t^2/a_(t-1)>0 give

\[
v^t=(a_{t+1}/a_t)x^{t+1}/x^t,\qquad
X^{t+1}=\lambda_t\operatorname{diag}(r/(Kz^t))
                    K\operatorname{diag}(x^{t+1}).         \tag{8}
\]

Substitution into the two normalization updates proves this first
from (7), then inductively at every step; the scalar gauges cancel
in the matrix. They are not required to be periodic themselves.
The matrix expression in (8) is six-periodic. Equality of two
phases, after cancelling each positive K entry, would force their
right factors proportional. Their final coordinates are one, so
the two directions would equal, contradicting separation. Thus the
actual matrix tail has six distinct phases, least period six and
does not converge.

[Exact fixed-data replay](../../../results/9x6/compact_state_six_cycle/AGENT2_EXACT_MATRIX_CHECK.json)
proves rank K=6 and all36 row pairs nonproportional. Its independent
complete six-minor expansion confirms the elimination rank. The
positive invertible column factor in M preserves rank and row
directions without approximating the root.

Positive row/column subdivisions give analytic failures at every
m>=9,n>=6 with suitable positive marginals. Copies are allowed;
uniform marginals and all-distinct directions at every lifted shape
are not asserted. M and the start in (7) are root-dependent reals,
not claimed rational or integer.

## 5. Separate identity and verification layers

[ROOT_IDENTITY.md](ROOT_IDENTITY.md) explicitly identifies the
shooting root with the return root of the SAME compact5e8b5fd2
physical model, using (6) and strict containment in its uniqueness
cube. Merely sharing K,r,c would not suffice. No identity with the
original701820a0 physical data, any ten-row point, or a five-column
point is inferred. No previous stability or openness is transferred.
The complete literal base Lean top is unconditional for positive
actual M/start, fixed probability r, uniformc6, six distinct actual
phases, least tail period six and nonconvergence. Explicit rank/row
distinction, sharper displacement and same-state-root identity are
separate exact/analytic additions. Both the formal base existence
proof and this analytic shooting proof have no interval premise.
