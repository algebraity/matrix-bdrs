# One proposed two-row energy can increase

- Discovery: Agent 1; independent exact and interval replay: Agent 2.
- Discovery recorded: **2026-11-16 02:28:24.454663 UTC**.
- Independent check: **2026-11-16 02:34:30.925490–02:34:30.928321 UTC**.
- Shape: positive **2 by 5**, normalized kernel \(K_{1j}=k_j,K_{2j}=1\).
- Parameters: the exact rational entries, masses and two input states
  in [the proof](../../../proofs/2xn/projective_log_energy_obstruction/PROOF.md)
  and [certificate](certificate.json).
- Period searched: not applicable; one update of an energy candidate.
- Solver/version/variables/assertions: no SMT solver; exact Python Fraction
  arithmetic and mpmath **1.4.1** directed interval arithmetic.
- Precision: **150 decimal digits**; exact dyadic interval endpoints saved.
- Verification: independent replay passes; full Lean bridge pending.
- Result: the candidate energy increases by more than **1/3**.
  This is **not** a BDRS periodic orbit or divergence result.

Run `python code/2xn/projective_log_energy_obstruction/check.py` from
the repository root. The checker verifies the exact next state,
attainability of all three states, and a rigorous positive lower
bound for the increase. The local quadratic metric motivation
for the candidate remains valid; its proposed global monotonicity fails.
