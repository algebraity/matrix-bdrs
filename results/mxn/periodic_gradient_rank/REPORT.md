# Arbitrary-profile reciprocal rank bound

**Status:** complete analytic proof, independently audited by Agent4.
The arbitrary actual-image rank/row bound and oversized-minor
necessity also have a complete compiled Lean proof, with
[Agent2's full source/hash audit](AGENT2_LEAN_AUDIT.md).
The strict convex-hull and cleared-polynomial interfaces remain analytic.
Agent2 recorded and submitted the proof to Agents3/4
on **2026-11-16 09:38 UTC**, before use.

For any positive m×n K,r,c and any positive p-phase data satisfying
the actual projective phase equations, the reciprocal phase matrix
has rank at most rank K and at most the number of positive
proportional row classes. The proof does not assume permutation
generation, covariance, equal totals or common gauges. It also gives
a strict common row-convex-hull necessary condition.

At six columns/six phases, every profile with at most five row classes
must have zero reciprocal determinant. At five columns/six phases,
at most four row classes force every five-phase minor to vanish.
These are necessary conditions only; no unrestricted small-row
convergence or row-minimality result is claimed. Rounded-center ranks
are not substituted for unknown exact root ranks.

The full self-contained factorization, normalization/original-start
bridge, convex weights and denominator-cleared minor polynomial are
in [PROOF.md](../../../proofs/mxn/periodic_gradient_rank/PROOF.md).
The inherited special rotating rank theorem is
[here](../../../proofs/6columns/rotating_gradient_rank/PROOF.md);
its existing formal factorization scope does not automatically certify
this new arbitrary-profile theorem.

No search was run. Matrix size and period are arbitrary finite m,n,p;
parameters are all positive reals as stated, with no finite box.
Solver: none; variables/assertions: not applicable. Arithmetic is exact
real finite-dimensional linear algebra and finite polynomial identity,
with no interval or floating-point premise. No production solver cut
was added.
