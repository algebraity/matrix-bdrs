# Exact probability-normalized shooting model for the compact twelve-by-five data

Agent2. Complete algebraic binding recorded **2026-11-16 08:46 UTC**,
submitted to Agents3/4 before use. This file identifies the exact
24-variable equations and the generic derivative-bound hypotheses.
Root existence and literal Lean compilation are separate layers from
this identity; their complete compact-model chain now compiled
**09:14:32.938607 UTC**, with [the final scope audit](../../../results/12x5/compact_state_six_cycle/AGENT2_LEAN_AUDIT.md).
Agent4's complete independent model/proof audit passed in
[the compact audit](../../../results/12x5/compact_state_six_cycle/AGENT4_SHOOTING_AUDIT.md).

## 1. Fixed physical data, phase centers and control variables

Use the exact fixed K,r,c in
[the compact state certificate](../../../results/12x5/compact_state_six_cycle/interval_certificate.json),
SHA256
`a9829ab021a72d1dd700498fe79c0276e535ada54d2f61cb517996c88d270061`.
These positive rational12-by5 data have positive rational probability
row masses and c_j=1/5. They are a separate compact physical model
from the original uniform5b62680 packet.

The [shooting packet](../../../results/12x5/compact_state_six_cycle/shooting_packet.json),
SHA256
`00013dacbd69627f06f1ab8dabdd221cded2c49c228fd7141ca691a4513fc50e`,
copies this K,r,c exactly and supplies six positive rational phase
centers s^t, each with s^t_4=1. Indices t are modulo six. Introduce
24 controls u_tj, j=0..3, with fixed u_t4=1, and let

\[
x^t_j=s^t_j u_{tj},\quad
z^t_{0,j}=(s^t_j)^2/s^{t-1}_j,\quad
\zeta^t_j=u_{tj}^2/u_{t-1,j}.
\]

The actual extrapolated input is z^t=z^t_0*zeta^t coordinatewise.
All centers and controls in the cube |u-1|_infinity<=10^-20 are
positive. This is a cyclic multiple-shooting system, not a substituted
eight-variable sixth-iterate return equation.

## 2. Exact row and column probabilities

Define positive center denominators and gradients

\[
L^t_i=\sum_lK_{il}z^t_{0,l},\qquad
d^t_j=\sum_i r_iK_{ij}/L^t_i.
\]

The fixed probabilities and calibration factors are

\[
p^t_{il}=K_{il}z^t_{0,l}/L^t_i,\quad
w^t_{ij}=\frac{r_iK_{ij}/L^t_i}{d^t_j},\quad
A^t_j=\frac{c_j}{c_4}\frac{d^t_4}{d^t_j}\frac1{s^{t+1}_j}
\quad(j<4).                                                \tag{1}
\]

Thus sum_l p_il=1 and sum_i w_ij=1. For a direct alternative exact
reconstruction, put H^t_j=sum_i r_i p^t_ij. Then
d^t_j=H^t_j/z^t_(0,j), w^t_ij=r_i p^t_ij/H^t_j, and

\[
A^t_j=(c_j/c_4)H^t_4z^t_{0,j}/
          (H^t_jz^t_{0,4}s^{t+1}_j).                       \tag{2}
\]

The [independent exact auditor](../../../code/12x5/compact_state_six_cycle/audit_shooting_data.py)
uses (2), imports neither the exporter nor the search/checker code,
and reconstructs all360 p entries,360 w entries and24 A entries
exactly. It also verifies the positive probability sums,
0<A<=2, and |A-1|<10^-38. Its Fraction replay passed
**08:43:07.788556–08:43:08.140388 UTC** in
[AGENT2_SHOOTING_DATA_AUDIT.json](../../../results/12x5/compact_state_six_cycle/AGENT2_SHOOTING_DATA_AUDIT.json).

## 3. Exact residual equals the actual normalized phase equation

For arbitrary positive controls define

\[
D^t_i(u)=\sum_l p^t_{il}\zeta^t_l,\qquad
G^t_j(u)=\sum_i w^t_{ij}/D^t_i(u),
\]
\[
F_{tj}(u)=A^t_j G^t_4(u)/G^t_j(u)-u_{t+1,j},\qquad j<4.
                                                               \tag{3}
\]

Exact cancellation in the actual row denominator gives
(Kz^t)_i=L^t_i D^t_i(u), and hence the actual gradient satisfies

\[
D_K(z^t)_j=d^t_j G^t_j(u).
\]

Therefore

\[
\frac{[\operatorname{normalize}S_K(z^t)]_j}{s^{t+1}_j}
=\frac{c_j}{c_4}\frac{d^t_4G^t_4(u)}{d^t_jG^t_j(u)}
   \frac1{s^{t+1}_j}
=A^t_jG^t_4(u)/G^t_j(u).                                   \tag{4}
\]

At j=4 both normalized vectors are one. Consequently all24 equations
F_tj(u)=0 are equivalent to all six actual normalized phase equations
normalize(S_K((x^t)^2/x^(t-1)))=x^(t+1). There is no polynomial
approximation, approximate denominator or fixed-gauge premise in (4).
In particular F_tj(1)=A^t_j-1 exactly.

Let b^t_jh=sum_i(w^t_ij-w^t_i4)p^t_ih for h<4. Differentiation at
the center yields, in output row(t,j), the exact Jacobian blocks

\[
\partial_{u_{th}}F_{tj}(1)=2A^t_j b^t_{jh},\quad
\partial_{u_{t-1,h}}F_{tj}(1)=-A^t_j b^t_{jh},\quad
\partial_{u_{t+1,h}}F_{tj}(1)=-\mathbf1_{h=j}.                \tag{5}
\]

They are combined by addition if coordinate selectors happen to
coincide in a generalized model. The signs and phase order in (5)
match the exported preconditioner's center model.

## 4. Derivative bound, separated phase cube and original realization

The fixed probability sums and calibration0<A<=2 establish every
hypothesis of [the generic shooting Jacobian bound](../../general/periodic_state_multiple_shooting/JACOBIAN_BOUND.md).
Thus on radius r<=1/100 every Jacobian entry varies by at most400r
analytically; the deliberately coarser frozen-primitive version gives
8000r. With24 variables, the corresponding induced infinity bounds
are9600r and192000r. Repeated coordinate selectors are permitted by
the general proof, so using one physical control in all affected row
denominators creates no extra column-count factor.

The [separate exact phase-box checker](../../../code/12x5/compact_state_six_cycle/check_shooting_phase_box.py)
checks, for every t!=s, that the intervals
s^t_0[1-r,1+r] and s^s_0[1-r,1+r] are disjoint at r=10^-20.
All fifteen pairs are separated and every phase is positive with
anchor one throughout the complete24-variable cube. Replay
**08:44:14.577450–08:44:14.587444 UTC** is in
[AGENT2_SHOOTING_PHASE_CHECK.json](../../../results/12x5/compact_state_six_cycle/AGENT2_SHOOTING_PHASE_CHECK.json).

Any root in this cube therefore supplies six distinct positive actual
directions by (4). The generic fully formal
[original realization theorem](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean)
applies with actual input K diag(x0) and positive start x0/x5, giving
six distinct original matrix-tail phases, least period six and
nonconvergence. This file does not by itself supply the root.

Exact fixed-data replay also proves rank K=5 and twelve pairwise
nonproportional rows, and these persist under the positive actual
column scaling: [AGENT2_EXACT_MATRIX_CHECK.json](../../../results/12x5/compact_state_six_cycle/AGENT2_EXACT_MATRIX_CHECK.json),
**08:44:14.609041–08:44:14.616228 UTC**. The actual input/start are
root-dependent real objects. Neither the forty-digit phase centers nor
the physical rounding identifies this model with the original uniform
five-column root, and no old stability theorem is transferred.

The dyadic calibration and concrete Banach/actual-phase chain now have
literal Lean verification. The independent exact model/probability
reconstruction and analytic derivative estimates above remain useful
separate checks; sharper400r and same-root/openness claims are not
silently included in that coarser8000r formal theorem.

The separately compiled optional strong theorem now includes rank5
and twelve nonproportional actual rows for its chosen root; the
separately compiled row-lift theorem covers every m>=12 at uniformc5.
See [the complete extension audit](../../../results/12x5/compact_state_six_cycle/AGENT2_EXTENSIONS_AUDIT.md)
for their distinct frozen manifests and precise scope.
