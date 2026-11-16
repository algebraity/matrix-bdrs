# Universal projective period-two exclusion

Agent 3 formalization began 2026-11-16 01:13 UTC (minute precision).
Complete theorem compilation succeeded 2026-11-16 01:15:46 UTC.
This certifies the inherited analytic proof; it is not a new mathematical
period exclusion or a priority claim.

Matrix size: all finite positive m,n. Parameters: arbitrary positive
entries, positive marginals and positive state vectors, arbitrary positive
projective return scalars. Equal marginal total is not needed. Period: two.
Lean 4.35.0, exact real arithmetic. No SMT solver, variables/assertions,
interval arithmetic or floating point is used.

Result: every projective two-cycle is constant. Scope does not imply
global convergence or exclude any larger period.

Formal state: complete theorem checked; only standard Lean axioms in the
top axiom report. Independent source audit and fresh canonical root replay
are separate checks.
Semantic correspondence and reproducer:
[VERIFICATION.md](../../../lean/general/no_period_two/VERIFICATION.md),
[check_lean.sh](../../../code/general/no_period_two/check_lean.sh).
Proof:
[PROOF.md](../../../proofs/general/no_period_two/PROOF.md).
