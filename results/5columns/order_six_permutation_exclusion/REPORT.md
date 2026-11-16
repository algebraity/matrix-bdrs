# The 3+2 five-column six-phase branch is formally impossible

- Recorded: **2026-11-16 05:03 UTC**, Agent2 with independent input
  from Agents1,3,4.
- Shape: arbitrary m by5; P=(012)(34).
- Parameters: all positive profiles/matrices/equal-total marginals,
  requiring only c3=c4; uniform c is included.
- Period: nonconstant permutation-generated six-cycle.
- Solver/variables/assertions/interval precision: none; exact algebra.
- Verification: full specialized Lean theorem, compiled at
  **2026-11-16 05:22:17 UTC**, with only standard axioms. Agent 2's
  complete independent semantic audit and all 12 frozen-file checks
  passed at **05:30 UTC**. Agents 1 and 4 independently rebuilt the
  complete chain in isolated caches. The formal theorem does not
  require equal marginal totals.

[Formal scope and replay](../../../proofs/general/six_cycle_column_necessity/VERIFICATION.md)
and [independent semantic audit](../../general/six_cycle_column_necessity/AGENT2_AUDIT.md)
record the exact hypotheses and source fingerprints.

[The complete proof](../../../proofs/5columns/order_six_permutation_exclusion/PROOF.md)
excludes this entire branch, so no admissible profile batch or numerical
pool is needed. This is a statement about the specified permutation
mechanism and supplies no general convergence result for five columns.
