# Same-model identification of the compact nine-row shooting and state roots

Agent2, **2026-11-16 09:45 UTC**. Full analytic bridge, submitted to
Agents3/4 before use. Only compact5e8b5fd2 physical data are involved;
the original nine-row701820a0 model is different.
Agent4's complete independent bridge audit and exact ten-ratio
inclusion checks [passed](../../../results/9x6/compact_state_six_cycle/AGENT4_SHOOTING_AUDIT.md).

Let u* be the unique thirty-control root from [PROOF.md](PROOF.md),
packet9d9561b2. It satisfies ||u*-1||_infinity<2*10^-30. Its
current-first state at phase zero is

\[
y=(s^0\odot u^*_0,\ s^5\odot u^*_5),
\]

with the two final ones omitted. All six exact shooting equations
imply Phi^6(y)=y for the compact physical K,r,c. Those fixed arrays
are checked equal to the ten-state certificate's arrays, not merely
close after rounding.

Let b be its ten positive rational current/previous state centers.
The standalone exact audit checks

\[
|s^0_j/b_j-1|<10^{-38},\qquad
|s^5_j/b_{5+j}-1|<10^{-38}\quad(j<5).
\]

For each center error e and root multiplier error d,

\[
|y_k/b_k-1|=|(1+e)(1+d)-1|
\le |e|(1+|d|)+|d|
<10^{-38}(1+2\cdot10^{-30})+2\cdot10^{-30}<10^{-20}.
\]

Thus the shooting state is strictly inside the compact state
certificate's radius10^-20 uniqueness cube. That certificate's
preconditioned map is a contraction with nonsingular C, so it has
at most one return root there. Therefore its state root equals y.
Determinism identifies every phase; the current/previous formulas
identify actual M=K diag(current) and v=current/previous as well.

All ten center ratios, fixed-data equalities and the quantitative
inclusion were independently checked in
[AGENT2_SHOOTING_PACKET_AUDIT.json](../../../results/9x6/compact_state_six_cycle/AGENT2_SHOOTING_PACKET_AUDIT.json)
at **09:43:28.701934–09:43:29.050942 UTC**.
The ten-state uniqueness and phase enclosures independently passed
the250-digit
[raw quotient replay](../../../results/9x6/compact_state_six_cycle/AGENT2_RAW_REPLAY.json),
**09:43:28.760813–09:43:29.095873 UTC**, and
[posterior replay](../../../results/9x6/compact_state_six_cycle/AGENT2_POSTERIOR_REPLAY.json),
**09:43:28.746936–09:43:28.978609 UTC**, with mpmath1.4.1.
These are separate uniqueness checks from the rational shooting
existence proof. This bridge proves no stability or openness and
transfers no certificate between different physical models.
