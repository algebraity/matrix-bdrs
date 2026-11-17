# A genuine full-rank three-by-three all-start convergence family

Fix any real `M>1`, put `a=(M+1)/2`, and define

```
K_epsilon = [[1,a,M],
             [a,a,a],
             [M,a,1]] + epsilon*I.
```

The [complete six-section analytic proof](../../../proofs/3x3/symmetric_rank_three_convergence/PROOF.md)
establishes a number `epsilon_star(M)>0` such that, with uniform
marginals `(1/3,1/3,1/3)`, every `0<=epsilon<epsilon_star(M)`
gives convergence of the SAME original BDRS matrices from **every
positive auxiliary start** to `K_epsilon/[3(3a+epsilon)]`.

The number can be chosen below both `(M-1)/4` and `1/2`. Every
positive admissible epsilon then gives exact rank three and exact
largest cross-ratio `M^2/(1+epsilon)^2 > (4/9)M^2`. The class
therefore contains genuine rank-three convergence data of
unbounded contrast. The interval is proved to exist; **no
effective epsilon, numerical value or computational entry-time
bound is asserted**. For rational `M`, admissible rational
epsilon values exist by density in that positive interval.

The proof uses one fixed mean-zero logarithmic column gauge. At
epsilon zero, every positive column PAIR enters the rank-two
profile curve in two steps and converges by the fully proved
[source energy theorem](../symmetric_rank_two_convergence/REPORT.md).
All small-parameter maps have one common compact absorbing pair
set. An explicit fixed quadratic form contracts the full
four-dimensional fixed-point derivative; continuity gives a
common invariant local contraction ball. A finite cover makes
entry into that ball uniform at epsilon zero. Continuity of
one finite iterate preserves entry for small positive epsilon.
The last section derives the exact original matrix limit.

Root's full independent six-section analytic read passed.
Other full review records, and the coordinator's planned
independent symbolic calibration, are recorded separately.
The [source manifest](SOURCE_MANIFEST.json) pins this proof,
its full source proof dependencies and report. No simulation,
solver, periodicity test, quadrature or compiler was used to
write this result. Specialized Lean binding is not asserted.

This is a complete analytic sufficient-class theorem. General
positive `3-by-3`, `3-by-n`, `m-by-3` and unrestricted two-row
convergence remain open. No production input or README is
changed, and no absence-of-periodic-orbits implication is used.
