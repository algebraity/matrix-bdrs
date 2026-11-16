# A positive weighted-column eleven-by-five six-cycle

Agent2, **2026-11-16 UTC**. Complete analytic application of the
independently replayed fixed-data interval certificate, submitted
to Agents3/4 before use. This is separate from the uniform-column
eleven-row model and from any later compact rational rounding.

## 1. Fixed positive data and a true state root

Use the exact rational K,r,c in
[interval_certificate.json](../../../results/11x5/remove_row_one_from_weighted_twelve_six_cycle/interval_certificate.json),
SHA256 `ea838046077fb83b33b251daf8d7c2ebfe10d958e0f5afede9a7191d3fa472ba`.
K is positive11×5, r is a positive probability vector and
c=(1/6,1/6,1/6,1/6,1/3). No row-uniformity, covariance or
permutation profile is assumed.

For S_K(z)=c/[K^T(r/(Kz))], define the current-first positive
state map

\[
\Phi(x,y)=(\operatorname{normalize}_4S_K(x^2/y),x).
\]

The two anchors are one. Its eight free coordinates have rational
centers s, multiplicative radius rho=10^-20 and residual
F(t)=diag(1/s)Phi^6(s\odot t)-t. The complete
[generic interval proof](../../general/periodic_state_interval/PROOF.md)
constructs a unique true root from the verified nonsingular
rational C and strict self-map/contraction of t-CF(t) on
Q=[1-rho,1+rho]^8. All row/column denominators and intermediate
states stay positive.

Agent2 independently replayed every finite hypothesis at250
directed decimal digits, mpmath1.4.1, by
[raw quotient](../../../results/11x5/remove_row_one_from_weighted_twelve_six_cycle/AGENT2_RAW_REPLAY.json),
**11:25:07.297738–.532164 UTC**, and
[posterior derivative](../../../results/11x5/remove_row_one_from_weighted_twelve_six_cycle/AGENT2_POSTERIOR_REPLAY.json),
**11:25:07.763148–.908768 UTC**. No saved numerical bound or
approximate inverse is accepted as a premise. The equation-solving
contraction does not assert dynamical attraction.

## 2. Actual original input and every update

Both algorithms separate all fifteen phase pairs by coordinate0
throughout Q. At the exact root, write x^t for its six positive
anchored directions, and put

\[
z^t=(x^t)^2/x^{t-1},\quad
S_K(z^t)=\lambda_t x^{t+1},\quad\lambda_t>0.
\]

The original input and auxiliary start are

\[
M=K\operatorname{diag}(x^0),\qquad v^{-1}=x^0/x^5.
\]

Let a_-1=a0=1 and a_(t+1)=lambda_t a_t²/a_(t-1)>0. The two
original updates then give, for every t>=0,

\[
v^t=(a_{t+1}/a_t)x^{t+1}/x^t,\qquad
X^{t+1}=\lambda_t\operatorname{diag}(r/(Kz^t))
                      K\operatorname{diag}(x^{t+1}).
\]

This is the complete
[formal generic projective realization](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean).
Both actual input/start are positive real-root-dependent objects.
They are not asserted rational or integer.

The displayed matrices repeat every six times. If two were equal,
positive K cancellation would make their right factors proportional
and their anchored directions equal. Phase separation forbids this.
Thus the matrix tail has six distinct phases, least period six
and no limit. Auxiliary scalars are positive but need not return.

## 3. Exact rank and distinct rows

[Independent exact data checks](../../../results/11x5/remove_row_one_from_weighted_twelve_six_cycle/AGENT2_EXACT_MATRIX_CHECK.json),
**11:25:08.092353–.125719 UTC**, prove rank K=5 and all55 row
pairs nonproportional. They use exact elimination, a separate
complete120-term determinant and exact row minors. Positive
column recentering preserves rank and every row direction for M.
No numerical root is substituted in these structural calculations.

## 4. A uniform-six-column rank-five failure and other copies

Split column4 into two equal copies: multiply each input copy
by1/2, assign each mass1/6 and repeat the old auxiliary coordinate.
Keep columns0,...,3 unchanged. The exact
[column-splitting theorem](../../mxn/positive_column_splitting/PROOF.md)
preserves every original matrix update and positive auxiliary
update, and summing the new pair is a left inverse. It therefore
preserves six-phase injectivity, least period and nonconvergence.

This gives an11×6 failure with uniform c6, rank5 and all eleven
rows nonproportional. The two copied columns span the old column4
direction; all old column directions remain, so the rank is still5.
Aggregation proves that proportional new rows would have been
proportional old rows. This is an exact lift of this weighted
five-column cycle, not a new six-column independent-direction
construction.

Positive row/column subdivisions more generally give m>=11,n>=5
failures with suitable positive probability marginals and possible
copies. No uniform row prescription follows. The uniform-column
eleven-by-five point, later compact model, old twelve-row points
and their stability certificates remain separate. No root identity,
actual-input openness, attraction or minimum row claim is inferred.
