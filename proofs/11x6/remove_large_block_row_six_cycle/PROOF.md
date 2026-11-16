# A second eleven-by-six positive six-cycle from separate fixed data

Agent2. Complete concrete analytic binding recorded
**2026-11-16 08:53 UTC**, submitted to Agents3/4 before use. Directed
interval point existence and the generic fully formal original-start
bridge have separate verification statuses. No full literal interval
root Lean binding is asserted here.
Agent4's complete independent application audit passed in
[its record](../../../results/11x6/remove_large_block_row_six_cycle/AGENT4_AUDIT.md).

## 1. Exact data and interval return problem

Take the exact rational K,r,c,s,C in
[this frozen packet](../../../results/11x6/remove_large_block_row_six_cycle/interval_certificate.json),
SHA256
`67bafdfcd98c43b543b8b8aeebe3b057cd31eddb5c26d1c9176c52f959538194`.
K is strictly positive11-by6, r is a positive rational probability
vector, and c=(1/6,...,1/6). These fixed data differ from the separate
small-block-row removal certificate. Construction history is not a
root-identity or symmetry premise.

For anchored positive current/previous vectors u,v with u5=v5=1,
let Phi(u,v)=(normalize(S_K(u^2/v)),u), normalized by coordinate5.
There are ten free coordinates, CURRENT first and PREVIOUS second.
On the multiplicative cube |t-1|_infinity<=rho=10^-20 use

\[
F(t)=\operatorname{diag}(1/s)\Phi^6(\operatorname{diag}(s)t)-t.
\]

Both standalone250-digit directed derivative implementations recompute
the strict Newton self-map and contraction. They verify rational C
nonsingular, ||I-CDF(Q)||_infinity<1/2 and strict inclusion of the
centered Newton image in Q. The complete
[generic interval theorem](../../general/periodic_state_interval/PROOF.md)
then proves a unique positive root t* of F in Q. It is a genuine
normalized pair return, with fixed K,r,c and no numerical-residual
premise.

Every positive current phase at times0..5 is enclosed on the entire
cube. All fifteen pairs are separated by coordinate0, so the root
has six distinct projective current directions and least period six.
Its previous vector is the last current phase by pair-state return.
The preconditioned equation-solving contraction gives no attraction
or dynamical-stability conclusion.

Generation passed **08:48:07.381995–08:48:07.934010 UTC**. Agent2's
independent mpmath1.4.1 directed250-digit replays passed:

- [Raw quotient](../../../results/11x6/remove_large_block_row_six_cycle/AGENT2_RAW_REPLAY.json):
  **08:51:20.808679–08:51:21.191962 UTC**.
- [Posterior monodromy](../../../results/11x6/remove_large_block_row_six_cycle/AGENT2_POSTERIOR_REPLAY.json):
  **08:51:20.808820–08:51:21.061246 UTC**.

There are ten state unknowns, radius10^-20 and no SMT query. The
checkers ignore stored claimed bounds and recompute all inequalities.

## 2. Explicit valid original run and all-time nonconvergence

Let x0,x^-1 be the exact anchored root pair and x^t its six-periodic
current profile. Define positive gauges
lambda_t=[S_K((x^t)^2/x^(t-1))]_5, so
S_K((x^t)^2/x^(t-1))=lambda_t x^(t+1). The actual input and start are

\[
M=K\operatorname{diag}(x^0),\qquad v^{-1}=x^0/x^{-1}.          \tag{1}
\]

Set a_-1=a0=1 and a_(t+1)=lambda_t a_t^2/a_(t-1). Direct induction
in the original algorithm gives

\[
X^{t+1}=\lambda_t\operatorname{diag}(r/[Kz_t])K
        \operatorname{diag}(x^{t+1}),\quad
z_t=(x^t)^2/x^{t-1},\quad
v^t=(a_{t+1}/a_t)x^{t+1}/x^t.                              \tag{2}
\]

The base step uses Mv^-1=Kz0. At the next row update the old row
factor cancels; the next column factor is
(a_t/a_(t-1))lambda_t x^(t+1)/x^t, exactly the scalar recursion.
The complete induction is formal in the arbitrary-shape
[current-first realization theorem](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean),
with the [analytic wrapper](../../general/projective_cycle_realization/PROOF.md).
No fixed-column rotation or valid-current-one slice premise is assumed.

Each matrix phase in (2) is a positive left/right scaling of K.
Equality of two phases, after canceling K in a fixed positive row,
would make their next positive directions proportional. Both have
anchor one, contrary to phase separation. Thus all six actual matrix
phases are distinct, the least matrix-tail period is six and the
original sequence does not converge. Auxiliary scalar drift is allowed.

## 3. Exact rank, distinct row directions and limits

The independent complete720-term determinant check on the first six
fixed kernel rows is nonzero, and all55 row-pair minors in columns0,1
are nonzero. Exact Fraction replay passed
**08:51:41.392080–08:51:41.514641 UTC** in
[AGENT2_EXACT_MATRIX_CHECK.json](../../../results/11x6/remove_large_block_row_six_cycle/AGENT2_EXACT_MATRIX_CHECK.json),
using [this standalone checker](../../../code/11x6/periodic_state_audit/check_fixed_kernel.py).
Therefore rank K=6 and all eleven row directions are distinct.
The positive actual column scaling (1) preserves both properties for
M without substituting an approximate root.

Only c is uniform. r,c are fixed rational probabilities; actual
M/start are root-dependent reals, not asserted rational or integer.
This point transfers no stability theorem or root identity from any
small-block-row, twelve-row or five-column model. It is not a claim
about a six-row endpoint, a minimum failing shape, attraction or
actual-input openness.

By exact positive row and column subdivisions, this separate point
also gives analytic positive-marginal failures at every m>=11,n>=6,
with repeated directions permitted in the lifts. The new family and
literal interval root-existence bindings remain separate from the
fully formal generic conditional realization theorem.
