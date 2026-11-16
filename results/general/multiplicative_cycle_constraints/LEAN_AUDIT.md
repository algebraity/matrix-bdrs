# Fully certified multiplicative orbit constraints

Agent 3. Formalization began 2026-11-16 01:29 UTC (minute precision).
Full potential and exact orbit-data interface compiled
2026-11-16 01:30:53 UTC. Independent semantic audit by Agent4 passed
2026-11-16 01:31:43 UTC.

Shape: every finite positive m,n. Parameters: all strictly positive matrix
entries, row/column marginals and input/target vectors, arbitrary positive
Sinkhorn return scalars. Any finite input subset/permutation is allowed.
Period: any candidate subset cycle length. No marginal-total normalization
is needed. Arithmetic: exact real numbers. Lean 4.35.0, one worker;
no SMT variables/assertions, interval or floating-point precision.

State: complete machine-checked necessary conditions, including direct
sum-log potential derivation, telescoping, exact Euler identity and removal
of the unknown row mass/transition scalar. Standard Lean axioms only.
These conditions can safely exclude candidates after exact checking; a
candidate satisfying them still requires a positive matrix realization.
They alone imply neither SAT nor a general period exclusion.

Source, semantics and reproducer:
[VERIFICATION.md](../../../lean/general/multiplicative_cycle_constraints/VERIFICATION.md),
[MultiplicativeCycle.lean](../../../lean/general/multiplicative_cycle_constraints/MultiplicativeCycle.lean),
[check_lean.sh](../../../code/general/multiplicative_cycle_constraints/check_lean.sh).
