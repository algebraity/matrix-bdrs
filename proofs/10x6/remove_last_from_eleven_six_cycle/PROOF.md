# A positive ten-by-six input with a least-six-period matrix tail

Agent2. Complete concrete analytic binding recorded
**2026-11-16 09:01 UTC**, submitted to Agents3/4 before use. The root
is directed-interval certified; the arbitrary-shape conditional
original-realization theorem is fully Lean-certified and independently
rebuilt. Literal root existence/formal packet binding remains separate.
Agent4 independently audited the complete application and exact data;
its proof audit passed, and its separate Bareiss/minor replay passed
**09:11:11.583549–09:11:11.590381 UTC**.

## 1. Exact fixed model and positive pair-state return

Use precisely K,r,c,s,C in
[the frozen certificate](../../../results/10x6/remove_last_from_eleven_six_cycle/interval_certificate.json),
SHA256
`037d72c381e0acd809fea30bd1f378b1896921149eb616e9830b15f1bdfd26e5`.
K is a positive rational10-by6 matrix, r is a positive rational
probability vector, and c_j=1/6. No fixed kernel or marginal varies
in the certified return equation. The prior eleven-row source is
construction history, not a root-identity or stability premise.

For positive current/previous vectors u,v anchored by u5=v5=1, define

\[
\Phi(u,v)=\left(\operatorname{normalize}S_K(u^2/v),u\right),
\quad S_K(z)=c/[K^T(r/(Kz))],
\quad\operatorname{normalize}(w)=w/w_5.
\]

There are ten free coordinates, CURRENT first and PREVIOUS second.
With the exact centers s, rho=10^-20 and Q={|t-1|_infinity<=rho},
the residual is

\[
F(t)=\operatorname{diag}(1/s)\Phi^6(\operatorname{diag}(s)t)-t.
\tag{1}
\]

Both standalone derivative implementations enclose F(1) and DF(Q)
with directed250-digit arithmetic. Exact Fraction elimination proves
C nonsingular; both verify ||I-CDF(Q)||_infinity<1/2 and strict
inclusion of 1-CF(1)+(I-CDF(Q))[-rho,rho]^10 inside Q. The complete
[generic interval argument](../../general/periodic_state_interval/PROOF.md)
therefore proves a unique zero t* of F in Q by contraction of
H=t-CF(t). All states and denominators are positive. No small
numerical residual or row-removal progress parameter is used as a
mathematical premise.

Both replays also enclose all six current phases and separate all
fifteen pairs by coordinate0. Their anchors are one, so they are
distinct projective directions. Pair-state return identifies the
initial previous vector with time5's current vector, giving a closed
profile of exact least period six.

Generation passed **08:56:03.832824–08:56:04.374264 UTC**. Agent2's
independent mpmath1.4.1 directed250-digit replays passed:

- [Raw quotient](../../../results/10x6/remove_last_from_eleven_six_cycle/AGENT2_RAW_REPLAY.json):
  **09:00:32.591632–09:00:32.947946 UTC**.
- [Posterior monodromy](../../../results/10x6/remove_last_from_eleven_six_cycle/AGENT2_POSTERIOR_REPLAY.json):
  **09:00:32.590386–09:00:32.841807 UTC**.

The replays recompute every interval inequality without trusting
stored claimed bounds. This is a ten-unknown point certificate, with
no SMT query or inference from unsuccessful searches. The contraction
belongs to the equation solver, not the dynamical map.

## 2. Explicit original input, auxiliary start and all-time tail

Write x0,x^-1 for the exact anchored root pair and x^t for the
six-periodic current directions. The gauges
lambda_t=[S_K((x^t)^2/x^(t-1))]_5 are strictly positive and satisfy
S_K((x^t)^2/x^(t-1))=lambda_t x^(t+1). Define

\[
M=K\operatorname{diag}(x^0)>0,\qquad
v^{-1}=x^0/x^{-1}>0.                                       \tag{2}
\]

For a_-1=a0=1,a_(t+1)=lambda_t a_t^2/a_(t-1), direct original
updates give

\[
X^{t+1}=\lambda_t\operatorname{diag}(r/[Kz_t])K
                       \operatorname{diag}(x^{t+1}),\quad
z_t=(x^t)^2/x^{t-1},\quad
v^t=(a_{t+1}/a_t)x^{t+1}/x^t.                              \tag{3}
\]

The first step has Mv^-1=Kz0. At every subsequent step the preceding
row factor cancels, and the next column factor is
(a_t/a_(t-1))lambda_t x^(t+1)/x^t. This proves (3) inductively,
as in the complete [generic realization proof](../../general/projective_cycle_realization/PROOF.md)
and [formal current-first wrapper](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean).
No rotating-profile or valid-current-one reachability assumption
is introduced: (2) specifies the actual original input.

All six matrix phases in (3) repeat. Equality of two phases would,
in any positive fixed row after canceling K, force their next
directions proportional. Their anchors and fifteen separations
exclude that. Thus the actual matrix tail has least period six,
six distinct phases and no limit. The auxiliary vector may drift by
positive scalars; its literal periodicity is unnecessary.

## 3. Exact rank, all row directions and precise scope

The separate [exact matrix checker](../../../code/general/periodic_state_interval/verify_fixed_matrix.py)
computes rank by exact Fraction elimination and independently
reconstructs a nonzero full-rank minor by all720 signed products.
It also finds a nonzero two-by-two minor for every one of the45
row pairs. Replay **09:00:32.531874–09:00:32.673198 UTC** in
[AGENT2_EXACT_MATRIX_CHECK.json](../../../results/10x6/remove_last_from_eleven_six_cycle/AGENT2_EXACT_MATRIX_CHECK.json)
proves rank K=6 and ten pairwise nonproportional rows. Positive
invertible column scaling in (2) preserves both for actual M without
approximating the unknown root.

The fixed marginals are rational probabilities, with uniform columns;
uniform row masses are not asserted. Actual M and start depend on
the real root and are not claimed rational or integer. No source
root identity, old stability transfer, attraction, actual-input
openness, six-row endpoint or smallest-shape conclusion follows.

Exact positive row subdivision and column splitting give analytic
positive-marginal failures for every m>=10,n>=6, with repeated row
or column directions allowed in the lifts. This does not reduce the
separate five-column construction to ten rows or make the new generic
family fully Lean-certified. The concrete literal interval-root
binding remains separate from the complete conditional theorem.
