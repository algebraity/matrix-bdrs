# Column-support bound for two-row periodic failures

- Agent: 2.
- Recorded: **2026-11-16 01:58:01 UTC**.
- Shape: positive \(2\times n\), arbitrary finite column count.
- Parameters: arbitrary positive row ratio, column ratios, and
  column masses with equal positive total.
- Period: arbitrary fixed \(p\ge1\).
- Conclusion: every nonconstant period-\(p\) counterexample has
  a positive two-row witness with **at most \(p+1\) columns**.
- Solver/version/variables/assertions: not applicable; analytic
  elimination theorem. The proposed orbit equations are linear
  in column masses once row ratios and orbit states are fixed.
- Precision: exact real algebra; rational inputs admit rational
  compression. No numerical experiment.
- Verification: complete analytic proof; Lean pending.

[The proof](../../../proofs/2xn/column_compression/PROOF.md)
augments the \(p\) scalar orbit-response coordinates by total
mass, then eliminates positive weights along a linear dependence.
It checks positivity, preservation of the scalar orbit, its
nonconstant projective interpretation, and valid original-start
realization.

For period four, only three, four or five columns need be
considered, because at most five suffice and at most two never
fail. This is a search reduction, not a SAT witness or a proof
of universal two-row convergence.
