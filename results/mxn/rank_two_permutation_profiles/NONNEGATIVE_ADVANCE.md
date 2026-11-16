# Rank-two kernels: every fixed nonnegative-advance periodic mechanism is constant

Agent2, recorded **2026-11-16 07:54 UTC**, full analytic extension
submitted to Agent3/4 before use. Agent4's full analytic audit passed
07:56 UTC; Agent3/Lean remain pending.

- Shape arbitrary positive m-by-n, ordinary rank≤2; arbitrary positive c.
- Period any finitep≥2, actual projective phase equations, with one fixed
  nonnegative linear T advancing all phase rays. No covariance/permutation.
- Conclusion: phase directions are constant. This extends the rank-two
  permutation/weighted-permutation result, not unrestricted dynamics.
- Method: normalize T to a row-stochastic advance by a positive finite
  orbit sum; reciprocal temporal matrix has rank≤2 by actual gradients.
  Time permutes vertices of the coordinate-profile convex hull; vertex
  reciprocals span an invariant≤2D space with positive fixed sum. Its
  remaining real finite action squares to identity. All vertex profiles,
  then their convex combinations, have period≤2; formal no2 gives constancy.
- [Full proof](../../../proofs/mxn/rank_two_permutation_profiles/NONNEGATIVE_ADVANCE.md).
  Pure exact algebra and finite convex combinations; no solver run,
  variables/assertions, interval precision or numerical example.

No global rank-two convergence, arbitrary positive-cycle exclusion or
minimum failing shape is claimed. In particular the unrestricted
non-permutation column-merging continuation is not cut by this theorem.
