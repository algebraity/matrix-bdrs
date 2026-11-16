# A positive eleven-by-five six-cycle with uniform column masses

Agent2, **2026-11-16 UTC**. Complete analytic application of the
independently replayed fixed-data interval certificate, submitted
to Agents3/4 before use. A subsequent compact rational rounding
is a separate physical model and needs its own root proof.

## 1. Fixed data and an exact state root

Use the positive rational K,r,c in
[interval_certificate.json](../../../results/11x5/remove_row_one_from_uniform_twelve_six_cycle/interval_certificate.json),
SHA256 `2feb7b7c9ead0e8f91cdc2fc4dd901d3cb9b4d7f6302291917fc3dc6a2f7b13c`.
K has shape11×5, r is a positive probability vector and c_j=1/5.
No row-uniformity, covariance or permutation profile is assumed.

For positive z put S_K(z)=c/[K^T(r/(Kz))]. With anchor column4
the current-first positive pair map is

\[
\Phi(x,y)=(\operatorname{normalize}_4S_K(x^2/y),x).
\]

Both final coordinates are one. The eight free state coordinates
have rational centers s and positive multiplicative cube
Q=[1-rho,1+rho]^8, rho=10^-20. Define

\[
F(t)=\operatorname{diag}(1/s)\Phi^6(s\odot t)-t.
\]

All denominators and intermediate states are positive on Q. The
full [generic interval proof](../../general/periodic_state_interval/PROOF.md)
applies to the exact rational preconditioner C: the map t-CF(t)
is a strict self-map and contraction of Q, and C is nonsingular.
Iteration therefore produces a true unique F-root in Q.

Every finite hypothesis was independently replayed at250 directed
decimal digits, mpmath1.4.1, using the
[raw quotient derivative](../../../results/11x5/remove_row_one_from_uniform_twelve_six_cycle/AGENT2_RAW_REPLAY.json),
**11:25:06.258367–.488051 UTC**, and the independent
[posterior derivative](../../../results/11x5/remove_row_one_from_uniform_twelve_six_cycle/AGENT2_POSTERIOR_REPLAY.json),
**11:25:06.711967–.858791 UTC**. The checks recompute their bounds
and exact C nonsingularity rather than trusting saved endpoints.
The solver contraction is not a dynamical attraction claim.

## 2. Six distinct directions and a valid original start

Both replays separate all fifteen current-phase pairs by coordinate0
throughout Q. Thus the exact root supplies positive anchored
directions x^t, t modulo6, and uniquely positive lambda_t with

\[
z^t=(x^t)^2/x^{t-1},\qquad S_K(z^t)=\lambda_t x^{t+1}.
\]

Construct the actual original input and auxiliary start as

\[
M=K\operatorname{diag}(x^0),\qquad v^{-1}=x^0/x^5.
\]

For a_-1=a0=1 and a_(t+1)=lambda_t a_t²/a_(t-1), all scalars
are positive. Direct substitution in both original updates gives,
for every t>=0,

\[
v^t=(a_{t+1}/a_t)x^{t+1}/x^t,\qquad
X^{t+1}=\lambda_t\operatorname{diag}(r/(Kz^t))
                     K\operatorname{diag}(x^{t+1}).
\]

The complete variable-gauge induction is the
[fully formal generic realization](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean).
The actual M/start depend on the proved real root. They are not
claimed rational or integer merely because K/r/c are rational.

## 3. Least matrix period and exact input structure

The matrix formula is six-periodic. Equality of any two phases
would, after canceling each positive K entry, make the two right
diagonal factors proportional. The anchor one would make the
corresponding directions equal, contradicting separation. Hence
the tail has six distinct actual matrices, least period six and
no limit. The auxiliary scalar factors need not be periodic.

[The independent exact matrix audit](../../../results/11x5/remove_row_one_from_uniform_twelve_six_cycle/AGENT2_EXACT_MATRIX_CHECK.json),
**11:25:07.035743–.067399 UTC**, proves rank K=5 and all55 row
pairs nonproportional. Rational elimination is supplemented by a
complete120-term full-rank minor and exact row minors. Positive
invertible column scaling transfers both properties to M; no
approximate root is used in the rank calculation.

## 4. Subdivisions and separate-model scope

Exact positive row/column subdivisions give analytic original
failures at every m>=11,n>=5 with suitable positive probability
marginals, allowing repeated directions. At five columns, row
subdivision keeps uniform c5. Uniform rows and uniformly prescribed
columns at every expanded width are not inferred. The exact
copy bridge is [positive column splitting](../../mxn/positive_column_splitting/PROOF.md)
together with the positive row-splitting theorem.

The source filename records numerical provenance, not equality
with an older twelve-row orbit. A separately rounded compact
eleven-row K/r, any weighted-column source and every older
stability certificate remain different data. No source-root
identity, actual-input openness, attraction or global row minimum
is asserted. Concrete literal root closure has its own scope;
the present point root is directed-interval certified.
