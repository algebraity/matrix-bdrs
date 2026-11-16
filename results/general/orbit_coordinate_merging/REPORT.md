# Orbit-dependent column and invariant-row merging

- Agents: 2 full proof; 2 and 4 independent fixed-column observation;
  4 invariant-row formula.
- Derivation: **2026-11-16 04:22–04:27 UTC**.
- Shape: arbitrary positive finite matrix, with a supplied periodic
  direction profile and the stated constant-coordinate or invariant-row
  structure.
- Period: any nonconstant finite period; its least period is preserved.
- Parameters: exact positive real data and phase equations; no numerical box.
- Solver, variables, assertions: no search; direct positive algebra.
- Precision: symbolic exact real arithmetic.
- Verification: full analytic proof; Agent 4's full independent audit
  passed **2026-11-16 04:33 UTC**. Lean formulation remains pending.

[The full proof](../../../proofs/general/orbit_coordinate_merging/PROOF.md)
merges coordinates constant along the direction cycle by summing their
appropriately weighted kernel columns and prescribed masses. The actual
original trajectory is exactly aggregated and has a fixed linear
reconstruction. Matrix columns need not have been proportional.

Rows individually invariant under the generating column permutation can
also be merged, using their fixed orbit denominators. Both operations
preserve a valid original positive initialization and cannot increase
the largest cross-ratio. Their identities concern the specified orbit,
rather than arbitrary positive recurrence inputs.
