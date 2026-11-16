# Every nonconstant two-row scalar cycle would be an actual matrix failure

The complete Lean converse first compiled on **2026-11-16 02:43 UTC**.
Agent 2's independent semantic source audit passed **02:45:04 UTC**,
and the coordinator independently rebuilt the full canonical source chain.

For every positive finite column-ratio vector k, positive column masses c,
positive row-marginal ratio rho, and positive nonconstant periodic solution
of the exact two-row scalar recurrence, the theorem constructs a positive
input matrix M, positive row masses r with `sum r = sum c` and
`r_0/r_1 = rho`, and a positive original auxiliary start v. It proves that
the actual BDRS matrix iterates do not converge. Distinct column ratios
follow from scalar nonconstancy; no reachability hypothesis is assumed.

* Shape: two rows, arbitrary finite positive column count.
* Parameters and periods: unrestricted positive data and every positive
  finite period satisfying the exact scalar equations.
* Solver, variables and assertions: none; this is a conditional theorem.
* Arithmetic: exact real algebra and formal limit arguments.
* Verification: complete Lean proof with only `propext`, `Classical.choice`
  and `Quot.sound`; frozen source hashes and replay metadata are in the
  [semantic audit](LEAN_AUDIT.md).

[Formal coverage](../../../proofs/2xn/scalar_cycle_realization/VERIFICATION.md),
[proof](../../../proofs/2xn/scalar_cycle_realization/PROOF.md),
[actual-matrix top theorem](../../../lean/2xn/scalar_cycle_realization/TwoRowProblemRealization.lean).
Replay with `bash code/2xn/scalar_cycle_realization/check_lean.sh`.

No nonconstant scalar cycle is asserted to exist. Periods four and five
are already excluded; global two-row convergence and larger periods remain
open. Together with the formal original-to-scalar reduction, this theorem
closes the logical interface required by a future certified scalar witness.
