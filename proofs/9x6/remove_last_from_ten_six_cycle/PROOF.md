# A nine-by-six valid-start period-six counterexample

Agent2, **2026-11-16 09:42 UTC**. Full analytic application of the
independently replayed state certificate and the fully formal generic
original-realization theorem. Submitted to Agents3/4 before use.
This certificate's concrete root existence remains directed-interval
verified; the separate compact nine-row model has different fixed data.
Agent4's complete independent proof/source/data audit
[passed](../../../results/9x6/remove_last_from_ten_six_cycle/AGENT4_AUDIT.md).

## 1. Fixed positive data and exact state map

Use the exact rational K,r,c in
[interval_certificate.json](../../../results/9x6/remove_last_from_ten_six_cycle/interval_certificate.json),
SHA256 `701820a0b0531560a2479f563356fcce49ded18e88563d6a1b252585b63a5ffe`.
K has nine positive rows and six columns. The row marginal r is a
positive rational probability vector; c_j=1/6. No row-uniformity or
row covariance is assumed.

For a positive vector z define

\[
D_K(z)=K^T(r/(Kz)),\quad S_K(z)=c/D_K(z),\quad
\widehat S_K(z)=S_K(z)/[S_K(z)]_5.
\]

On positive direction pairs with last coordinates one, use the
CURRENT-first map

\[
\Phi(x,y)=(\widehat S_K(x^2/y),x).                          \tag{1}
\]

The packet supplies ten positive rational pair centers s, a rational
preconditioner C and radius rho=10^-20. For ten multiplicative
controls t in Q=[1-rho,1+rho]^10, append the two fixed ones and form
the exact return residual

\[
F(t)=\operatorname{diag}(1/s)\Phi^6(s\odot t)-t.             \tag{2}
\]

All coordinates here are the free first-five coordinates of each
pair component. Every denominator remains positive on Q and all
intermediate forward states are positive.

## 2. Certified root existence and six phase separations

The complete generic
[interval-to-root proof](../../general/periodic_state_interval/PROOF.md)
applies to (2). The two standalone algorithms independently rebuild
all physical denominators, derivatives and interval images at250
directed decimal digits. They check C exactly nonsingular, a strict
self-map t-CF(t) of Q and induced derivative norm<1. Thus the
preconditioned map is a contraction of Q. Iteration from its center
is Cauchy and has a unique fixed point t*, and nonsingularity of C
makes that fixed point a root F(t*)=0.

Agent2 independently replayed the raw quotient derivative at
**09:41:24.303875–09:41:24.637350 UTC** and the posterior derivative
at **09:41:24.305729–09:41:24.544600 UTC**. Detailed records are
[AGENT2_RAW_REPLAY.json](../../../results/9x6/remove_last_from_ten_six_cycle/AGENT2_RAW_REPLAY.json)
and [AGENT2_POSTERIOR_REPLAY.json](../../../results/9x6/remove_last_from_ten_six_cycle/AGENT2_POSTERIOR_REPLAY.json).
Both use mpmath1.4.1 and recompute bounds without assuming the
packet's saved numerical claims.

The same forward enclosures separate every pair of the six current
directions by coordinate0 throughout Q. Let x^t be the positive
current direction at time t of the exact return root, with t modulo
six and anchor x^t_5=1. There are six distinct x^t. Equation (1)
gives positive lambda_t=[S_K((x^t)^2/x^(t-1))]_5 such that

\[
S_K((x^t)^2/x^{t-1})=\lambda_t x^{t+1}.                    \tag{3}
\]

The contraction in this paragraph solves the return equations; it
does not assert dynamical attraction of Phi or of the BDRS cycle.

## 3. A valid original input and every original update

Define

\[
M=K\operatorname{diag}(x^0),\qquad v^{-1}=x^0/x^5.           \tag{4}
\]

Both are positive. Put a_-1=a0=1 and
a_(t+1)=lambda_t a_t^2/a_(t-1)>0. The
[fully formal generic realization](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean)
or direct substitution in both original updates gives

\[
v^t=\frac{a_{t+1}}{a_t}\frac{x^{t+1}}{x^t},\qquad
X^{t+1}=\lambda_t\operatorname{diag}
 \left(\frac r{K((x^t)^2/x^{t-1})}\right)
 K\operatorname{diag}(x^{t+1})\quad(t\ge0).                 \tag{5}
\]

For the direct induction, at each step the product of the current
right factor and the incoming auxiliary vector has coordinates
proportional to (x^t)^2/x^(t-1). The row normalization divides by
K of that vector. The column normalization then uses (3); the
scalar recurrence cancels every remaining gauge in the matrix.
This proves the first update from (4) and then every later update.
The auxiliary vectors stay positive and need not be literally
periodic as unnormalized vectors.

The right side of (5) is six-periodic in t. If two phases were equal,
entrywise cancellation of positive K would make their right factors
x^(t+1) proportional: equality of the row factor times column factor
forces one common scalar. The last-coordinate normalization then
makes these directions equal, contradicting phase separation. The
matrix tail therefore has six distinct phases, least period six and
does not converge.

## 4. Exact rank, rows and shape consequences

[The independent fixed-data check](../../../results/9x6/remove_last_from_ten_six_cycle/AGENT2_EXACT_MATRIX_CHECK.json)
at **09:41:24.238050–09:41:24.374771 UTC** proves rank K=6 and
all36 row pairs nonproportional. It uses rational elimination,
an independent complete signed six-minor expansion and exact row
minors. Positive invertible column scaling in (4) preserves both
for actual M without approximating the root.

Positive row splitting and positive column splitting preserve the
actual tail and have aggregation left inverses. Consequently there
are valid-start failures for every m>=9,n>=6 with suitable positive
probability marginals. For example, split one row into m-8 positive
copies with masses summing to its old mass, and one column into
n-5 copies whose input entries and marginal masses are multiplied
by positive weights summing to one. This is the exact splitting
theorem. Larger inputs may have repeated row or column
directions; uniform marginals at all larger shapes are not claimed.

The actual M and start in (4) depend on a real root, so they are not
asserted rational or integer. This is neither a nine-row five-column
result nor a universal row-minimum theorem. No stability, openness
or root identity is inherited from the ten-row source, the new
compact nine-row physical model, or any other certificate.
