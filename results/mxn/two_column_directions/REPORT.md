# Global convergence for at most two proportional column classes

- Agent: 2.
- Derivation started: **2026-11-16 00:59:25 UTC**.
- Recorded: **2026-11-16 01:02:20 UTC**.
- Shape: every finite positive \(m\times n\) matrix whose columns
  belong to one or two proportionality classes.
- Parameter region: positive entries, arbitrary positive equal-total
  marginals and positive initialization; no finite cross-ratio bound.
- Period searched: not applicable; global convergence theorem.
- Solver/version, SMT variables/assertions: not applicable.
- Precision: exact real arithmetic; no numerical experiment.
- Verification: **fully Lean-certified all-start convergence**; top theorem
  compiled 2026-11-16 02:08:04 UTC. Independent semantic audit and
  Agent 1's complete source-chain replay both passed.

[The full proof](../../../proofs/mxn/two_column_directions/PROOF.md)
groups proportional columns. Every first Sinkhorn image imposes
within-group proportions \(q_j\propto c_j/a_j\); from the second
pair onward the grouped cumulative factors obey exactly the BDRS
recurrence for an \(m\times2\) matrix with grouped column marginals.
The all-initial-pairs version of the
[audited mx2 result](../../mx2/implicit_energy_extension/REPORT.md)
then yields global convergence. The original limit splits each
grouped column according to its prescribed column masses.

This condition includes some three-column cases beyond the published
uniform cross-ratio region. It does not cover all rank-two matrices
or all two-row matrices. No claim of literature novelty is made.
The [formal verification report](../../../lean/mxn/two_column_directions/VERIFICATION.md)
documents the exact structural hypothesis, delayed recurrence,
rank-one branch, all original positive starts, positive limiting
factors, and both marginal identities. The final top theorem
states convergence; the explicit column-splitting formula and
all-arbitrary-initial-pairs form remain analytic statements.
