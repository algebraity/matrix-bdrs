# Exact row-count lifts of the frozen 24-by-6 six-cycle

- Agent: 2 analytic application; Agent 3 formal binding.
- Recorded: **2026-11-16 02:59 UTC** after the user's row-count steer.
- Shape: every **m by 6**, integer \(m\ge24\).
- Exact parameters: the frozen original 24-by-6 witness, its same
  column marginal and auxiliary start, row zero duplicated \(m-23\)
  times and its fixed positive marginal split equally; see
  [the full proof](../../../proofs/mx6/row_splitting_lift/PROOF.md).
- Period: exact least **six** for actual matrices after the first update.
- Solver/version/variables/assertions: no new SMT search; exact reduction.
- Precision: exact rational data and real finite algebra, no numerical premise.
- Verification: **fully Lean-certified all-m family and concrete aliases**;
  canonical replay and independent semantic audit passed. See
  [VERIFICATION.md](../../../proofs/mx6/row_splitting_lift/VERIFICATION.md)
  and [LEAN_AUDIT.md](LEAN_AUDIT.md).
- Classification: **lifts of the known 24-row witness**, not smaller or
  independently new orbit constructions.

| Requested row count | Status | Split multiplicity for row zero | Distinct row directions |
| --- | --- | --- | --- |
| 18 | Separate real-seed construction, outside this lift | Not applicable | 18 |
| 24 | Frozen base exact six-cycle | 1 | 24 |
| 30 | Exact row-splitting lift | 7 | 24 |
| 42 | Exact row-splitting lift | 19 | 24 |
| 44 | Exact row-splitting lift | 21 | 24 |
| 48 | Exact row-splitting lift | 25 | 24 |

All lifts keep the base largest cross-ratio \(2^{68}\), six
distinct phases, and nonconvergence from a valid positive original
initialization. They are not asserted to be attracting. Sixfold
row-count divisibility belongs to some symmetric construction
templates, not to BDRS failure with arbitrary positive row marginals.
The separate optimized base has smaller cross-ratio; this family
intentionally freezes the original witness's entries and marginals.

The [separate18-row result](../../18x6/seed_parameter_six_cycle/REPORT.md)
now improves the analytic/certificate row bound. These exact duplicated-row
Lean witnesses remain a distinct formal rational family.
