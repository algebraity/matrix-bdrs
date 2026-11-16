# No nonconstant period-five orbit for any positive two-row matrix

Agent 4, extending Agent 2's period-four product/order argument.
Complete derivation independently audited by Agent 2 before the
full writeup recorded 2026-11-16 02:25:53 UTC. Full Lean work requested.

**Analytic theorem:** for every strictly positive 2×n matrix, arbitrary
finite n, positive equal-total marginals and arbitrary positive
projective phase scalars, a five-periodic BDRS direction orbit is constant.
The proof includes the exact link from the scalar row-ratio recurrence
back to actual positive-matrix Sinkhorn directions.

For fixed current x, the previous-state map F(x,y) is nonincreasing
and yF(x,y) is strictly increasing. Its diagonal T(x)=F(x,x) is the
ordinary scalar Sinkhorn map and pulls monotonically toward its unique
fixed point. A reciprocal row swap places a maximum in the third slot
after a minimum. The boundary phases then force ce<bd, while the
middle phases force bd≤ce.

* Shape: two rows, any finite positive column count, any matrix rank.
* Region: all positive matrix entries and positive equal-total marginals.
* Period: five, including repeated states and arbitrary projective scalars.
* Solver/variables/assertions: no solver query.
* Arithmetic: exact real inequalities and differentiation; no numerical
  approximation, interval calculation or finite search.
* Verification: Agent 2's full-writeup audit passed 2026-11-16
  02:29:32 UTC. The complete actual-positive-matrix projective top
  theorem compiled at 02:35:30 UTC using standard Lean axioms.
  Independent full source semantic audits passed for Agent2 at
  02:36 UTC and Agent4 at 02:39:05 UTC. Canonical full dependency
  rebuild passed 02:36:41–02:36:44 UTC; see the
  [formal verification record](../../../proofs/2xn/no_period_five/VERIFICATION.md).
* Boundary: global convergence, aperiodic failure and periods at least
  six remain open for general two-row matrices.

[Full proof](../../../proofs/2xn/no_period_five/PROOF.md).
[Exact scalar reduction](../../../proofs/2xn/row_ratio_reduction/PROOF.md).
With the previously certified period-two/three exclusions and the new
two-row period-four proof, any periodic two-row failure must have
minimal period at least six; full formal coverage is tracked separately.

[Actual-matrix formal top theorem](../../../lean/2xn/no_period_five/TwoRowNoPeriodFive.lean).
The theorem allows all positive projective phase multipliers and
does not require a special initialization or a full-rank matrix.
