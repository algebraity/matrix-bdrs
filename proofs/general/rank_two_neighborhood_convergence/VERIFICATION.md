# Verification of the physical rank-two-neighborhood theorem

All required formal gates are complete in
[AGENT3_FINAL_GATES.json](../../../results/general/rank_two_neighborhood_convergence/AGENT3_FINAL_GATES.json).
The frozen [source manifest](../../../results/general/rank_two_neighborhood_convergence/LEAN_SOURCE_MANIFEST.json)
has SHA `9c083099f0731ec3f9785ab1779aa6b159f8253617fc7388dbd184fdea14bc2c`:
123 modules, 132 pinned files, 29 new bodies / 2,530 lines, 180 local import
edges and 16 named tops.

Both complete canonical rebuilds began with empty project caches and ended with
actual exit 0, terminal and consumed. Installed Mathlib dependencies were shared
read-only.

| Owner | Start UTC, 2026-11-17 | Finish UTC | Complete modules |
| --- | --- | --- | --- |
| Agent3 | 01:29:53.463939 | 01:39:39.979325 | 123 |
| Root | 01:31:25.735625 | 01:41:21.044335 | 123 |

Both runs passed every main/private-copy source hash, ordered compiler exit and
nonempty object check. Each produced 338 allowed axiom lists for 336 distinct
theorem names; two inherited chord projection theorems are printed twice.
All 16 named tops use exactly `propext`, `Classical.choice`, and `Quot.sound`.
The complete logs are byte-identical. The count-only receipt-schema difference
is resolved in
[AGENT3_AXIOM_COUNT_RECONCILIATION.json](../../../results/general/rank_two_neighborhood_convergence/AGENT3_AXIOM_COUNT_RECONCILIATION.json).
The authoritative cold receipts are
[Agent3](../../../results/general/rank_two_neighborhood_convergence/AGENT3_LEAN_REBUILD.json)
and [Root](../../../results/general/rank_two_neighborhood_convergence/ROOT_LEAN_REBUILD.json).

All three independent full-body and frozen-source gates passed:
[Agent2](../../../results/general/rank_two_neighborhood_convergence/AGENT2_LEAN_FROZEN_CHECK.json),
[Agent4](../../../results/general/rank_two_neighborhood_convergence/AGENT4_FROZEN_CHECK.json),
and [Root](../../../results/general/rank_two_neighborhood_convergence/ROOT_LEAN_SOURCE_AUDIT.json).
The implementation author's separate source/import/semantic audit is
[AGENT3_LEAN_SOURCE_CHECK.json](../../../results/general/rank_two_neighborhood_convergence/AGENT3_LEAN_SOURCE_CHECK.json).
All 100 ordinary-rank, 85 two-row and 11 conditional abstract-continuation prior
frozen entries were rechecked unchanged.

The principal actual tops are
`BDRS.RankTwoNeighborhood.rank_two_has_all_pairs_neighborhood` and
`BDRS.RankTwoNeighborhood.positive_rank_two_has_original_convergence_neighborhood`.
They derive a genuinely ambient open joint raw `(K,r,c)` neighborhood about every
positive ordinary-rank-at-most-two datum. The original theorem covers all nearby
equal-total data and every positive original auxiliary start, returning positive
factors of the same input with both original margins. Every base-basin, actual
C1, zero-safe local-norm, absorber and perturbation premise is proved. See
[IMPLEMENTATION.md](IMPLEMENTATION.md) for the exact statement and construction.

The additional norm-radius and compact-family distance corollaries are formal.
The bounded-locus Frobenius and smallest-singular-value specializations remain
separate analytic corollaries. No computed radius, accepted interval cover or
universal full-rank-three convergence theorem is attributed to this package.

The frozen [canonical driver](../../../code/general/rank_two_neighborhood_convergence/check_lean.sh)
compiles the complete required closure once in topological order with one thread.
No numerical campaign, solver query or README change was made by this work.
