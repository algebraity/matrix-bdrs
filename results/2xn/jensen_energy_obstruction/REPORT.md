# Both Jensen-gap energy candidates fail global monotonicity

- Discovery: Agent 1, seed 2261, trial 9; scope proof and independent
  checker source audit/replay: Agent 2.
- Discovery: **2026-11-16 02:49:52.844431 UTC**.
- Independent replay: **2026-11-16 02:50:56.542238–02:50:56.547097 UTC**.
- Shape: positive **2 by 5**, normalized positive column ratios.
- Parameters: exact rational data in [certificate.json](certificate.json)
  and [the proof](../../../proofs/2xn/jensen_energy_obstruction/PROOF.md).
- Period: not applicable; one exact recurrence update.
- Solver/version/variables/assertions: no SMT solver; Python Fraction and
  mpmath **1.4.1** directed interval arithmetic.
- Precision: **150 decimal digits**, exact dyadic interval endpoints saved.
- Verification: independent source audit and replay pass; full Lean pending.
- Result: \(E_1\) increases by more than **3/50**, and \(E_2\)
  by more than **3/2** on the same exact input. All three states are attainable.
- Scope: **energy obstruction only; no BDRS divergence claim**.

Run `python code/2xn/jensen_energy_obstruction/check.py`. The two
candidate definitions differ only in the orientation of their
projective logarithmic Jensen gaps. Neither yields the desired
global dissipation inequality; their exact structural identities
and local metric remain valid.
