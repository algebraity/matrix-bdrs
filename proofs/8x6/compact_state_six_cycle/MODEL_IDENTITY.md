# Exact compact eight-row thirty-control phase equations

Agent2, **2026-11-16 UTC**. Full analytic model binding, submitted
to Agents3/4 before use. Literal Lean closure is separately tracked.
The complete base chain now compiled **10:17:16.984178 UTC**;
its precise [source/scope audit](../../../results/8x6/compact_state_six_cycle/AGENT2_LEAN_AUDIT.md)
is separate from the additional same-root and structural claims.
Agent4's complete independent model/proof audit
[passed](../../../results/8x6/compact_state_six_cycle/AGENT4_SHOOTING_AUDIT.md).
Use the fixed positive rational K,r,c in
[compact statec254](../../../results/8x6/compact_state_six_cycle/interval_certificate.json),
SHA256 `c254b3dfad84efccec8aa817f4d9cb634dff663bed56e29e4a43ae2e5c8fa35a`.
K is8×6, r is a positive probability vector and c_j=1/6.
These physical data differ from original9f981073.

[The shooting packet](../../../results/8x6/compact_state_six_cycle/shooting_packet.json),
SHA256 `a925d8c4eea2d9cc14e4d185a72880ae1b0f34020de88e57af1645f52d398bf9`,
copies K/r/c exactly and provides six positive rational centers s^t
with s^t_5=1. Let t be modulo six, u_t5=1, and use thirty controls
indexed5t+j, j<5. Put

\[
x^t_j=s^t_ju_{tj},\quad z^t_{0,j}=(s^t_j)^2/s^{t-1}_j,
\quad\zeta^t_j=u_{tj}^2/u_{t-1,j}.
\]

The actual extrapolated input is z^t=z^t_0\odot\zeta^t. Define

\[
L^t_i=\sum_lK_{il}z^t_{0,l},\quad
d^t_j=\sum_i r_iK_{ij}/L^t_i,\quad
p^t_{il}=K_{il}z^t_{0,l}/L^t_i,
\]
\[
w^t_{ij}=\frac{r_iK_{ij}/L^t_i}{d^t_j},\qquad
A^t_j=\frac{c_j}{c_5}\frac{d^t_5}{d^t_j s^{t+1}_j}\quad(j<5).
\]

All entries are positive, sum_l p_il=1 and sum_i w_ij=1. The
independent posterior reconstruction puts H^t_j=sum_i r_i p^t_ij
and uses d^t_j=H^t_j/z^t_(0,j), w^t_ij=r_i p^t_ij/H^t_j and
A_tj=(c_j/c5)H5*z0j/(Hj*z05*snext,j). It exactly matches all288 p,
288 w and30 A entries, with0<A<=2 and |A-1|<10^-38.

For positive controls let

\[
D^t_i=\sum_l p^t_{il}\zeta^t_l,\quad
G^t_j=\sum_i w^t_{ij}/D^t_i,\quad
F_{tj}=A^t_jG^t_5/G^t_j-u_{t+1,j}.
\]

Exact cancellation gives (Kz^t)_i=L^t_iD^t_i and the actual
gradient d^t_jG^t_j. Therefore

\[
\frac{[\operatorname{normalize}_5S_K(z^t)]_j}{s^{t+1}_j}
=A^t_jG^t_5/G^t_j.
\]

The final coordinate is one on both sides. Thus F=0 is exactly
all six actual normalized phase equations, with no approximate
physical map or common-gauge premise. At1, F=A-1. If
b_jh=sum_i(w_ij-w_i5)p_ih, then its center derivative blocks are
current2A b, previous-A b, next-I, with all times modulo six.
The independent all-selector reconstruction checks every900 entry
and matches the separate center packet.

Every probability/calibration hypothesis of
[the generic Jacobian proof](../../general/periodic_state_multiple_shooting/JACOBIAN_BOUND.md)
holds. Its coarse entry8000r estimate gives240000r induced norm
for thirty controls. All fifteen phase pairs are separated on
the radius10^-20 cube, with anchors one. The complete independent
record is
[AGENT2_SHOOTING_PACKET_AUDIT.json](../../../results/8x6/compact_state_six_cycle/AGENT2_SHOOTING_PACKET_AUDIT.json).
Root existence, valid original start and remaining scope are in
[PROOF.md](PROOF.md).
