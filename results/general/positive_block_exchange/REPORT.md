# Positive block-weight exchange: analytic reduction lemma

- Agents: idea by Agent 1; exact analytic audit by Agent 2.
- Audit started: **2026-11-16 01:00:37 UTC**.
- Result recorded: **2026-11-16 01:01:16 UTC**.
- Matrix shape: abstract invertible \(n\times n\) block-response matrix;
  corollary applies to \(n\)-column rotating constructions.
- Parameter region: \(\mathbf1^TB=\mathbf1^T\), positive old block
  weights, \(\mathbf1^Tb=1\); no sign condition on \(B^{-1}b\).
- Period: unchanged from the underlying rotating construction.
- Solver/version, variables/assertions: not applicable; exact analytic proof.
- Interval precision: not applicable.
- Verification: complete elementary mathematical proof; Lean pending.

The [full proof](../../../proofs/general/positive_block_exchange/PROOF.md)
shows that the minimum positive ratio exchange preserves the orbit
equations, keeps all weights nonnegative, and removes at least one
old block. Removing zero blocks restores strict positivity of every
retained block mass.

The abstract lemma yields a conditional 31-row reduction of a six-block
six-column witness by inserting a valid uniform one-row response.
This report does not claim a certified concrete counterexample. Agent 1
owns construction and exact checking of the new matrix and orbit.
