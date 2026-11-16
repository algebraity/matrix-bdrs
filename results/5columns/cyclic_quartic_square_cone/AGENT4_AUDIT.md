# Independent cyclic weighted-square cone audit

Agent 4. Complete five-section proof and checker source read;
independent exact catalogue reconstruction passed
**2026-11-16 07:06:15.374064–07:06:15.381985 UTC**.
Analytic and finite coefficient audit **PASS**. No feasibility query,
new excluded profile, or complete specialized Lean theorem is asserted.
No solver was used (zero solver variables/assertions); all arithmetic
is unbounded integer polynomial arithmetic.

The [full proof](../../../proofs/5columns/cyclic_quartic_square_cone/PROOF.md)
has the correct positive row denominators, numerator features and
four-phase average. Each weighted squared-difference generator is
nonnegative on the nonnegative orthant, including differences involving
the fixed fifth variable. Rotating variable indices yields all its
integer coefficients. Division by a positive coefficient gcd preserves
that nonnegativity.

The [independent reconstruction](../../../code/5columns/cyclic_quartic_square_cone/independent_audit.py)
enumerates degree-two/four variable multisets and rotates variable
indices, without importing the production orbit/expansion code. It
matches all 70 quartic monomials, all 20 invariant basis orbits, all
150 raw weighted-square vectors and the complete set of 39 primitive
vectors. Every saved raw representative and positive divisor is
checked. The nine optional center-deficit vectors and the displayed
four-term sum-of-squares identity also match exactly. See
[AGENT4_REPLAY.json](AGENT4_REPLAY.json) for all hashes and finite counts.

The optional deficit generators retain the whole earlier cyclic-center
cone by the exact decomposition (11). They are not assumed to lie in
the weighted-square cone alone. Monomial orbit coefficients are the
common coefficients per distinct monomial, so the twenty-dimensional
identity is equivalent to all seventy coefficient equalities.

The actual-kernel bridge uses all four actual phase equations with
arbitrary positive row masses and no kernel covariance. Euler summation
fixes all phase gauges, rotation of the posteriors followed by averaging
gives one common convex mixture of positive seed responses, and the
strict negative target contradicts any checked nonnegative generator
decomposition. The weak-target branch correctly requires a positive
monomial coefficient: nonzero square or center-deficit terms alone
can vanish on the positive all-ones seed.

This is a sufficient inner cone of separators. An infeasible cone
query would not prove a positive kernel exists, and numerical sampling
would not certify a polynomial decomposition. Specialized formalization
and concrete solver-certificate binding retain their own statuses.
