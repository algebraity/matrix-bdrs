# A uniform 3-by-3 convergence family with unbounded contrast

For every real `M>1`, put `a=(M+1)/2` and

```
K_M = [[1,a,M],
       [a,a,a],
       [M,a,1]].
```

With uniform marginals `(1/3,1/3,1/3)`, the SAME original BDRS
matrices converge from **every positive auxiliary start** to
`K_M/(9a)`. The [complete four-section proof](../../../proofs/3x3/symmetric_rank_two_convergence/PROOF.md)
uses the [complete aligned rank-two theorem](../../../proofs/general/rank_two_arc_reflection/ARC_MINIMUM_CONVERGENCE.md).
It covers aperiodic histories as well as periodic candidates.

This positive matrix has exact rank two and three distinct row
and column directions. Its largest cross-ratio is exactly `M^2`,
so the family has no contrast bound. The actual mixed middle row
has response `(2m+1)/(m(m+2))`, not a two-row `rho/m` formula.
Its balanced profile coincides with the minimum of the same
column-arc speed. This supplies the global diagonal contraction
needed for a strongly convex implicit energy and completes the
all-time convergence proof.

The [exact control receipt](exact_check.json) passed
2026-11-16 20:20:06.556732–20:20:06.792933 UTC. The
[full calibration report](../../general/rank_two_arc_reflection/CONVERGENCE_REPORT.md)
describes its finite symbolic, entire-chart and same-original
checks. The [manifest](SOURCE_MANIFEST.json) pins the exact
proofs, checker and receipt. Full analytic peer reads and later
independent finite source/replay records are separate files.

This is an analytic theorem for the displayed rank-two family.
General positive `3-by-3` and unrestricted two-row convergence
remain open; no claim about rank-three models or all rank-two
models follows. Specialized machine-checked binding, changes to
live search inputs, and a README entry are not asserted here.
