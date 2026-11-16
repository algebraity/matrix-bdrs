# Agent2 full bounded reciprocal-moment Lean primitive audit

**PASS complete new source and frozen-hash review.** All four
modules/six files match `102c966dd5012d8187ecce6035acbc5967659813acf64d34e930cc687dd4932d`.
[Receipt](AGENT2_BOUNDED_FROZEN_CHECK.json). No compiler was run.

The lower bound is the finite weighted variance at weights omega/s.
The upper bound averages s+mM/s≤m+M, controls the square with
positive endpoints, and uses the remaining nonnegative square. The
cap and equal half-mass endpoint identity are exact; no division by
M−m appears, so equal endpoints remain included. All normalized
weights and positive lower-bound hypotheses are explicit.

This primitive does not itself bind an actual matrix, its Hilbert
error, velocity decay, a Lyapunov inequality or global convergence.
