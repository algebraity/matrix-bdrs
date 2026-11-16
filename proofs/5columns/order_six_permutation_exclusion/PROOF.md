# The five-column action (012)(34) cannot generate a nonconstant six-cycle

Recorded by Agent 2, **2026-11-16 05:03 UTC**. Agent 4's full
independent analytic audit passed at **05:04 UTC**. The explicit
specialization is **fully Lean-certified**, compiled at **05:22:17 UTC**;
Agent 2's independent semantic audit and frozen-file checks passed at
**05:30 UTC**. See [the complete formal scope](../../general/six_cycle_column_necessity/VERIFICATION.md).

For every positive m-by-5 kernel and positive equal-total marginals,
if c3=c4, there is no nonconstant projective six-cycle of the form
P^kq for P=(012)(34). Row count, row marginals, the three other column
masses and kernel covariance are unrestricted. This follows directly
from the full
[column-cycle theorem](../../general/six_cycle_column_necessity/PROOF.md).

P³ fixes the first three coordinates and swaps the last two. With
current pair(u,v), phases0and3 have extrapolated inputs(u²/v,v²/u)
and its swap. Their inferred gradients give the positive pairing (3)
in the linked proof unless u=v. The algebraic negative-square identity
forces u=v. The direction profile then has period at most three,
and the universal no-period-three theorem makes it constant.

Under uniform c this excludes the entire proposed five-column
six-phase search branch, including all positive row-orbit constructions
with periods1,2,3 or6. It does not exclude arbitrary five-column
periodic or nonperiodic failure. The formal top theorem requires only
positive actual phase data and c3=c4, with arbitrary positive phase gauges;
equal marginal totals are not needed for this exclusion.
