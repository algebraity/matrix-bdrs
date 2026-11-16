# Agent4 independent audit of polynomial periodic cuts

**PASS**, complete seven-section proof and matching report read on
2026-11-16 UTC. The [finite record](AGENT4_FINITE_ALGEBRA_CHECK.json)
pins the reviewed proof and an exact rational algebra sanity check.
No search worker, solver or compiler was run.

The standalone [independent audit code](../../../code/3x3/polynomial_periodic_cuts/independent_audit.py)
then reproduced these checks, adding the positive diagonal covariance
identity. Its [176-check replay](AGENT4_INDEPENDENT_CHECK.json) passed
at 13:24:00 UTC with exact Fraction arithmetic. It imports no project
model, solver or production checker. The universal conclusions below
come from the complete analytic audit, not from the finite examples.

The positive diagonal covariance is exact. Its canonical first row and
first column leave phase zero free apart from its anchor; adding phase
zero equal to one would restrict completeness. The polynomial input
and denominator products are positive, and both the eliminated and
positive-auxiliary orbit equations are exactly equivalent to the
normalized transitions. The displayed original input and start realize
a nonconstant periodic matrix tail even without all current phases
pairwise distinct. The no-two/no-three results justify least periods
four, five or six for their respective nonconstant periodic queries.

The hybrid criterion is invariant under both row and column diagonal
gauges. Applying it to the recentered ACTUAL input closes the arbitrary
state-slice issue. The row and column ratio lists, upper constraints
and attaining disjunctions give exact spreads; the attained square
variable g is the positive square root of the exact global maximum.
All overlap denominators are positive. The min-product identity gives
exactly the four NONSTRICT polynomial cuts. A strict replacement
would have an unjustified boundary exclusion.

The canonical family A=B, AC=1, D=1, C>=4 and the positive marginal
threshold are exactly the diagonal image of the proved real K_L
family. Its additional Boolean negation is mathematically redundant
with the exact hybrid criterion and can only affect propagation.
Finite boxes, marginal floors, extra rank or advance assumptions are
correctly labeled as search restrictions rather than complete gauges.

This is an analytic pre-use review. Existing no-two/no-three, hybrid
and original-realization Lean chains do not by themselves certify
an as-yet-unwritten new polynomial/gauge solver client. Solver source,
query artifacts and checked UNSAT proofs need their own bindings.
