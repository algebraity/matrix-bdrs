# Agent2 full five-module Bernoulli interface audit

**PASS complete source/semantic/frozen-hash review, 2026-11-16 UTC.**
All five new modules were read in full. The 14-module/18-file manifest
`d7a968242f40feb4b0f31c5e1fcda2b0eac74d1afa8686ef3312da3a13ef5806`
matches every source. [Receipt](AGENT2_LEAN_FROZEN_CHECK.json).
No Agent2 compiler was run.

The physical cell and column-average definitions match the actual
two-row moment sums. Probability bounds and the strict variance
remainder establish 0≤mu<1; degeneracy is exactly constant column
ratio, including rank-one and repeated-column cases. No division by
the variance or state difference occurs in the probability mixture.
The output probability is the literal scalarMap output, not an
abstract damped map.

The rational and logarithmic momentum identities retain the exact
target row probability rho/(1+rho), positive denominators and unit
column-mass normalization. The velocity derivative is the stated
Bernoulli slope. The response module proves the actual p, logit p
and diagonal-log derivatives, so the same mu occurs in the mixture
and sigma'=mu. These are genuine coupled-function identities.

The formal tops give no arbitrary-beta stability, beta continuity,
global Lyapunov inequality, universal two-row convergence or new
periodic witness. The separate scalar convergence transfer still
requires its explicit unresolved convergence premise.
