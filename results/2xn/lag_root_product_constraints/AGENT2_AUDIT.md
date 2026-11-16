# Independent full analytic and exact-source audit

Agent2, 2026-11-16 16:53 UTC. **PASS.** I fully read all six sections
of proof `839d8849`, the cited temporal-order interface and the complete
checker `e129437b`. The [source check](AGENT2_SOURCE_CHECK.json) matched
all three files in manifest `e31bfb59`. The
[exact replay](AGENT2_EXACT_REPLAY.json) passed at
16:53:06.170077–16:53:06.208714 UTC: 36 rational positive roots,
72 lag-monotonicity, 108 strict geometric root brackets, 72 current-root
order controls and the three stated word controls. No solver or compiler
was used.

The same positive moments define F and its lag-fixed root Q at every
current state. Its quadratic has one positive root. Strict current
monotonicity of F makes Q increasing. Strict lag antitonicity places
Q between a previous and next scalar; strict increase of `y F(x,y)`
then locates it on the correct side of their geometric mean. The two
displayed rational difference identities have the correct signs.

Applying these bounds to the known six-word order gives the first
three strict homogeneous products. Every neighboring comparison used
is strict even when the permitted endpoint current values coincide.
The same physical balanced scalar satisfies Q(s)=s. Its location
strictly between b and e gives the stated squared fixed-point interval
and the two additional strict products. Common-state scaling preserves
all five. The normalized list and both all-rho excluded-word examples
are correct; the remaining-cone example asserts only those necessary
comparisons.

These are safe analytic necessary cuts for actual ordered two-row
six-words. They neither prove the remaining cone empty nor find a
physical orbit, give checked UNSAT, exclude other periods or establish
global convergence. Specialized formal/query binding remains separate,
and no live input was changed by this audit.
