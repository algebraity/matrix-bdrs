# A complete finite Stieltjes parameterization of the two-row map

- Agent: 2; derivative/Schwarzian discovery independently audited by Agent 4;
  Agent 1 also derived the tangent recurrence identity.
- Recorded: **2026-11-16 02:40 UTC**.
- Shape: every positive **2 by n**, all finite \(n\ge1\).
- Parameters: arbitrary positive entries and positive marginals;
  exact normalized column ratios, no bounded parameter box.
- Period/solver/version/variables/assertions: not applicable; structural theorem.
- Precision: exact rational-function and real inequalities; no numerical premise.
- Verification: full analytic proof; complete Lean coverage pending.
- Convergence status: universal two-row convergence remains **unresolved**.

[The full proof](../../../proofs/2xn/stieltjes_diagonal_structure/PROOF.md)
shows that the diagonal \(T(x)=F(x,x)\) determines the whole
second-order map through an explicit formula in \(T,T'\).
It has precisely the finite positive rational representation
\(T(x)=a+\sum_hb_hx/(x+t_h)\), \(a,b_h,t_h>0\),
and every such representation conversely yields a positive finite
two-row matrix. Simple negative poles and zeros interlace.

All alternating derivative signs follow. The Schwarzian derivative
is a nonnegative moment Gram determinant; it is strictly positive
for three or more distinct column ratios and zero for exactly two.
Constant-ratio cases are handled separately without dividing by
a zero derivative. This provides additional exact structure beyond
the generic order conditions; it is not a convergence theorem.

Added **2026-11-16 02:45 UTC**: both the divided-difference matrix
of \(T\) and the reversed divided-difference matrix of \(T(x)/x\)
are positive semidefinite at every finite set of positive knots.
The proof supplies their explicit Gram sums, all two-by-two minor
inequalities, and a division-free binding to each scalar-cycle
equation. These are necessary constraints; no finite sufficiency
or universal period-six exclusion is asserted.
