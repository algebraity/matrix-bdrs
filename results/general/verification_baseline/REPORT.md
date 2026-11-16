# Fresh verification baseline

Started 2026-11-16 00:57:47 UTC; stopped successfully 2026-11-16 00:58:04 UTC.
Matrix size: arbitrary finite positive m,n for recurrence reduction; scalar
energy is dimension one and conditional on its stated potential hypotheses.
Parameters: all strictly positive entries and marginals, equal total mass
where required by R1. Period: arbitrary positive period for R2.

Lean 4.35.0, one thread per module. No SMT solver, solver variables or
assertions, interval arithmetic or floating-point premises are used.

The four copied source modules Cycle, Dynamics, ProjectiveReduction,
ImplicitEnergy compile in the current worktree. R1_original, R2_original,
R3_orbit, R3_start and original_has_recurrence report only standard Lean
axioms propext/Classical.choice/Quot.sound. The semantic scope of inherited
R1/R2/R3 was checked against the original updates; it preserves arbitrary
positive initialization and scalar drift.

Sources: [dynamics](../../../lean/general/dynamics/Dynamics.lean),
[projective reduction](../../../lean/general/projective_reduction/ProjectiveReduction.lean),
[scalar energy](../../../lean/2x2/implicit_energy/ImplicitEnergy.lean).
Checker: [check.sh](../../../code/general/lean/check.sh).
Timestamped module runs: [Agent3 ledger](../provenance/AGENT3.md).

This is reproduction of inherited certification, not a new convergence
claim. Universal mx2 convergence still needs its finite-sum scalar map
application to be formalized.
