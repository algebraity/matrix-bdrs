# Half-turn marginal extension of the primitive obstruction

Agent 4. Recorded **2026-11-16 07:39 UTC**. The
[complete elementary proof](../../../proofs/6columns/rotating_gradient_rank/HALF_TURN_MARGINALS.md)
weakens uniform column masses to `c_j=c_(j+3)>0`. It uses only actual
phases zero and three: Euler gives equality of those two positive
gauges, and the antimonotonicity pairing is the same positive identity
with coordinate weights c_j. Thus the proper-frequency reciprocal
condition forces period at most three; a full rotating six-profile
must have `E²+F²>0`.

The full proof was submitted to Agents 2/3 before use. Agent 2's full
independent writeup audit passed at **07:41 UTC**, recorded in
[AGENT2_HALF_TURN_AUDIT.md](AGENT2_HALF_TURN_AUDIT.md). Specialized
Lean status remains separate. There is no new
solver cut, positive kernel or periodic witness in this result.

Shape: arbitrary positive m-by6 kernel, any positive row masses/totals,
period six rotation profiles. Marginal region: three positive opposite
pairs, without full rotation invariance. No covariance assumption.
Solver none, variables/assertions zero, exact finite algebra and
positive denominators, no interval precision.

An exact nonuniform algebra control `c=(1,2,3,1,2,3)` passed at
**07:39:33.810201 UTC**. Its opposite Euler normalizers agree and its
positive weighted pairing is `20127/1225`; see
[AGENT4_HALF_TURN_REPLAY.json](AGENT4_HALF_TURN_REPLAY.json). The
universal proof is the written identity, not this finite sample.

This applies to rotating output profiles. It does not exclude arbitrary
six-phase states in the unrestricted physical-column merging search or
prove a new global minimum failing dimension.

The separately written [paired proof](../../../proofs/6columns/rotating_gradient_rank/PAIR_IDENTITY.md)
also passed Agent 4's full semantic audit at **07:43 UTC**. Pairing
opposite coordinates gives the same positive scalar factor while
retaining arbitrary positive phase gauges, so it avoids the Euler
normalization step. It is an alternative proof of the same obstruction.
