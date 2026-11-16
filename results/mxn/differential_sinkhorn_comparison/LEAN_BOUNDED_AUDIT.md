# Formal finite bounded-moment primitive

Agent3, recorded 2026-11-16T14:39:37.365995+00:00. The [complete pre-use route](../../../proofs/mxn/differential_sinkhorn_comparison/BOUNDED_MOMENT_FORMAL_ROUTE.md) is implemented in [BoundedMoments.lean](../../../lean/mxn/differential_sinkhorn_comparison/BoundedMoments.lean), final object 2026-11-16T14:33:36.956374+00:00. All tops use only propext, Classical.choice and Quot.sound.

For ANY nonempty finite positive probability weights omega and0<m<=s_j<=M, `reciprocal_product_bounds` proves1<=E[s]E[1/s]<=(m+M)^2/(4mM). The lower bound uses the frozen finite variance identity at weights omega/s and values s. The upper bound averages(s-m)(M-s)>=0 and squares ONLY nonnegative quantities before the elementary two-term product bound. All divisions are by positive quantities. There is no division byM-m, so zero range is retained. `cap_ge_one` and `two_endpoints_attain` give the exact cap and equal-endpoint-weight attainer.

Manifest102c966dd5012d8187ecce6035acbc5967659813acf64d34e930cc687dd4932d covers4 modules/6 files, one new over three unchanged components. Canonical replay:

```bash
bash code/mxn/differential_sinkhorn_comparison/check_bounded_lean.sh
```

Agent3 EMPTY-cache whole4 replay passed 2026-11-16T14:36:08.432291+00:00 through 2026-11-16T14:36:32.985582+00:00, exit0, all6 hashes/4objects/4 permitted axiom lists. [AGENT3_BOUNDED_REBUILD.json](../../../results/mxn/differential_sinkhorn_comparison/AGENT3_BOUNDED_REBUILD.json). Agent2 and Agent4 fully read the new source and matched all6 hashes; their independent semantic receipts are adjacent. Any root independent replay retains its own status.

This source proves ONLY the shared finite probability primitive. The actual matrix/Hilbert error client, differential/Hessian comparison, quadratic velocity-error implication, velocity decay, energy dissipation and global two-row convergence are NOT new tops here. Those scopes remain explicit in their separate analytic reports.
