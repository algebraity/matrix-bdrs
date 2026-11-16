# A positive seven-by-six valid-start six-cycle

Agent2, **2026-11-16 UTC**. Full analytic application of the
independently replayed original seven-row certificate, submitted to
Agents3/4 before use. Its directed-interval root is separate from
any subsequently rounded compact seven-row physical model.

## 1. Fixed positive data and return equation

Use the exact rational K,r,c in
[interval_certificate.json](../../../results/7x6/remove_row_6_from_compact_eight_six_cycle/interval_certificate.json),
SHA256 `6c1a3d40db09839a0c45fac439caf5eb8cb75b7d4115cd280b0ee92c02863ab4`.
K is positive7×6, r is a positive probability vector and c_j=1/6.
No uniform row masses, permutation profile or covariance is assumed.

For positive z define

\[
D_K(z)=K^T(r/(Kz)),\qquad S_K(z)=c/D_K(z),\qquad
\Phi(x,y)=(\operatorname{normalize}_5S_K(x^2/y),x).
\]

The state is CURRENT first, PREVIOUS second, with both final
coordinates one. The ten free positive coordinates have rational
centers s, rational preconditioner C and multiplicative radius
rho=10^-20. On Q=[1-rho,1+rho]^10 consider

\[
F(t)=\operatorname{diag}(1/s)\Phi^6(s\odot t)-t.             \tag{1}
\]

All row/column denominators and every intermediate state remain
positive on this cube.

## 2. A true root and six distinct phases

The full
[generic interval proof](../../general/periodic_state_interval/PROOF.md)
proves the exact implication used here: if C is nonsingular,
t-CF(t) maps Q strictly into itself and its induced derivative
norm is<1, iterates from the center are Cauchy and yield a unique
fixed point; invertibility makes it a root of F.

Agent2 independently replayed every finite hypothesis using
[the raw quotient derivative](../../../results/7x6/remove_row_6_from_compact_eight_six_cycle/AGENT2_RAW_REPLAY.json),
**10:51:30.745109–10:51:31.028103 UTC**, and
[the posterior derivative](../../../results/7x6/remove_row_6_from_compact_eight_six_cycle/AGENT2_POSTERIOR_REPLAY.json),
**10:51:30.744190–10:51:30.960819 UTC**. Both use250 directed
decimal digits, mpmath1.4.1, exact rational C nonsingularity and
freshly recomputed bounds. No saved numerical bound or approximate
inverse is assumed correct.

Both algorithms also separate every one of the fifteen current
phase pairs by coordinate0 throughout the cube. The exact root
therefore supplies six distinct positive directions x^t, t modulo
six, anchored at x^t_5=1, with positive lambda_t satisfying

\[
S_K(z^t)=\lambda_t x^{t+1},\qquad
z^t=(x^t)^2/x^{t-1}.                                     \tag{2}
\]

The solver contraction establishes root existence; it is not a
claim that the BDRS period map dynamically attracts nearby starts.

## 3. Valid original initialization and every update

Define the actual input and auxiliary start

\[
M=K\operatorname{diag}(x^0),\qquad v^{-1}=x^0/x^5.           \tag{3}
\]

These are positive. Let a_-1=a0=1 and
a_(t+1)=lambda_t a_t^2/a_(t-1)>0. Direct substitution in the two
original normalization updates, beginning at(3), proves inductively

\[
v^t=(a_{t+1}/a_t)x^{t+1}/x^t,\qquad
X^{t+1}=\lambda_t\operatorname{diag}(r/(Kz^t))
                       K\operatorname{diag}(x^{t+1}).      \tag{4}
\]

All auxiliary vectors remain positive. Their scalar factors need
not be periodic. The complete induction and variable-gauge handling
are the
[fully formal generic realization](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean).

The matrix expression in(4) is six-periodic. If two phases were
equal, cancellation of each positive K entry would make the two
right diagonal factors proportional by one scalar independent of
row and column. The anchor one would make their directions equal,
contradicting separation. Thus the actual matrix tail has six
distinct phases, least period six and no limit.

## 4. Exact structure and scope

[The independent fixed-matrix audit](../../../results/7x6/remove_row_6_from_compact_eight_six_cycle/AGENT2_EXACT_MATRIX_CHECK.json),
**10:51:30.686749–10:51:30.823091 UTC**, proves rank K=6 and all21
row pairs nonproportional. It uses rational elimination, an
independent complete720-term rank minor and exact row minors.
Positive invertible column scaling in(3) preserves both for M,
without substituting an approximate root into a rank calculation.

Positive row/column copies give analytic failures at every m>=7,n>=6
with suitable positive probability marginals, allowing repeated
directions. Neither uniform rows nor all-distinct larger-family
directions is inferred from copying alone. Actual M and start
depend on the real root, not claimed rational or integer.

The source label describes numerical provenance, not equality with
an older eight-row orbit. No older root identity, stability,
attraction, actual-input openness, seven-row five-column example
or global row minimum is asserted. A new compact seven-row K/r
rounding must receive its own independent root/model verification.
