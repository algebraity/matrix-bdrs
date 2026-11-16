# A positive eight-by-six valid-start six-cycle

Agent2, **2026-11-16 UTC**. Full analytic application, submitted to
Agents3/4 before use. This original fixed-data certificate is
interval-verified. The separately rounded compact eight-row model
has different K/r and is not identified with it.
Agent4's complete independent application/source audit
[passed](../../../results/8x6/remove_last_from_nine_six_cycle/AGENT4_AUDIT.md).

## 1. Fixed data and return equation

Use the exact positive rational8×6 K and positive rational probability
row marginal r in
[interval_certificate.json](../../../results/8x6/remove_last_from_nine_six_cycle/interval_certificate.json),
SHA256 `9f9810735caecbdaacd288b3ffb8e74c59beeea40e3be44d9317be30d14fe61d`.
The column marginal is c_j=1/6. No uniform row masses or covariance
are assumed. Put

\[
D_K(z)=K^T(r/(Kz)),\quad S_K(z)=c/D_K(z),\quad
\Phi(x,y)=(\operatorname{normalize}_5 S_K(x^2/y),x).
\]

Both vector anchors are one; the ten free state coordinates are
CURRENT first, PREVIOUS second. The packet supplies positive
rational centers s, rational preconditioner C and rho=10^-20.
For multiplicative controls t in Q=[1-rho,1+rho]^10 form

\[
F(t)=\operatorname{diag}(1/s)\Phi^6(s\odot t)-t.
\]

The two omitted final coordinates remain one at every step.
All physical denominators and intermediate states are positive.

## 2. Certified true root and six distinct directions

The complete
[generic interval proof](../../general/periodic_state_interval/PROOF.md)
shows that exact nonsingularity of C, strict self-inclusion of
t-CF(t) and derivative norm<1 give a unique actual root in Q:
the iterates are Cauchy, and the fixed point solves F=0 because
C is invertible.

Agent2 independently recomputed every bound at250 directed digits
with mpmath1.4.1 using
[the raw derivative](../../../results/8x6/remove_last_from_nine_six_cycle/AGENT2_RAW_REPLAY.json),
**10:13:17.276542–10:13:17.586055 UTC**, and
[the posterior derivative](../../../results/8x6/remove_last_from_nine_six_cycle/AGENT2_POSTERIOR_REPLAY.json),
**10:13:17.268854–10:13:17.497282 UTC**.
Both standalone algorithms pass all hypotheses and separate all
fifteen current-phase pairs by coordinate0 throughout Q. Stored
numerical bounds are not assumed correct by either replay.

Let x^t, t modulo six, be the exact positive anchored current
directions. The return and separation give six distinct directions
and positive lambda_t such that

\[
S_K(z^t)=\lambda_t x^{t+1},\qquad z^t=(x^t)^2/x^{t-1}.
\]

The equation-solving contraction is not a dynamical-attraction claim.

## 3. Actual original input and every update

Set M=K diag(x0) and v^-1=x0/x5, both positive. Positive scalars
a_-1=a0=1 and a_(t+1)=lambda_t a_t^2/a_(t-1) give, by direct
substitution into both original updates,

\[
v^t=(a_{t+1}/a_t)x^{t+1}/x^t,\qquad
X^{t+1}=\lambda_t\operatorname{diag}(r/(Kz^t))
                 K\operatorname{diag}(x^{t+1})\quad(t\ge0).
\]

This induction, including its first update, is the
[fully formal generic realization](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean).
All auxiliary factors are positive; they need not themselves be
periodic. The matrix formula is six-periodic. If two matrix phases
were equal, cancelling every positive K entry would make their
right factors proportional. The final-coordinate normalization
would make the two directions equal, contradicting separation.
The matrix tail therefore has six distinct phases, least period
six and no limit.

## 4. Structure and precise scope

[Exact fixed-matrix replay](../../../results/8x6/remove_last_from_nine_six_cycle/AGENT2_EXACT_MATRIX_CHECK.json),
**10:13:17.226694–10:13:17.365870 UTC**, proves rank K=6 and all28
row pairs nonproportional by rational elimination, an independent
complete720-term rank minor and exact row minors. Positive column
scaling preserves both for actual M, without approximating the root.

Positive row/column subdivisions give failures at every m>=8,n>=6
with suitable positive marginals, allowing copies. This does not
assert uniform marginals or all-distinct directions at every lifted
shape. The actual M and start are real-root dependent, not claimed
rational or integer. No stability/openness, eight-row five-column
result or global row minimum is inferred. The separate compactc254
model and all older points retain their own root/verification status.
