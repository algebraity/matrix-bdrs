# Identifying the compact thirty-control and ten-state roots

Agent2, **2026-11-16 09:33 UTC**. Complete separate analytic bridge,
submitted to Agents3/4 before use. It concerns only the SAME fixed
compact physical model92e2cd36. It does not identify this model with
the earlier ten-row physical data037d72. Agent4's complete independent
[analytic audit](../../../results/10x6/compact_state_six_cycle/AGENT4_ANALYTIC_AUDIT.md)
and all ten exact center-ratio/inclusion checks passed.

Let u* be the shooting root proved in [PROOF.md](PROOF.md) for
packet52ee0e85. Let y* be the unique positive current-first return
root in the radius10^-20 cube of
[the compact ten-state certificate](../../../results/10x6/compact_state_six_cycle/interval_certificate.json).
The K,r,c arrays and the period agree exactly in the two packets.
The state map is current first, previous second, both final
coordinates fixed at one. Uniqueness is local to each stated cube;
common physical data alone does not identify two roots.

The shooting root obeys ||u*-1||_infinity<2*10^-30 by (6) in
PROOF.md. Its positive normalized state at phase zero is

\[
y=(s^0\odot u^*_0,\ s^5\odot u^*_5),
\]

omitting the two anchor coordinates. The actual one-step identities
in MODEL_IDENTITY imply Phi^6(y)=y. Let b be the ten positive
rational state centers in the compact certificate. Every exact
center ratio was independently checked:

\[
|s^0_j/b_j-1|<10^{-38},\qquad
|s^5_j/b_{5+j}-1|<10^{-38}\quad(j<5).                       \tag{1}
\]

If a center ratio is 1+e and its root multiplier is 1+d, then

\[
|y_k/b_k-1|\le |e|(1+|d|)+|d|
<10^{-38}(1+2\cdot10^{-30})+2\cdot10^{-30}<10^{-20}.         \tag{2}
\]

Thus y is strictly inside the compact ten-state uniqueness cube.
The independently checked preconditioned return map has at most
one root there, so y=y*. Determinism identifies all six phases,
and M=K diag(current), v^-1=current/previous identify the actual
original input and start as well.

[The standalone exact audit](../../../code/general/periodic_state_multiple_shooting/verify_packet.py)
recomputes all ten ratios, the contraction displacement and (2),
with its detailed record in
[AGENT2_SHOOTING_PACKET_AUDIT.json](../../../results/10x6/compact_state_six_cycle/AGENT2_SHOOTING_PACKET_AUDIT.json),
**09:31:17.107548–09:31:17.537175 UTC**.

The ten-state strict self-map, contraction and fifteen phase
separations were independently replayed at250 directed digits by
the raw quotient algorithm
[09:31:17.191711–09:31:17.565411 UTC](../../../results/10x6/compact_state_six_cycle/AGENT2_RAW_REPLAY.json)
and the posterior algorithm
[09:31:17.167249–09:31:17.409560 UTC](../../../results/10x6/compact_state_six_cycle/AGENT2_POSTERIOR_REPLAY.json).
Those uniqueness checks are separate from the rational shooting
existence proof. The bridge itself does not prove dynamical
attraction, hyperbolicity or openness, and transfers no certificate
from a different physical model.
