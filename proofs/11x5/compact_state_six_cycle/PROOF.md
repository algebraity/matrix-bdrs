# A rational Newton proof of a compact eleven-by-five six-cycle

Agent2, **2026-11-16 UTC**. Complete analytic proof, submitted to
Agents3/4 before use. All finite margins use exact integers or
fractions. The complete concrete base compiled **11:28:07.306164 UTC**,
standard axioms. All38 frozen files matched the independent
[source/literal audit](../../../results/11x5/compact_state_six_cycle/AGENT2_LEAN_AUDIT.md)
at **11:29:42 UTC**. The coordinator's independent cold31-module
[rebuild passed](../../../results/11x5/compact_state_six_cycle/ROOT_REBUILD.json)
**11:32:01.803851 UTC**, with all38 frozen hashes unchanged.
The root-existence argument here has no
interval-library premise. All three texts passed full independent
Agent3/4 analytic review.

## 1. Exact compact model

Use [shooting_packetf2dc](../../../results/11x5/compact_state_six_cycle/shooting_packet.json),
SHA256 `f2dc87fe7c68e67464389e2d5c0cc44f6fd4258836c3dc6d7035dd96520dcf57`.
Its positive rational K/r/c equal compact stated526cc6d:
eleven rows, five columns, positive probability r and c_j=1/5.
Original2feb7b7c and weightedea838046 are different fixed data.

[MODEL_IDENTITY.md](MODEL_IDENTITY.md) proves the exact twenty-four
control residual, with six times and four free columns,

\[
F_{tj}(u)=A^t_jG^t_4/G^t_j-u_{t+1,j},\quad
G^t_j=\sum_iw^t_{ij}/D^t_i,\quad
D^t_i=\sum_lp^t_{il}u_{tl}^2/u_{t-1,l}.
\]

Its zeros are precisely the six actual normalized phase equations.
The p/w tables are positive probabilities, and0<A<=2,
|A-1|<delta=10^-38. These facts were independently reconstructed
from the physical data and phase centers. No exact center orbit
is assumed; F(1)=A-1 exactly.

## 2. Exact center and derivative estimates

Let L=2^64. The packet supplies dyadic phat/what with entry errors
<=1/(2L), verified exactly and by the independent512-bit/H interface
at the looser epsilon=2^-48. Set C=Cint/L. The center approximation
Jhat uses A=1 and phat/what: current2bhat, previous-bhat, next-I.
With Jint=L²Jhat and Eint=L³I-Cint Jint, exact row sums give

\[
\|C\|_\infty=
\frac{1091253793910203739801}{18446744073709551616}<64=:N_C,
\qquad\|I-C\widehat J\|_\infty<10^{-14}<S_0:=10^{-6}.
\]

The selector-generic
[center proof](../../general/periodic_state_multiple_shooting/GENERIC_CENTER_ENTRY_BOUND.md)
gives the ENTRY estimate

\[
|DF(1)_{ab}-\widehat J_{ab}|
\le4\delta+2\cdot11(2+2\cdot5)\epsilon
=4\delta+264\epsilon<e_0:=10^{-10}.
\]

The full twenty-four-column induced bound from generic entry
variation8000r therefore gives on Q=[1-R,1+R]^24, R=10^-20,

\[
\|I-CDF(u)\|_\infty
\le S_0+64\cdot24(e_0+8000R)
=\frac{56328131}{48828125000000}=: \kappa<\frac12.
\]

For eta=10^-30, ||CF(1)||<=64delta<eta and eta+kappa R<R.
Every constant uses this model's cap64, rather than an older
model's cap128/256/1024.

The independent
[norm-parameterized auditor](../../../code/general/periodic_state_multiple_shooting/verify_packet_norm.py)
reconstructs all330 p,330 w,24 A and576-entry C/J/E arrays,
including every directional selector. It matches immutable
center2cd9d7d8 and rounding63c49ab1, checks every P512/H enclosure
and all finite margins. Replay
**11:26:54.434428–11:26:54.795146 UTC** is in
[AGENT2_SHOOTING_PACKET_AUDIT.json](../../../results/11x5/compact_state_six_cycle/AGENT2_SHOOTING_PACKET_AUDIT.json).
No numerical inverse or solver accuracy is a premise.

## 3. A true exact root

All denominators are positive on a neighborhood of Q, so F is
continuously differentiable. The map H(u)=u-CF(u) contracts by
kappa on Q and sends Q strictly into itself, by integrating its
derivative along line segments and using its center displacement.
Its iterates from1 are Cauchy and have a unique fixed point u*.
The defect bound<1 makes CJhat invertible by a geometric series;
square C is therefore invertible. Hence F(u*)=0. Moreover

\[
\|u^*-1\|_\infty
\le\frac{\|CF(1)\|_\infty}{1-\kappa}
<\frac\eta{1-\kappa}<2\cdot10^{-30}.
\]

This is an equation-solving contraction, not dynamical attraction.

## 4. Valid original start, every update and least period

All fifteen phase pairs x^t=s^t\odot u_t are separated on Q;
each is positive with anchor one. At the exact root put
z^t=(x^t)²/x^(t-1), lambda_t=[S_K(z^t)]_4,
M=K diag(x0), v^-1=x0/x5. The exact phase identity is
S_K(z^t)=lambda_t x^(t+1).

For a_-1=a0=1 and a_(t+1)=lambda_t a_t²/a_(t-1)>0, substitution
in both original updates gives for every t>=0

\[
v^t=(a_{t+1}/a_t)x^{t+1}/x^t,\qquad
X^{t+1}=\lambda_t\operatorname{diag}(r/(Kz^t))
                     K\operatorname{diag}(x^{t+1}).
\]

The full induction is the
[formal generic realization](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean).
Both actual M/start and every update are positive. The matrix
tail repeats every six times. Equality of two matrix phases would
make the right factors proportional after canceling positive K
entries, and their anchored directions would coincide. Separation
forbids this. Thus there are six distinct actual matrix phases,
least tail period six and nonconvergence. Auxiliary scalar factors
need not be periodic themselves.

## 5. Exact structure and separate roots

[Exact fixed-data checks](../../../results/11x5/compact_state_six_cycle/AGENT2_EXACT_MATRIX_CHECK.json),
**11:26:55.835305–.845650 UTC**, prove rank K=5 and all55 row
pairs nonproportional, using elimination, a separate complete
120-term minor and exact row minors. Positive column recentering
preserves these for M. Actual input/start depend on the real root;
they are not asserted rational or integer. Positive copies give
analytic m>=11,n>=5 failures with suitable probability marginals,
allowing repeated directions. At five columns, row copies retain
uniform c5; uniform rows are not inferred.

[ROOT_IDENTITY.md](ROOT_IDENTITY.md) identifies only this shooting
root with the d526cc6d eight-state root by strict containment and
separately checked uniqueness. It does not identify original2feb,
weightedea838, an older twelve-row point or their stability data.
No actual-input openness or attraction is transferred. Concrete
literal base proves unconditional positive actual input/start,
probability r/uniformc5, six distinct actual matrix phases,
least period six and nonconvergence. Explicit rank/row distinction,
sharper displacement and same-state-root identity remain outside
that base top. Optional structural claims and family closure have
their own formal verification scopes.

Separate optional tops now also compile with standard axioms:
same-root rank5/eleven distinct actual rows, every m>=11 uniformc5
failure by row copies, and every m>=11,n>=5 by positive column
copies. All three frozen closures matched the full
[optional source/scope audit](../../../results/11x5/compact_state_six_cycle/AGENT2_EXTENSIONS_AUDIT.md)
at **11:31:58 UTC**. The coordinator independently compiled every
additional extension module over hash-checked fresh dependencies:
[structure11:32:10](../../../results/11x5/compact_state_six_cycle/ROOT_STRUCTURE_REBUILD.json),
[row lifts11:33:23](../../../results/11x5/compact_state_six_cycle/ROOT_LIFTS_REBUILD.json)
and [ambient11:33:32](../../../results/11x5/compact_state_six_cycle/ROOT_AMBIENT_REBUILD.json).
These copy families permit repeated directions;
explicit conic and qualitative full-rank perturbation families
have separate analytic application proofs and reviews.
