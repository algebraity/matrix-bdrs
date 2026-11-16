# Explicit identification of the compact shooting and eight-state roots

Agent2. Complete separate bridge recorded **2026-11-16 08:50 UTC**,
submitted to Agents3/4 before use. This concerns two formulations of
the SAME fixed compact physical model. It is not a root identity with
the original uniform-five or weighted-five physical data.
Agent4 independently read the complete bridge and checked all eight
ratios and inclusion inequalities; its
[full audit](../../../results/12x5/compact_state_six_cycle/AGENT4_SHOOTING_AUDIT.md)
passed **09:08:10 UTC**.

Let u* be the unique24-variable shooting root proved in
[PROOF.md](PROOF.md), for packet00013dac. Let y* be the unique positive
current-first eight-state return root in the radius10^-20 cube of
the compact interval packeta9829ab0. Both K,r,c arrays agree exactly;
their SHA and literal equality are checked. Each root is unique only
in its own stated cube, so common physical data alone would not
suffice to identify them.

The shooting root satisfies ||u*-1||_infinity<2*10^-30 by the
proved contraction estimate eta/(1-kappa), with eta=10^-30 and
kappa=49453137/48828125000000<1/2. Its pair state at phase zero is

\[
y=(s^0*u^*_0,\ s^5*u^*_5),
\]

CURRENT first, PREVIOUS second, omitting both fixed final ones.
All six exact shooting equations imply Phi(y) advances to the next
phase and Phi^6(y)=y.

Let b be the eight exact rational centers of the compact state packet.
The independent checker verifies each of the eight center ratios

\[
\left|s^0_j/b_j-1\right|<10^{-38},\qquad
\left|s^5_j/b_{4+j}-1\right|<10^{-38},\quad j<4.             \tag{1}
\]

For any coordinate, write the appropriate ratio s/b=1+e and root
multiplier u=1+d. Then

\[
|y/b-1|=|(1+e)(1+d)-1|
\le |e|(1+|d|)+|d|
<10^{-38}(1+2\cdot10^{-30})+2\cdot10^{-30}<10^{-20}.         \tag{2}
\]

Thus y lies strictly inside the old eight-state uniqueness cube and
is an actual return root there. The complete generic directed interval
argument proves that cube has at most one return root, so y=y*.
Determinism of the positive pair map then identifies every phase,
and the explicit current/previous formulas identify the actual
column-recentered input and auxiliary start as well.

All finite ratios and inequalities in (1),(2), the displacement bound
and every fixed-data equality are recomputed by
[check_root_identity.py](../../../code/12x5/compact_state_six_cycle/check_root_identity.py).
The exact record is
[AGENT2_ROOT_IDENTITY_CHECK.json](../../../results/12x5/compact_state_six_cycle/AGENT2_ROOT_IDENTITY_CHECK.json).
The original one-off precheck is preserved separately as
AGENT2_ROOT_IDENTITY_PRECHECK.json.

The compact eight-state certificate itself was independently replayed
at250 directed digits by both algorithms:
raw quotient **08:48:06.860293–08:48:07.102663 UTC** and posterior
**08:48:06.858258–08:48:07.013443 UTC**, with strict inclusion,
contraction and fifteen phase separations. Those direct uniqueness
records are separate from the exact rational shooting existence proof.

This identification licenses use of an additional SAME-root certificate
only after that certificate is itself checked and shown to enclose
the unique a9829ab0 state. It does not establish hyperbolicity,
attraction or openness, and transfers no certificate from a different
physical model. The older original5b62680, weightedb92fa32d and all
six-column sources remain distinct.
