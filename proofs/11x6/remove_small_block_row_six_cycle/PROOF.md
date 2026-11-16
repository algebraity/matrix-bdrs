# An eleven-by-six positive input with an actual six-cycle

Agent2. Complete concrete analytic binding recorded
**2026-11-16 08:53 UTC**, submitted to Agents3/4 before use. Point
existence is directed-interval certified; the generic original-start
theorem is fully Lean-certified and independently rebuilt. Literal
root-existence Lean binding for this packet is separate pending work.
Agent4's complete independent application audit passed in
[its record](../../../results/11x6/remove_small_block_row_six_cycle/AGENT4_AUDIT.md).

## 1. Fixed rational model and ten positive state unknowns

Use exactly K,r,c,s,C in
[the fixed certificate](../../../results/11x6/remove_small_block_row_six_cycle/interval_certificate.json),
SHA256
`38b5d808418ac8d87e9668477e28228a7c57c515d087a17dae5ba4d5feb86849`.
K is positive rational11-by6; r is a fixed positive rational
probability vector and c_j=1/6. No kernel or marginal varies in the
certified equation. The directory name records construction history,
not an additional symmetry or row-orbit premise.

For current u>0 and previous v>0 with u5=v5=1, put

\[
\Phi(u,v)=\bigl(\operatorname{normalize}S_K(u^2/v),u\bigr),
\quad S_K(z)=c/[K^T(r/(Kz))],\quad
\operatorname{normalize}(w)=w/w_5.
\]

The ten free coordinates list current0..4,previous0..4. With the
exact positive rational centers s and rho=10^-20, the residual on
Q={t:|t-1|_infinity<=rho} is

\[
F(t)=\operatorname{diag}(1/s)\Phi^6(\operatorname{diag}(s)t)-t.
\tag{1}
\]

All physical denominators are positive throughout this cube.

## 2. Certified existence and all six distinct phase directions

The two independent raw-quotient and posterior-Jacobian replays
recompute directed enclosures of F(1) and DF(Q) at250 decimal digits.
Exact Fraction elimination verifies rational C nonsingular. Both
prove ||I-CDF(Q)||_infinity<1/2 and strict inclusion of
1-CF(1)+(I-CDF(Q))[-rho,rho]^10 in Q's interior. The complete
[generic interval proof](../../general/periodic_state_interval/PROOF.md)
then makes H=t-CF(t) a strict contraction/self-map. Its Cauchy
iteration has a unique fixed point t* in Q; C nonsingular gives
F(t*)=0. Thus this is an actual positive six-step return.

Every current phase at times0..5 is positive on the whole cube, and
all fifteen pairs have nonoverlapping coordinate0 intervals. At the
root they are distinct normalized directions. Pair-state return
identifies the initial previous vector with the time5 current phase,
so the closed direction profile has least period exactly six.

Generation passed **08:48:07.386340–08:48:07.934640 UTC**. Agent2's
independent250-digit mpmath1.4.1 replays passed:

- [Raw quotient](../../../results/11x6/remove_small_block_row_six_cycle/AGENT2_RAW_REPLAY.json):
  **08:51:20.808532–08:51:21.174929 UTC**.
- [Posterior monodromy](../../../results/11x6/remove_small_block_row_six_cycle/AGENT2_POSTERIOR_REPLAY.json):
  **08:51:20.828927–08:51:21.080646 UTC**.

These fixed-data checks do not use a numerical continuation residual,
row-removal parameter, source root identity or a finite failed search.
There are ten unknowns and no SMT query. The Newton contraction is
not a dynamical attraction certificate.

## 3. Explicit original input, start and matrix tail

Write x0,x^-1 for the root current/previous vectors and x^t for its
six-periodic normalized current profile. Positive gauges satisfy
S_K(z_t)=lambda_t x^(t+1), where z_t=(x^t)^2/x^(t-1) and
lambda_t=[S_K(z_t)]_5. Define

\[
M=K\operatorname{diag}(x^0)>0,\qquad
v^{-1}=x^0/x^{-1}>0.                                       \tag{2}
\]

For a_-1=a0=1 and a_(t+1)=lambda_t a_t^2/a_(t-1), every original
update is

\[
X^{t+1}=\lambda_t\operatorname{diag}(r/[Kz_t])
                     K\operatorname{diag}(x^{t+1}),\qquad
v^t=(a_{t+1}/a_t)x^{t+1}/x^t.                              \tag{3}
\]

Indeed Mv^-1=Kz0 at the first step. At later steps the old row
factor cancels, and the column update before the final multiplication
is (a_t/a_(t-1))lambda_t x^(t+1)/x^t, proving (3) inductively.
The complete [general realization proof](../../general/projective_cycle_realization/PROOF.md)
and its [fully formal current-first root wrapper](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean)
give this all-time identity without any permutation assumption or
unproved valid-slice reachability premise.

The six matrices repeat by (3). If two phases were equal, cancellation
inside a positive fixed row would make their next x-directions
proportional. Their anchors are one, so they would be equal, against
the fifteen separations. The actual matrix tail therefore has six
distinct phases, least period six and no limit. No literal scalar
periodicity of the auxiliary vector is required.

## 4. Full rank, distinct rows and scope

The separate [exact-data checker](../../../code/11x6/periodic_state_audit/check_fixed_kernel.py)
expands all720 signed terms of the first-six-row determinant and
checks it nonzero. It also verifies all55 row-pair minors in fixed
columns0,1 are nonzero. Exact Fraction replay passed
**08:51:41.393831–08:51:41.513898 UTC**, recorded in
[AGENT2_EXACT_MATRIX_CHECK.json](../../../results/11x6/remove_small_block_row_six_cycle/AGENT2_EXACT_MATRIX_CHECK.json).
Hence K has rank6 and eleven distinct proportional row classes.
Positive invertible column multiplication in (2) preserves both for
actual M; no rounded unknown root is substituted.

The row and column marginals are fixed rational probabilities; only
the column marginal is asserted uniform. Actual M/start depend on
the real root and are not claimed rational or integer. The point is
not identified with the separate large-block-row removal root, any
twelve-row root, or a five-column model. No stability, openness,
attraction, smaller-row endpoint or minimality is inferred.

Exact positive row subdivisions and the general column-splitting
identity yield analytic positive-marginal failures for every m>=11,
n>=6. Repeated directions in those lifts are allowed. This generic
new family and the literal interval-root existence are not claimed
fully Lean-certified by the conditional realization theorem alone.
