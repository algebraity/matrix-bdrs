# Exact 42-by-6 row-splitting lift

- Recorded: **2026-11-16 02:59 UTC**.
- Agent: 2 analytic proof; Agent 3 formal family binding.
- Shape: **42 by 6**; exact positive rational entries and probability marginals.
- Construction: copy the frozen original 24-by-6 row zero **19 times**,
  divide its fixed row mass equally among those copies, retain all other
  rows and masses, and keep the same column marginal and positive start.
- Period: exact least **six**, from the first completed matrix update onward.
- Solver/version/variables/assertions: no new SMT search; exact lift.
- Precision: exact finite algebra; no numerical premise.
- Verification: fully Lean-certified all-m family and this concrete instance;
  canonical replay and independent semantic audit passed.
- Classification: **a lift of the known 24-row failure**. It has exactly
  24 distinct proportional row classes and does not reduce the minimum.

[The complete family proof](../../../proofs/mx6/row_splitting_lift/PROOF.md)
gives the exact entries, row masses, initialization, original-iterate
identity, six distinct phases and unchanged largest cross-ratio 2^68.
[The row-count index](../../mx6/row_splitting_lift/REPORT.md) separates
these lifts from the unresolved 18-row target and future independent
constructions. No attraction or typical-initialization claim is made.
