# Exact compact ten-row twenty-four-control phase equations

Agent2, **2026-11-16 UTC**. Complete analytic model binding,
submitted to Agents3/4 before use. The complete concrete base
compiled **11:40:07.780078 UTC**, standard axioms; its full
[source/scope audit](../../../results/10x5/compact_state_six_cycle/AGENT2_LEAN_AUDIT.md)
matched all38 frozen files at11:42:48 UTC. Same-state-root identity
is a separate analytic bridge.
Use the positive rational K/r/c in
[stateb060](../../../results/10x5/compact_state_six_cycle/interval_certificate.json),
SHA256 `b060e8d3fb8e7341d21ad7fa5eb64c9b880c5a2d9cf60aa0769d8b7f14bcbbf4`.
K is10×5, r is a positive probability vector and c_j=1/5.
The physical data differ from original4db and weighted2f8f.

[Shooting packet8838](../../../results/10x5/compact_state_six_cycle/shooting_packet.json),
SHA256 `88388fe9f81c0eb2400c7cb5d7cab0be7926c258266cf0dce5ebece3adb0893f`,
copies K/r/c exactly. Its six positive rational phase centers s^t
have s^t_4=1. Set u_t4=1, index the free controls4t+j, j<4,
and take time indices modulo six. Define

\[
x^t_j=s^t_ju_{tj},\qquad
z^t_{0,j}=(s^t_j)^2/s^{t-1}_j,\qquad
\zeta^t_j=u_{tj}^2/u_{t-1,j}.
\]

Thus the actual extrapolated input is z^t=z^t_0\odot zeta^t.
Put

\[
L^t_i=\sum_lK_{il}z^t_{0,l},\quad
d^t_j=\sum_i r_iK_{ij}/L^t_i,\quad
p^t_{il}=K_{il}z^t_{0,l}/L^t_i,
\]
\[
w^t_{ij}=\frac{r_iK_{ij}/L^t_i}{d^t_j},\qquad
A^t_j=\frac{c_j}{c_4}\frac{d^t_4}{d^t_j s^{t+1}_j}\quad(j<4).
\]

All entries are positive, sum_l p_il=1 and sum_i w_ij=1. The
independent reconstruction uses H_j=sum_i r_i p_ij,
d_j=H_j/z0j, w_ij=r_i p_ij/H_j and
A_tj=(c_j/c4)H4*z0j/(Hj*z04*snext,j). It exactly matches every
300 p,300 w and24 A entry and verifies0<A<=2, |A-1|<10^-38.

For positive controls define

\[
D^t_i=\sum_l p^t_{il}\zeta^t_l,\quad
G^t_j=\sum_iw^t_{ij}/D^t_i,\quad
F_{tj}=A^t_jG^t_4/G^t_j-u_{t+1,j}.
\]

Exact cancellation gives(Kz^t)_i=L^t_iD^t_i and column gradient
d^t_jG^t_j. Consequently

\[
\frac{[\operatorname{normalize}_4S_K(z^t)]_j}{s^{t+1}_j}
=A^t_jG^t_4/G^t_j.
\]

The anchor coordinate is one. Thus F=0 is precisely all six actual
normalized phase equations, without an approximate map or common
phase-gauge premise. At1, F=A-1. If
b_jh=sum_i(w_ij-w_i4)p_ih, its center derivative blocks are
current2A b, previous-A b, next-I. The full selector reconstruction
matches every576 Jacobian entry in the separate center packet.

All hypotheses of the
[generic derivative proof](../../general/periodic_state_multiple_shooting/JACOBIAN_BOUND.md)
hold. Entry variation8000r gives192000r induced norm on twenty-four
controls. All fifteen current-phase pairs separate on the full
radius10^-20 cube. Full independent finite records are in
[AGENT2_SHOOTING_PACKET_AUDIT.json](../../../results/10x5/compact_state_six_cycle/AGENT2_SHOOTING_PACKET_AUDIT.json).
Root existence, original initialization and scope are proved in
[PROOF.md](PROOF.md).
