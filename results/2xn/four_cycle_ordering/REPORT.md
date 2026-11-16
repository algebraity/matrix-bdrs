# Temporal order constraint for two-row period-four searches

- Agent: 2.
- Recorded: **2026-11-16 02:09:25 UTC**.
- Shape: arbitrary positive \(2\times n\).
- Parameters: all positive equal-total marginals and positive entries.
- Period: four; hypothetical nonconstant positive scalar row-ratio cycle.
- Conclusion: after a time rotation, its states obey
  **\(0<a<b<x_*<d<c\)** in time order \((a,b,c,d)\).
- Solver/version/variables/assertions: not applicable; exact analytic proof.
- Precision: exact real inequalities; no numerical experiment.
- Verification: complete mathematical proof; Lean pending.

[The proof](../../../proofs/2xn/four_cycle_ordering/PROOF.md)
uses only monotonicity in the previous state and the stable
diagonal map \(T(x)=F(x,x)\), which is an ordinary two-column
Sinkhorn map. It excludes the reverse ordering left open by
the mixed-monotonicity comparison alone.

Parameter searches can additionally normalize \(a=1\), giving
\(1<b<d<c\). This constrains a possible counterexample; it
does not exclude every four-cycle or prove two-row convergence.
