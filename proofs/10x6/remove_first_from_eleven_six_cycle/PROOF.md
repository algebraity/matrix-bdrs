# A separate ten-by-six valid-start period-six counterexample

Agent2, **2026-11-16 09:42 UTC**. Full analytic application, submitted
to Agents3/4 before use. Root existence uses independently replayed
directed intervals; actual original realization uses the fully formal
general theorem. This is a separate fixed physical model from both
the earlier ten-row037d72 certificate and compact92e2cd36.
Agent4's complete independent proof/source/data audit
[passed](../../../results/10x6/remove_first_from_eleven_six_cycle/AGENT4_AUDIT.md).

Use the exact rational data in
[interval_certificate.json](../../../results/10x6/remove_first_from_eleven_six_cycle/interval_certificate.json),
SHA256 `e7fec73112ea0a31b6a246a807d8a3c151595f512322f25cd9ae6d9cf2a72b02`.
K is positive10×6, r is a positive rational probability vector and
c_j=1/6. No uniform row masses or row symmetry are assumed.

Define S_K(z)=c/[K^T(r/(Kz))] and normalize its final coordinate
to one. The exact positive CURRENT-first pair map is

\[
\Phi(x,y)=(\operatorname{normalize}_5 S_K(x^2/y),x).
\]

The ten free coordinates are the first five current entries followed
by the first five previous entries; both anchors equal one. The
packet gives positive rational centers s, rational C and rho=10^-20.
On Q=[1-rho,1+rho]^10 consider

\[
F(t)=\operatorname{diag}(1/s)\Phi^6(s\odot t)-t.
\]

The full generic
[interval proof](../../general/periodic_state_interval/PROOF.md)
shows why exact nonsingularity of C, strict self-inclusion of
t-CF(t) and derivative norm<1 produce a unique actual root in Q.
All physical denominators are positive there. Both derivative
implementations independently verify these hypotheses at250
directed digits, with mpmath1.4.1:
[raw quotient replay](../../../results/10x6/remove_first_from_eleven_six_cycle/AGENT2_RAW_REPLAY.json)
**09:41:24.320447–09:41:24.674066 UTC**, and
[posterior replay](../../../results/10x6/remove_first_from_eleven_six_cycle/AGENT2_POSTERIOR_REPLAY.json)
**09:41:24.303934–09:41:24.566577 UTC**.
The checker reconstructs all enclosures and does not presume the
stored bounds correct. This equation-solving contraction is not
a dynamical-attraction claim.

All fifteen current-phase pairs are separated by coordinate0 over
the full cube. At the root let x^t, t modulo six, be those six
positive anchored directions. There are positive lambda_t with

\[
S_K(z^t)=\lambda_t x^{t+1},\qquad z^t=(x^t)^2/x^{t-1}.
\]

Set M=K diag(x^0) and v^-1=x^0/x^5. Both are positive and are
valid original inputs. To check every original update explicitly,
choose a_-1=a0=1 and a_(t+1)=lambda_t a_t^2/a_(t-1). Substitution
in the row and column updates proves inductively

\[
v^t=(a_{t+1}/a_t)x^{t+1}/x^t,\qquad
X^{t+1}=\lambda_t\operatorname{diag}(r/(Kz^t))
                    K\operatorname{diag}(x^{t+1}).
\]

This is precisely the
[general formal realization](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean).
All auxiliary factors are positive. The displayed matrix depends
only on t modulo six. Equality of two such matrices, after
cancelling each positive K entry, forces their right diagonal
factors proportional. The fixed last coordinate makes the two
direction factors equal, contrary to separation. Hence the actual
matrix tail has six distinct phases, least period six and no limit.

[Exact fixed-matrix replay](../../../results/10x6/remove_first_from_eleven_six_cycle/AGENT2_EXACT_MATRIX_CHECK.json)
**09:41:24.247673–09:41:24.382220 UTC** proves rank K=6 and all45
row pairs nonproportional, using rational elimination, complete
six-minor expansion and exact row minors. Actual M inherits these
properties under its positive column scaling.

The input/start depend on the real root, while r,c remain the fixed
rational probability marginals. Positive row/column subdivisions
give analytic valid-start failures at every m>=10,n>=6, allowing
copies and suitable positive marginals. Neither rational actual
input/start nor row-uniformity is claimed. The new nine-row
application is a smaller separate result; no state-root identity,
stability or openness transfers between these physical models.
