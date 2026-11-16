# All ten pentagon symmetries pass the finite support and strict order filters

Status: **exact independently audited necessary-data obstruction**.
Agent2's full audit and exact replay passed
**03:58:15.492350–03:58:15.515620 UTC**. Full Lean binding remains pending.
No positive matrix or BDRS failure is claimed.

The exact log2 direction profile is `(81,70,0,30,75)`, with
uniform c=1/5 and inferred total row mass1. Act on its standard
phase input, output and inferred gradient with all10 rotations
and reflections. Every cross-sample output-log support, optimized
concavity support, input-log support and strict gradient-order
condition passes. The common potential assignment is zero.

* Verification start/stop:
  **2026-11-16 03:42:10.878560–03:42:10.900712 UTC**.
* Shape/period: arbitrary row count x5, candidate rotating period5;
  ten map samples after adding all reflection-generated data.
* Parameters: [certificate.json](certificate.json), exact rational
  powers of two and exact Euler normalization.
* Solver: none; zero solver variables/assertions.
* Arithmetic: Python3.14.8 unbounded rational arithmetic; logs
  are symbolic rational multiples of log2. No interval precision.
* Checks:90 ordered support pairs,450 strict gradient-component
  comparisons; all pass. Every multiplicative cycle also passes
  because every off-diagonal cross-gradient ratio exceeds one.

[Complete proof](../../../proofs/5columns/dihedral_filter_obstruction/PROOF.md),
[exact check summary](exact_check.json).
Reproduce with
`python code/5columns/dihedral_filter_obstruction/check.py`.

This identifies the gap between the genuine all-direction
[four-column reflection exclusion](../../4columns/dihedral_rotating_exclusion/REPORT.md)
and what the same finite filters can prove for five columns.
The positive log-linear row representation is still unresolved.
