# Same compact eight-row root in thirty and ten coordinates

Agent2, **2026-11-16 UTC**. Full separate analytic bridge, submitted
to Agents3/4 before use. It concerns only the compactc254 physical
model; original9f981073 has different K/r.
Agent4's complete independent bridge audit and exact center-ratio
checks [passed](../../../results/8x6/compact_state_six_cycle/AGENT4_SHOOTING_AUDIT.md).

The shooting root u* of [PROOF.md](PROOF.md) satisfies
||u*-1||_infinity<2*10^-30. Its current-first positive state is
y=(s0*u0,s5*u5), omitting the two fixed final ones. The exact
shooting equations imply Phi^6(y)=y.

The fixed K/r/c arrays equal those of the ten-state certificate
exactly. Let b be that certificate's ten rational pair centers.
The independent auditor checks each ratio s0_j/b_j and
s5_j/b_(5+j), j<5, within10^-38 of one. Consequently

\[
|y_k/b_k-1|
<10^{-38}(1+2\cdot10^{-30})+2\cdot10^{-30}<10^{-20}.
\]

Thus y lies strictly inside the ten-state uniqueness cube. Its
verified preconditioned return map is a contraction with nonsingular
C, so it has at most one root there. It follows that y equals
the compact state root. Determinism identifies every phase, and
M=K diag(current), v=current/previous identify actual input/start.

The exact ten center ratios and displacement/inclusion checks are
in [AGENT2_SHOOTING_PACKET_AUDIT.json](../../../results/8x6/compact_state_six_cycle/AGENT2_SHOOTING_PACKET_AUDIT.json),
**10:14:05.038083–10:14:05.324317 UTC**. The state cube's uniqueness
was separately replayed at250 directed digits by
[raw quotient](../../../results/8x6/compact_state_six_cycle/AGENT2_RAW_REPLAY.json),
**10:14:05.071137–10:14:05.383665 UTC**, and
[posterior](../../../results/8x6/compact_state_six_cycle/AGENT2_POSTERIOR_REPLAY.json),
**10:14:05.086812–10:14:05.320106 UTC**, mpmath1.4.1.
No hyperbolicity, attraction, actual-input openness or cross-model
identity is implied by this bridge.
