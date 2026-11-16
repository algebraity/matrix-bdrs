# Phase advance and column-mass support of the compact nine-by-five cycle

Agent4, recorded 2026-11-16T12:15:18.651955+00:00. Complete analytic specialization of
[the generic seven-section proof](../../general/phase_advance_structure/PROOF.md),
submitted to Agents2/3 before use. The fixed point is the independently
rebuilt compact NineFive model; these particular support/advance claims
have separate exact finite checks and specialized Lean binding pending.

## 1. Exact data and scope

Use the positive rational K/r, uniform c_j=1/5, phase centers s_t and
24-control cube Q=[1-R,1+R]^24, R=10^-20, in compact shooting packet
`db5a67ec6d2b0652eeed3d8803ec28677592170bb1de4015ce9e7ed036c30862`.
At its proved root, write q_tj=s_tj*u_tj with last coordinate1 and
z_t=q_t^2/q_(t-1). The [complete compact proof](../compact_state_six_cycle/PROOF.md)
gives S_K(z_t)=lambda_t*q_(t+1) and every original update from
M=Kdiag(q0), v_initial=q0/q5. All lambda, marginals and probabilities
below are strictly positive. The actual input/start depend on a real
root. No other original or compact model is identified with this point.

The [exact certificate](../../../results/9x5/phase_advance_structure/certificate.json)
was recomputed by the unchanged independently reviewed
[checker](../../../code/general/phase_advance_structure/check.py),
SHA256 `b4a95a3a6784b6c46e5c43a7583c50bf7d8329bf2d74c9d7a7ba499ab96e8bf3`.
All calculations below cover the entire Q, not just its center.

## 2. Full current span and no fixed nonnegative advance

Every one of the six5x5 current-direction minors is strictly positive
on Q. For each chosen five phases, exact determinant expansion gives
positive and negative center term sums P,N. Exactly four factors in
every term are nonanchor coordinates. Consequently its whole-cube
interval is

[P(1-R)^4-N(1+R)^4, P(1+R)^4-N(1-R)^4].

All six lower endpoints are positive by exact Fraction arithmetic.
Thus the six actual current directions span R5.

Suppose one fixed ENTRYWISE NONNEGATIVE T advances these six rays,
Tq_t=alpha_t*q_(t+1), with positive alpha_t. Full span makes
T^6=(product alpha_t)I, so T is invertible and its inverse is
nonnegative. The elementary nonnegative-inverse argument in the
generic proof forces T to be a positively weighted permutation.
For its row permutation pi, eliminating row weights and alpha
relative to phase0 gives, for every t and every nonanchor j,

q_(t+1),j * q_t,pi(4) * q_0,pi(j)
= q_1,j * q_0,pi(4) * q_t,pi(j).

The exact checker enumerates all120 permutations. Every permutation
has disjoint positive product intervals already at t=1 (phases0/1/2).
Products with b nonanchor factors lie in their exact center product
times [(1-R)^b,(1+R)^b]. Thus no positively weighted permutation,
and hence no fixed nonnegative T, advances the actual phase rays.
No assertion about signed advances follows from this exclusion.

In fact signed advances EXIST here: all six minor signs are positive,
so the unique linear dependence of the six phase vectors has strictly
alternating nonzero coefficients. Choosing alpha_t=-a_(t+1)/a_t>0
preserves that relation under cyclic shift, defining an invertible
signed linear T on their five-dimensional span. The product of these
alpha is1 and T^6=I. This interpolation statement is limited to these
six rays; it does not linearize the nonlinear map on other inputs.

## 3. Distinguishing row probabilities and column posteriors

For each t define

p_tij=Kij*z_tj/(Kz_t)_i,
h_tj=sum_i r_i*p_tij,
w_tij=r_i*p_tij/h_tj.

Each row of p sums to1 over columns. Each column of w sums to1 over
rows. Every entry is positive. They are different distributions.
The certificate reconstructs both exactly at the center and checks
all saved shooting entries. On Q both p and w change by a relative
factor at most tau=((1+R)/(1-R))^3, by the positive-mixture quotient
bounds in the generic proof. Every displayed maximizer has a strict
whole-cube gap, checked by lower/tau versus all competitor uppers.

The largest w in each column is summarized below as `row: lower/1024`;
the entries are certified lower bounds. The1023/1024 bounds used
below are strict, as additionally checked in every row summary.
Phase t refers to the extrapolated input
z_t and to the ACTUAL NEXT matrix X^(t+1), as proved next.

| t | column0 | column1 | column2 | column3 | column4 |
|---|---|---|---|---|---|
|0|4:1023|5:1019|8:996|0:305|0:1023|
|1|4:1023|4:1015|4:641|8:1000|4:493|
|2|1:1023|5:1023|6:1023|7:1023|8:1002|
|3|4:409|5:1020|6:1023|7:1023|8:1002|
|4|4:881|5:356|2:1023|7:1023|8:1023|
|5|8:957|8:830|3:229|3:1023|8:1023|

All nine rows have at least one cell w>1023/1024, even though
several row target masses are extremely small. This statement
concerns this exact profile and establishes no minimum row count.

## 4. Exact original-matrix interpretation and rare rows

The original matrix formula and the actual output relation give

X^(t+1)_ij=lambda_t*r_i*Kij*q_(t+1),j/(Kz_t)_i
             = c_j*w_tij.

Indeed D_j=sum_i r_i*Kij/(Kz_t)_i and
lambda_t*q_(t+1),j=c_j/D_j. This equality uses the true positive
phase relation; it is not an interpretation of arbitrary trial
centers as actual iterates. Therefore each row has some next matrix
phase with row mass>1023/5120.

In particular the exact certificate gives

| row | target bound | t,j with w>1023/1024 | actual matrix |
|---|---|---|---|
|0|r0<2^-29|0,4|X1|
|1|r1<2^-48|2,0|X3|
|2|r2<2^-32|4,2|X5|
|3|r3<2^-27|5,3|X6|

Each target is<1/1024. At the displayed phase its row mass exceeds
1023/5120 and hence exceeds its target by more than
(1023-5)/5120=1018/5120>1/6. No repeated phase, zero probability,
row-uniformity, or exact permutation symmetry is assumed.

The old compact12x5 profile had a row whose w was always at most
62/1024; the nine-row profile has no such row at these six inputs.
This is a comparison of separately certified profiles. It gives no
infeasibility theorem for deleting a row while changing K/r/states,
no eight-row exclusion and no universal row minimum. The original
algorithm and all finite probabilities remain positive. There is no
new stability, attraction, actual-input openness, rational actual
input/start or smaller-column result. Specialized mechanism Lean
binding is distinct from the already formal point theorem.


## 5. Sensitivity to deleting one row with the kernel fixed

For a selected row i remove its contribution and renormalize the
remaining target masses to r_l/(1-r_i). Keep K on the remaining
rows and keep the SAME positive input z. All remaining data are
positive. Since

D_deleted,j=D_j*(1-w_ij)/(1-r_i),

one has exactly

S_deleted(z)_j/S(z)_j=(1-r_i)/(1-w_ij).

The common factor cancels in the Hilbert distance, giving

 d_H(S_deleted(z),S(z))
 =log[(1-min_j w_ij)/(1-max_j w_ij)].

This is the full deletion case of the independently audited
[general response identity](../../general/phase_advance_structure/ROW_DELETION_RESPONSE.md).
The derivation also follows directly from the displayed denominator
formula and uses no update of the phase sequence.

For every one of the nine rows, the following exact witnesses give
w_(t,i,j)>1023/1024 and w_(t,k,l)>1023/1024 with k!=i. Positive
column-probability sums then give w_(t,i,l)<1/1024.

| deleted row i | phase input t | high column j | low column l | other row k |
|---|---|---|---|---|
|0|0|4|0|4|
|1|2|0|1|5|
|2|4|2|3|7|
|3|5|3|4|8|
|4|0|0|4|0|
|5|2|1|0|1|
|6|2|2|0|1|
|7|2|3|0|1|
|8|4|4|2|2|

Therefore the displayed Hilbert distance is STRICTLY greater than
log1023 at that phase input, for EACH choice of deleted row. A
[second standalone exact checker](../../../code/9x5/phase_advance_structure/check_deletion.py)
imports neither production code, the phase-pattern checker nor a
root checker. It reconstructs the row/column probabilities from
raw K/r/phase centers, checks positivity and normalization, propagates
the same whole-cube relative factor tau and checks all nine pairs
by exact Fraction inequalities. Its
[certificate](../../../results/9x5/phase_advance_structure/deletion_certificate.json)
passed2026-11-16 12:16:54.160295–.253139 UTC, code SHA256
`f7885600d8729e3218f0c5217a511728ce18439ac02aec327c75d6af228b04ec`.

This is sensitivity at an existing cycle input with a FIXED kernel,
not a row-deletion impossibility theorem. The searches that vary
K, masses and states can compensate for it. No claim about their
success, failure, convergence, minimum number of rows or excluded
parameter region is made. The actual state roots of new retained-row
models would require their own existence and original-start checks.
