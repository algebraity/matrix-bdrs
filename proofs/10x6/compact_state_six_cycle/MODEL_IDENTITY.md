# Exact thirty-control model for the compact ten-by-six six-cycle

Agent2, **2026-11-16 09:33 UTC**. Complete analytic model binding,
submitted to Agents3/4 before use. The complete literal Lean chain
now compiled **09:35:49.601313 UTC**; its precise
[formal scope and frozen hash audit](../../../results/10x6/compact_state_six_cycle/AGENT2_LEAN_AUDIT.md)
are separate from the additional same-root identity and structural claims.
All finite equalities below were independently checked in
[AGENT2_SHOOTING_PACKET_AUDIT.json](../../../results/10x6/compact_state_six_cycle/AGENT2_SHOOTING_PACKET_AUDIT.json).
Agent4's complete independent model/proof audit also
[passed](../../../results/10x6/compact_state_six_cycle/AGENT4_ANALYTIC_AUDIT.md).

## 1. Fixed data and cyclic controls

Let K,r,c be the positive rational data in
[the compact state certificate](../../../results/10x6/compact_state_six_cycle/interval_certificate.json),
SHA256 `92e2cd36d92ba6fa61fca6c5992c611684689e3bed5428019f264f734cec49a4`.
There are ten rows and six columns, sum r=sum c=1, and c_j=1/6.
This is a separate physical model from the earlier ten-by-six
certificate037d72, because K and r were rounded again.

[The shooting packet](../../../results/10x6/compact_state_six_cycle/shooting_packet.json),
SHA256 `52ee0e8531031ef93a2884839d29973bc8d0351517b44e26747be7138f099b2c`,
copies K,r,c exactly. It supplies six positive rational vectors s^t,
t modulo six, with s^t_5=1. Set u_t5=1 and introduce thirty free
controls u_tj, j<5, indexed by5t+j. Define

\[
x^t_j=s^t_j u_{tj},\qquad
z^t_{0,j}=(s^t_j)^2/s^{t-1}_j,\qquad
\zeta^t_j=u_{tj}^2/u_{t-1,j}.
\]

Thus the actual extrapolated input is z^t=z^t_0\odot\zeta^t.
On the closed cube |u-1|_infinity<=r0=10^-20, all controls and
directions are positive, with the final coordinate fixed at one.

## 2. Exact probability normalization

Define the center row denominators and gradient by

\[
L^t_i=\sum_lK_{il}z^t_{0,l},\qquad
d^t_j=\sum_i r_iK_{ij}/L^t_i.
\]

The fixed row probabilities, column probabilities and calibration are

\[
p^t_{il}=K_{il}z^t_{0,l}/L^t_i,\quad
w^t_{ij}=\frac{r_iK_{ij}/L^t_i}{d^t_j},\quad
A^t_j=\frac{c_j}{c_5}\frac{d^t_5}{d^t_j}
       \frac1{s^{t+1}_j}\quad(j<5).                         \tag{1}
\]

Their entries are positive, sum_l p_il=1 and sum_i w_ij=1.
The alternative posterior-mass formula

\[
H^t_j=\sum_i r_i p^t_{ij},\quad d^t_j=H^t_j/z^t_{0,j},\quad
w^t_{ij}=r_i p^t_{ij}/H^t_j,\quad
A^t_j=\frac{c_j}{c_5}\frac{H^t_5z^t_{0,j}}
 {H^t_jz^t_{0,5}s^{t+1}_j}                                 \tag{2}
\]

was used by Agent2's independent auditor. It reconstructs all360 p,
360 w and30 A entries exactly, imports no exporter or search code,
and checks 0<A<=2 and |A-1|<delta=10^-38. The forty-digit centers
are approximate phase guidance; (1) and (2) define exact equations
even when the center vectors themselves do not form an orbit.

## 3. Residual and derivative identity

For positive controls put

\[
D^t_i(u)=\sum_l p^t_{il}\zeta^t_l,\qquad
G^t_j(u)=\sum_i w^t_{ij}/D^t_i(u),
\]
\[
F_{tj}(u)=A^t_jG^t_5(u)/G^t_j(u)-u_{t+1,j}\quad(j<5).       \tag{3}
\]

The actual denominator satisfies (Kz^t)_i=L^t_iD^t_i(u).
Consequently the actual gradient D_K(z)=K^T(r/(Kz)) satisfies
D_K(z^t)_j=d^t_jG^t_j(u). For S_K(z)=c/D_K(z), normalized by
its final coordinate, it follows that

\[
\frac{[\operatorname{normalize}S_K(z^t)]_j}{s^{t+1}_j}
=A^t_jG^t_5(u)/G^t_j(u).                                  \tag{4}
\]

The last coordinate of both normalized directions is one. Thus all
thirty equations F(u)=0 are exactly the six actual phase equations
normalize S_K((x^t)^2/x^(t-1))=x^(t+1). No approximate inverse,
approximate gradient or prescribed phase gauge enters (4).

At u=1, D=G=1 and F_tj(1)=A_tj-1. Set
b^t_jh=sum_i(w^t_ij-w^t_i5)p^t_ih for h<5. The three derivative
blocks in output row(t,j) are

\[
\partial_{u_{th}}F_{tj}(1)=2A^t_jb^t_{jh},\quad
\partial_{u_{t-1,h}}F_{tj}(1)=-A^t_jb^t_{jh},\quad
\partial_{u_{t+1,h}}F_{tj}(1)=-\mathbf1_{h=j}.                \tag{5}
\]

The independent auditor reconstructs the dyadic approximation by
contracting the full directional selector
2*1_(control=(t,l))-1_(control=(t-1,l)) with every row posterior,
then taking the column-probability difference and next-phase term.
All900 entries agree with the separately generated sparse-block
center packet. This also checks the phase order and signs in (5).

## 4. Bounds, phase separation and actual input

All hypotheses of [the generic derivative proof](../../general/periodic_state_multiple_shooting/JACOBIAN_BOUND.md)
hold. Its analytic entry bound400r, and its deliberately coarse
formal-reuse bound8000r, apply on every cube of radius r<=1/100.
The latter gives the thirty-variable induced bound240000r.

On the entire radius10^-20 cube, every one of the fifteen pairs of
phase directions is separated by a free coordinate, and all final
coordinates equal one. The exact audit records the separating
coordinates, independently of any interval orbit enclosure.

A root therefore gives six distinct positive actual directions. The
[generic original realization](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean)
constructs the actual input M=K diag(x^0) and positive start
v^-1=x^0/x^5. Its original matrix tail has six distinct phases,
least period six and does not converge. Existence of the root is
proved in [PROOF.md](PROOF.md), not assumed in this identity.

[The independent exact fixed-K check](../../../results/10x6/compact_state_six_cycle/AGENT2_EXACT_MATRIX_CHECK.json)
proves rank K=6 and all45 pairs of rows nonproportional. Positive
invertible column scaling preserves both for M. The actual M and
start depend on the real root; they are not asserted rational or
integer. No stability result from another physical model is used.
