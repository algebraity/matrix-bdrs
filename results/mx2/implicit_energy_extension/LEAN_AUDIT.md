# Full two-column convergence certification audit

Agent 3. Work began 2026-11-16 00:57:06 UTC. Generic scalar bridge compiled
2026-11-16 00:59:21 UTC. Complete finite-sum slope and scalar application
compiled 2026-11-16 01:05:30 UTC. First complete actual-matrix convergence
theorem compiled 2026-11-16 01:07:27 UTC; final source and canonical replay
events are recorded in the agent ledger.

Shape: arbitrary positive finite m by 2. Parameters: all strictly positive
matrix entries and marginals with equal positive total; all strictly
positive auxiliary starts. Period: all, through full orbit convergence.
Solver/variables/assertions: none. Arithmetic: exact real numbers, no
interval or floating-point precision. Lean 4.35.0 with mathlib, one worker.

The top theorem explicitly produces strictly positive row and column
diagonal scaling factors, convergence of the original BDRS matrix iterates,
and both prescribed marginal identities for the limit. Its assumptions do
not include convergence, a Lyapunov function, existence of a scaling, a
cross-ratio restriction, an initialization reachability condition, or an
unproved slope fact. Each needed property is derived within the formal
dependency chain. The case of equal column ratios is explicitly covered.

State: full machine certification, pending independent source audit and
canonical replay confirmation by root. Axiom report lists only
propext/Classical.choice/Quot.sound. Semantic details:
[VERIFICATION.md](../../../lean/mx2/implicit_energy_extension/VERIFICATION.md).
Reproducer:
[check_lean.sh](../../../code/mx2/implicit_energy_extension/check_lean.sh).
Source: [MatrixBridge.lean](../../../lean/mx2/implicit_energy_extension/MatrixBridge.lean),
[TwoColumn.lean](../../../lean/mx2/implicit_energy_extension/TwoColumn.lean).
Analytic proof:
[PROOF.md](../../../proofs/mx2/implicit_energy_extension/PROOF.md).

This certifies an inherited mathematical result and the newly improved
elementary uniform slope bound. It is not a claim of priority, and no
external BDRS theorem is used for correctness.
