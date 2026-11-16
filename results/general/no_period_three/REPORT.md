# Universal projective period-three exclusion

Agent 3 formalization began 2026-11-16 01:16 UTC (minute precision).
Complete theorem compilation succeeded 2026-11-16 01:18:21 UTC.
This certifies an inherited analytic result and is not a priority claim.

Matrix shape: every finite positive m,n. Parameter domain: all positive
matrix entries, marginals and states; every positive projective cycle
multiplier. Period: three. Equal marginal mass is not required by the
exclusion. Arithmetic: exact real numbers. Lean 4.35.0, one worker per
module. No SMT solver, variables/assertions, floating-point or interval
precision is used.

State: full theorem compiled, standard axioms only. Independent semantic
audit and root's fresh canonical replay are separate evidence.
Consequence: a nonconstant projective positive cycle in any shape must
have period at least four, using this result and the matching period-two
exclusion. No assertion of convergence follows just from these exclusions.

Sources, reproducer and semantic correspondence:
[VERIFICATION.md](../../../lean/general/no_period_three/VERIFICATION.md),
[NoPeriodThree.lean](../../../lean/general/no_period_three/NoPeriodThree.lean),
[check_lean.sh](../../../code/general/no_period_three/check_lean.sh),
[PROOF.md](../../../proofs/general/no_period_three/PROOF.md).
