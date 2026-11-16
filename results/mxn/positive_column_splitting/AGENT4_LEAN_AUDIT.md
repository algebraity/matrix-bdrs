# Agent4 complete positive-column splitting Lean audit

Recorded2026-11-16 10:04 UTC. **PASS** after reading in full the three
new sources `PositiveColumnSplit.lean`, `ColumnFailureLift.lean` and
`AllLargeShapes.lean`. Only the three reported standard axioms occur.
No compiler, numerical solver or SMT query was invoked for this audit.

The frozen core3-module/5-file manifest hash is
`f26a64455befc2f4ada2378f89abad66facfcbc33a2a58c72da56580e7b124d3`.
The full63-module/79-file all-shapes manifest hash is
`572df8054054e5bc4e077345cd721a9d1b2b75a8e64a5dbe1aaa18256e09bea8`.
Every file matches10:03:25.433618–.453330 UTC in
[AGENT4_LEAN_MANIFEST_CHECK.json](AGENT4_LEAN_MANIFEST_CHECK.json).
All60 inherited Lean sources exactly match the previously audited frozen
five-/nine-row-lift bases. The three new modules are the only additions.
Parent and Agent3 own their separate fresh rebuilds.

For positive copy weightsβ with fiber sums1, the lift is exactly
`M'_ia=β_a*M_i,g(a)`, `c'_a=β_a*c_g(a)`, `v'_a=v_g(a)`.
Fiber summation proves equality of actual row denominators and row
updates. Each column denominator has its matching β factor, which
cancels against the lifted marginal. Hence the original matrix and
auxiliary update intertwine exactly, and induction proves the whole
state identity at every time, including time zero. No projective or
limiting normalization is substituted for the original algorithm.

The linear aggregation push is a left inverse of matrix lift, so phase
matrix equality holds in both directions. Both maps are continuous
finite linear maps, giving convergence equivalence for these copied
starts. The counterexample predicate includes positive actual M/r/c/v,
probability totals, six distinct matrix-tail phases, exact tail period6,
least positive tail period6 and full matrix-sequence nonconvergence.
All those conclusions are transferred by the proved identities.

Explicit surjections keep every original column and send extras to
column0. Fiberwise equal positive weights sum to one. Applying them
after the formal row lifts proves actual valid-start counterexamples
for every m≥12,n≥5 and every m≥9,n≥6, with suitable positive probability
marginals. At the original column count c stays uniform; arbitrary
expanded column counts generally have nonuniform c. Repeated row and
column directions are permitted by these top theorems.

The formal core treats copied expanded starts. The separate analytic
all-expanded-start target-equivalence argument is not promoted here.
No rank/cross-ratio preservation, rational or integer actual input,
rational start, nonlinear stability/openness, all-distinct larger
construction or global minimum-size claim is included in this chain.
