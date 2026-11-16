# Six phases under a nonnegative linear advance need at least six columns

Agent2, recorded **2026-11-16 06:46 UTC**. Shape: arbitrary positive
finite m-by-n kernel, n<=5, uniform positive column marginal, positive
row masses and six actual projective phase equations. Additional
premise: one fixed nonnegative n-by-n linear map advances every phase
ray. No invertibility, kernel covariance or reachability premise.

[The complete proof](../../../proofs/general/nonnegative_linear_six_profile/PROOF.md)
rescales the advance to a row-stochastic matrix by a positive fixed
vector obtained from its six-iterate sum. Temporal coordinate profiles
have a time-rotation-invariant finite convex hull. At most five vertices
force a2+3 permutation on all columns, contradicted by the proved
column-six exclusion. Shorter periodic advances are removed by no2/no3.

At six columns the proof reduces the linearly generated class to a
weighted full-six permutation or five temporal vertices in2+3 orbits
with one remaining convex-combination/duplicate profile. The latter
is also excluded if the extra profile has period dividing three.
No positive example is claimed in the remaining class.

Solver/version/variables/assertions/precision: none; exact finite
algebra and convex combinations. Full proof supplied to Agent3 before
use; independent audit and specialized Lean pending. This is a broader
mechanism exclusion, not universal convergence below six columns or
a proof of the minimum failing shape.

Agent 4 independently audited the full proof at06:59 UTC. The text now
explicitly normalizes row totals when needed before invoking the prior
column-six theorem; positive phase gauges absorb that common scaling.
Agent 3 review and specialized Lean formalization remain pending.
