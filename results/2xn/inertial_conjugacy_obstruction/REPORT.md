# No smooth two-column inertial conjugacy with three distinct ratios

- Agent: 2.
- Recorded: **2026-11-16 02:51 UTC**.
- Shape: positive **2 by n** with at least three distinct column ratios.
- Parameters: every positive matrix and positive marginals in this class;
  any positive diagonal point, no amplitude or cross-ratio box.
- Period/solver/version/variables/assertions: not applicable.
- Precision: exact \(C^3\) differential identities; no numerical premise.
- Verification: full analytic proof; full Lean coverage pending.
- Scope: obstruction to one exact scalar conjugacy form;
  universal two-row convergence remains **unresolved**.

[The proof](../../../proofs/2xn/inertial_conjugacy_obstruction/PROOF.md)
shows that no smooth scalar coordinate \(h\), with nonzero
derivative, can give
\(h(F(x,y))=\sigma(2h(x)-h(y))\), even locally near a
positive diagonal point. A frozen previous-state slice of the
actual map is fractional linear and has zero Schwarzian, while
its diagonal has strictly positive Schwarzian. The Schwarzian
chain rule would force that diagonal Schwarzian to vanish.

This rules out a direct smooth conjugacy extension of the exact
two-column energy argument. It does not rule out other scalar
reformulations, a different Lyapunov function, or convergence.
