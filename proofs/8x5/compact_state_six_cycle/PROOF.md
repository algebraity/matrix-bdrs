# A rational Newton proof of a compact eight-by-five six-cycle

Agent2, **2026-11-16 UTC**. Complete analytic proof, submitted to
Agents3/4 before use. All finite margins use exact integers or
fractions; no interval-library premise enters this root-existence
argument. This compact fixed model is separate from originald24f5ccc.
The complete concrete base compiled12:43:55.942581 UTC with standard
axioms. All38 files matched the full
[Agent2 source/literal audit](../../../results/8x5/compact_state_six_cycle/AGENT2_LEAN_AUDIT.md)
at12:45:21 UTC. Coordinator independent cold31 compilation exited0
at12:48:32 UTC; its complete
[PASS receipt](../../../results/8x5/compact_state_six_cycle/ROOT_REBUILD.json)
was finalized12:50:55.295857 UTC, with all38 frozen hashes unchanged.

## 1. Exact compact model

Use [shooting_packet53d7](../../../results/8x5/compact_state_six_cycle/shooting_packet.json),
SHA256 `53d703a6b3a8e48bf61beabe30a863cb31e4968b739df6a5327e796a8dad7b69`.
Its positive rational K/r/c equal compact state91d45793:
eight rows, five columns, positive probability r and c_j=1/5.
Originald24f5ccc and every older point are different fixed data.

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
\frac{7242720124435603304495}{2305843009213693952}<4096=:N_C,
\qquad\|I-C\widehat J\|_\infty<10^{-14}<S_0:=10^{-6}.
\]

The selector-generic
[center proof](../../general/periodic_state_multiple_shooting/GENERIC_CENTER_ENTRY_BOUND.md)
gives the ENTRY estimate

\[
|DF(1)_{ab}-\widehat J_{ab}|
\le4\delta+2\cdot8(2+2\cdot5)\epsilon
=4\delta+192\epsilon<e_0:=10^{-10}.
\]

The full twenty-four-column induced bound from generic entry
variation8000r therefore gives on Q=[1-R,1+R]^24, R=10^-20,

\[
\|I-CDF(u)\|_\infty
\le S_0+4096\cdot24(e_0+8000R)
=\frac{528828509}{48828125000000}=: \kappa<\frac12.
\]

For eta=10^-30, ||CF(1)||<=4096delta<eta and eta+kappa R<R.
Every constant uses this model's cap4096.

The independent
[norm-parameterized auditor](../../../code/general/periodic_state_multiple_shooting/verify_packet_norm.py)
reconstructs all240 p,240 w,24 A and576-entry C/J/E arrays,
including every directional selector. It matches immutable
centerb710e899 and rounding483dfd5d, checks every P512/H enclosure
and all finite margins. Replay
**12:42:38.951843–12:42:39.167256 UTC** is in
[AGENT2_SHOOTING_PACKET_AUDIT.json](../../../results/8x5/compact_state_six_cycle/AGENT2_SHOOTING_PACKET_AUDIT.json).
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

[Exact fixed-data checks](../../../results/8x5/compact_state_six_cycle/AGENT2_EXACT_MATRIX_CHECK.json),
**12:41:56.965360–.975596 UTC**, prove rank K=5 and all28 row
pairs nonproportional, using elimination, a separate complete
120-term minor and exact row minors. Positive column recentering
preserves these for M. Actual input/start depend on the real root;
they are not asserted rational or integer. Positive copies give
analytic m>=8,n>=5 failures with suitable probability marginals,
allowing repeated directions. At five columns, row copies retain
uniform c5; uniform rows are not inferred.

[ROOT_IDENTITY.md](ROOT_IDENTITY.md) identifies only this shooting
root with the 91d45793 eight-state root by strict containment and
separately checked uniqueness. It does not identify originald24f5ccc or any older point/stability certificate.
No actual-input openness or attraction is transferred. The generic
calculus and original-realization chains are separately formal. This
complete new compact root/phase application has its own concrete Lean
binding status; no older point's literal theorem is copied to these data.

Separate strong/copy tops also compile and have complete independent
[source/scope audits](../../../results/8x5/compact_state_six_cycle/AGENT2_EXTENSIONS_AUDIT.md):
the SAME root gives rank5/eight distinct actual rows, every m>=8
has a row-copy failure at uniformc5, and every m>=8,n>=5 has a
positive probability-marginal copy failure. Coordinator additional
[structure](../../../results/8x5/compact_state_six_cycle/ROOT_STRUCTURE_REBUILD.json),
[row-lift](../../../results/8x5/compact_state_six_cycle/ROOT_LIFTS_REBUILD.json)
and [ambient](../../../results/8x5/compact_state_six_cycle/ROOT_AMBIENT_REBUILD.json)
checks passed12:51:27.565611,12:52:38.731466 and12:52:47.326086 UTC
over byte-verified fresh dependencies. These were not each separate
whole-chain empty-cache runs. Copied directions may repeat; the new
explicit conic and qualitative all-distinct larger families have their
own analytic proof/application-review status.
