# Universal period-four exclusion for two rows

- Agent: 2; independent analytic audits by Agents 1 and 4;
  direct rational product identity contributed by Agent 1.
- Recorded: **2026-11-16 02:23:23 UTC**.
- Shape: **every positive \(2\times n\)**, arbitrary finite \(n\ge1\).
- Parameters: all positive entries and positive equal-total marginals;
  no cross-ratio or amplitude bound.
- Period: **four**; every positive projective orbit of this period
  is constant, including states beyond a particular initialization slice.
- Solver/version/variables/assertions: not applicable; exact analytic theorem.
- Precision: exact real inequalities and rational finite-sum identities;
  no numerical experiment or solver verdict.
- Verification: **fully Lean-certified**, actual positive-matrix theorem;
  first top compilation 2026-11-16 02:29:29 UTC, canonical full replay
  passed, independent Agent 2 semantic audit passed 02:33:58 UTC.

[The full proof](../../../proofs/2xn/no_period_four/PROOF.md)
uses a generic recurrence criterion. The previous-state map is
nonincreasing, its product with the previous state is strictly
increasing, and its diagonal ordinary Sinkhorn map pulls toward
one fixed point. A hypothetical four-cycle then satisfies
\(a<b\le s\le d<c\), forcing both \(ac<bd\) and \(bd<ac\).

This is an all-amplitude, all-parameter shape theorem. It is
stronger than the earlier reciprocal-symmetry exclusion. It
does not prove global two-row convergence or exclude periods
five and greater by itself. The complete
[formal semantic report](../../../proofs/2xn/no_period_four/VERIFICATION.md)
and [Lean audit](LEAN_AUDIT.md) cover the generic criterion,
its exact actual-matrix bridge, all degenerate cases, and arbitrary
positive phase multipliers. The formal theorem needs no equality
of marginal totals. The separate
[period-five result](../no_period_five/REPORT.md) supplies the next exclusion.
