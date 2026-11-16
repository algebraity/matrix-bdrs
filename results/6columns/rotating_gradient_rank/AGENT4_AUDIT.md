# Independent rotating-gradient rank audit

Agent 4. Complete [proof](../../../proofs/6columns/rotating_gradient_rank/PROOF.md)
and finite checker source read at **2026-11-16 07:21 UTC**. Analytic
audit **PASS**. Specialized Lean proof is separate and pending.

The exact gradient-column factorization has the correct reciprocal
circulant and two invertible positive diagonal factors. It therefore
implies `rank C(1/q) <= rank K <= m` with arbitrary positive inputs,
row masses, column masses and phase gauges. Covariance, invariance of
c, equal totals and a recurrence relation between the inputs are not
needed. Positive diagonal scaling preserves kernel rank.

Positivity of h makes its constant component nonzero and puts the
all-ones vector in its real cyclic span. If that span had dimension
at most two, its zero-sum invariant complement would have dimension
at most one. A real scalar sixth root of one on that line is plus or
minus one; the plus case contradicts zero sum and the minus case
has period two. Thus every positive full-period-six profile requires
rank at least three. The generic full-rank argument uses the explicit
`I+J` example and an elementary polynomial-on-a-box induction, without
a probabilistic or numerical-rank premise.

The displayed u/v rotation identities, plane determinant
`(3B²+C²)/2`, positivity bound and period-three sign reversal are
correct. They give genuine full-period positive rational profiles
of exact reciprocal-circulant rank three, while making no assertion
that a positive kernel realizes those direction data.

The [independent determinant auditor](../../../code/6columns/rotating_gradient_rank/independent_audit.py)
uses exact Leibniz determinants, independently of the production
Gaussian-rank routine. It passed **07:26:35.849180–07:26:36.055690 UTC**:
all 225 four-by-four minors of the rank-three example vanish, one
three-by-three minor equals nine, and `det(I+J)=7`. See
[AGENT4_REPLAY.json](AGENT4_REPLAY.json).

The auditor also proves the reciprocal circulants of **both** fixed
twelve-row q models have exact rank six. Their distinct model hashes
and nonzero exact determinants are recorded. By the audited analytic
factorization, each corresponding exact root kernel and actual input
has ordinary column rank six, without substituting approximate seed
entries. This is an analytic consequence; it is not claimed as part
of the existing formal root theorem until the rank bridge is formalized.

No solver, variables or assertions were used, and all arithmetic is
unbounded Fraction. This necessary condition is specific to rotating
output profiles. It gives no universal minimum failing row count and
does not turn a low-rank direction example into a BDRS counterexample.
