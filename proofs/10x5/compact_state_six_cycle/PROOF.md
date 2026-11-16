# A rational Newton proof of a compact ten-by-five six-cycle

Agent2, **2026-11-16 UTC**. Complete analytic proof, submitted to
Agents3/4 before use. All finite margins use exact integers or
fractions. The complete concrete base compiled **11:40:07.780078 UTC**,
standard axioms. Every one of its38 frozen files matched the
independent [source/literal/scope audit](../../../results/10x5/compact_state_six_cycle/AGENT2_LEAN_AUDIT.md)
at **11:42:48 UTC**. Coordinator independent cold31-module
[compilation passed](../../../results/10x5/compact_state_six_cycle/ROOT_REBUILD.json)
**11:44:47.591266 UTC**, all38 hashes unchanged.
The root-existence argument here has no
interval-library premise.

## 1. Exact compact model

Use [shooting_packet8838](../../../results/10x5/compact_state_six_cycle/shooting_packet.json),
SHA256 `88388fe9f81c0eb2400c7cb5d7cab0be7926c258266cf0dce5ebece3adb0893f`.
Its positive rational K/r/c equal compact stateb060e8d3:
ten rows, five columns, positive probability r and c_j=1/5.
Original4db089fa and weighted2f8f635f are different fixed data.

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
\frac{3544419802206738884173}{18446744073709551616}<256=:N_C,
\qquad\|I-C\widehat J\|_\infty<10^{-14}<S_0:=10^{-6}.
\]

The selector-generic
[center proof](../../general/periodic_state_multiple_shooting/GENERIC_CENTER_ENTRY_BOUND.md)
gives the ENTRY estimate

\[
|DF(1)_{ab}-\widehat J_{ab}|
\le4\delta+2\cdot10(2+2\cdot5)\epsilon
=4\delta+240\epsilon<e_0:=10^{-10}.
\]

The full twenty-four-column induced bound from generic entry
variation8000r therefore gives on Q=[1-R,1+R]^24, R=10^-20,

\[
\|I-CDF(u)\|_\infty
\le S_0+256\cdot24(e_0+8000R)
=\frac{78828149}{48828125000000}=: \kappa<\frac12.
\]

For eta=10^-30, ||CF(1)||<=256delta<eta and eta+kappa R<R.
Every constant uses this model's cap256.

The independent
[norm-parameterized auditor](../../../code/general/periodic_state_multiple_shooting/verify_packet_norm.py)
reconstructs all300 p,300 w,24 A and576-entry C/J/E arrays,
including every directional selector. It matches immutable
center150cfbe9 and roundingd588fed6, checks every P512/H enclosure
and all finite margins. Replay
**11:38:12.218803–11:38:12.512322 UTC** is in
[AGENT2_SHOOTING_PACKET_AUDIT.json](../../../results/10x5/compact_state_six_cycle/AGENT2_SHOOTING_PACKET_AUDIT.json).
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

[Exact fixed-data checks](../../../results/10x5/compact_state_six_cycle/AGENT2_EXACT_MATRIX_CHECK.json),
**11:38:05.830909–.840724 UTC**, prove rank K=5 and all45 row
pairs nonproportional, using elimination, a separate complete
120-term minor and exact row minors. Positive column recentering
preserves these for M. Actual input/start depend on the real root;
they are not asserted rational or integer. Positive copies give
analytic m>=10,n>=5 failures with suitable probability marginals,
allowing repeated directions. At five columns, row copies retain
uniform c5; uniform rows are not inferred.

[ROOT_IDENTITY.md](ROOT_IDENTITY.md) identifies only this shooting
root with the b060e8d3 eight-state root by strict containment and
separately checked uniqueness. It does not identify original4db,
weighted2f8f, any older point or any earlier stability certificate.
No actual-input openness or attraction is transferred. Concrete
literal base proves unconditional actual positivity, probability
r/uniformc5, six distinct actual matrices, least tail period six
and nonconvergence. Explicit rank/row distinction, sharper
displacement and same-state-root identity remain separate from
that base. Optional structure/family closure has its own scope.

Separate optional tops also compile with standard axioms:
same-root rank5/ten distinct rows, every m>=10 uniformc5 failure
by row copies and every m>=10,n>=5 by column copies. All three
frozen closures matched the full
[optional source/scope audit](../../../results/10x5/compact_state_six_cycle/AGENT2_EXTENSIONS_AUDIT.md)
at **11:47:08 UTC**. These copy examples permit repeated directions;
the explicit conic and qualitative full-rank distinct-direction
families have their own analytic proofs and application reviews.
Coordinator independent added-module checks passed
[structure11:48:03.568275](../../../results/10x5/compact_state_six_cycle/ROOT_STRUCTURE_REBUILD.json),
[row lifts11:49:16.134965](../../../results/10x5/compact_state_six_cycle/ROOT_LIFTS_REBUILD.json)
and [ambient11:49:24.791312 UTC](../../../results/10x5/compact_state_six_cycle/ROOT_AMBIENT_REBUILD.json).
They used exact unchanged sources and byte-verified fresh dependencies
from the independent cold base; each leaf was not a separate whole-chain
empty-cache run.
