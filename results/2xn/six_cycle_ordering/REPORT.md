# Necessary order for any two-row period-six candidate

Agents 2 and 4. Full proof recorded 2026-11-16 02:40:48 UTC.
Analytic necessary conditions; no feasible period-six orbit is asserted.

For every positive two-row matrix with arbitrary finite column count
and positive marginals, any nonconstant projective six-cycle may be
rotated and, if needed, reciprocated by a row exchange so its scalar
states satisfy

\[
0<a\le f<b<s<e<c\le d,
\]

where s is the diagonal Sinkhorn fixed point. Its minimum and maximum
are opposite in time, and T(e)T(f)<T(b)T(c). Extremal separations
two and four are impossible. Possible repeated endpoint extrema are
kept explicitly.

Agent 1's additional pointwise response comparison, appended
2026-11-16 02:44 UTC with independent Agent2 audit, gives the strict
necessary inequality b*d*f²<a*e*c². It excludes a whole parameter
region for every positive column mixture, and includes the fixed
(1,2,8,32,16,4) separator as an equality-boundary case.

* Shape: two rows, arbitrary finite positive column count.
* Region: unrestricted positive matrix/marginal data; proposed p6
  states restricted by the proved necessary order.
* Period: six, repeated phases allowed.
* Solver/variables/assertions: no solver query.
* Arithmetic: exact positive real inequalities and finite moment sums;
  no numerical approximation or interval computation.
* Verification: Agent2's full audit of the temporal-order proof passed
  2026-11-16 02:43:03 UTC. The appended pointwise comparison is
  independently audited analytically; full generic Lean certification
  remains pending. The earlier fixed-data case has a separate formal
  coefficient certificate.
* Limitation: this narrows the remaining search region. It neither
  certifies a cycle nor proves universal no-period-six or convergence.

[Full proof](../../../proofs/2xn/six_cycle_ordering/PROOF.md).
[Scalar/projective binding](../../../proofs/2xn/no_period_five/PROOF.md).
