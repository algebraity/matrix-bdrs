# Exact thirty-control shooting model for the compact nine-by-six data

Agent2, **2026-11-16 09:45 UTC**. Full analytic binding, submitted to
Agents3/4 before use. The concrete literal Lean base chain now
compiled **09:46:57.478777 UTC**, with its precise
[scope/hash audit](../../../results/9x6/compact_state_six_cycle/AGENT2_LEAN_AUDIT.md)
separate from same-root identity and structural additions.
Exact model and calibration checks are in
[AGENT2_SHOOTING_PACKET_AUDIT.json](../../../results/9x6/compact_state_six_cycle/AGENT2_SHOOTING_PACKET_AUDIT.json).
Agent4's complete independent model/proof audit
[also passed](../../../results/9x6/compact_state_six_cycle/AGENT4_SHOOTING_AUDIT.md).

Use the positive rational K,r,c of
[the compact state certificate](../../../results/9x6/compact_state_six_cycle/interval_certificate.json),
SHA256 `5e8b5fd28587fbc0b1664c2f59bcb273a52d1bab192e9ce609b47d744a7ff492`.
K has nine rows and six columns, r is a positive probability vector,
and c_j=1/6. This is a different fixed physical model from the
original nine-row701820a0 data.

[The shooting packet](../../../results/9x6/compact_state_six_cycle/shooting_packet.json),
SHA256 `9d9561b216af1b1f9e9e202d0d339760d7847778a7f6093540f1a72d7d94fbba`,
copies these physical arrays exactly and gives six positive rational
phase centers s^t, t modulo six, with s^t_5=1. Introduce thirty
controls u_tj, j<5, set u_t5=1, and define

\[
x^t_j=s^t_j u_{tj},\quad
z^t_{0,j}=(s^t_j)^2/s^{t-1}_j,\quad
\zeta^t_j=u_{tj}^2/u_{t-1,j}.
\]

All controls in the radius10^-20 cube about1 are positive. The
actual extrapolated input is z^t=z^t_0\odot\zeta^t. Set

\[
L^t_i=\sum_lK_{il}z^t_{0,l},\quad
d^t_j=\sum_i r_iK_{ij}/L^t_i,
\]
\[
p^t_{il}=K_{il}z^t_{0,l}/L^t_i,\quad
w^t_{ij}=\frac{r_iK_{ij}/L^t_i}{d^t_j},\quad
A^t_j=\frac{c_j}{c_5}\frac{d^t_5}{d^t_j s^{t+1}_j}\ (j<5).
                                                               \tag{1}
\]

These are positive, sum_l p_il=1 and sum_i w_ij=1. An alternative
exact reconstruction puts H^t_j=sum_i r_i p^t_ij and uses

\[
d^t_j=H^t_j/z^t_{0,j},\quad
w^t_{ij}=r_i p^t_{ij}/H^t_j,\quad
A^t_j=\frac{c_j}{c_5}\frac{H^t_5z^t_{0,j}}
 {H^t_jz^t_{0,5}s^{t+1}_j}.                                \tag{2}
\]

The independent auditor uses (2), reconstructing all324 p,324 w and
30 A entries exactly. It checks 0<A<=2 and |A-1|<10^-38. The
centers themselves need not solve the phase equations.

For positive controls define the exact residual

\[
D^t_i(u)=\sum_l p^t_{il}\zeta^t_l,\qquad
G^t_j(u)=\sum_i w^t_{ij}/D^t_i(u),
\]
\[
F_{tj}(u)=A^t_jG^t_5(u)/G^t_j(u)-u_{t+1,j}\quad(j<5).       \tag{3}
\]

Direct cancellation gives (Kz^t)_i=L^t_iD^t_i(u) and
K^T(r/(Kz^t))_j=d^t_jG^t_j(u). Therefore, for
S_K(z)=c/[K^T(r/(Kz))],

\[
\frac{[\operatorname{normalize}_5 S_K(z^t)]_j}{s^{t+1}_j}
=A^t_jG^t_5(u)/G^t_j(u).                                  \tag{4}
\]

Both normalized last coordinates equal one. Thus F(u)=0 is exactly
the collection of all six actual normalized phase equations, with
no approximate physical map, inverse or fixed-gauge premise.

At u=1, D=G=1 and F_tj(1)=A_tj-1. If
b^t_jh=sum_i(w^t_ij-w^t_i5)p^t_ih, h<5, differentiation gives
current block2A_tj b_jh, previous block-A_tj b_jh and next block
-1_(h=j). The index is5t+j, previous t-1 and next t+1, all times
modulo six. A separate all-selector contraction checks all900
dyadic center entries and their signs, not merely aggregate norms.

The exact probability sums and0<A<=2 establish the hypotheses of
[the generic Jacobian bound](../../general/periodic_state_multiple_shooting/JACOBIAN_BOUND.md).
Its coarse8000r entry bound gives240000r in the induced norm for
thirty variables. The radius10^-20 full control cube has fifteen
strict phase-pair gaps, each with anchor one.

A root therefore gives six distinct actual directions and a valid
original realization M=K diag(x0), v^-1=x0/x5. The complete root
proof is [PROOF.md](PROOF.md). Exact K rank6 and all36 nonproportional
row pairs are proved by
[the independent fixed-data check](../../../results/9x6/compact_state_six_cycle/AGENT2_EXACT_MATRIX_CHECK.json),
and positive column scaling preserves them for actual M. The
root-dependent actual M/start are not claimed rational or integer,
and no stability from another model is used.
