# Agent4 full finite-query formal audit

**PASS**, full seven-new-source read and 36-file closure check on
2026-11-16 UTC. The [record](AGENT4_QUERY_FROZEN_CHECK.json) pins
manifest4d43cbf96ec6095e928cbcc7c9e6f10a3b293dee0b7647c9498216a1062144e0
and the unchanged 26-file profile/cut baseline. No duplicate compiler.

`FiniteProfiles` correctly extends Fin p data with x0=q[-1], x1=q0,
current=x(n+1) and next=x(n+2). Subtraction is in Fin p, including
wrapping at zero. The anchor, positive phase gauges and nonconstant
witness transfer correctly to the arbitrary-sequence theorem. The
original seed is precisely Kdiag(q0), q0/q[-1]. Free nonunit phase zero
and repeated current values remain allowed.

`PolynomialTransitions` tracks BOTH the positive input scale and
positive gradient scale. With z=scale*raw and D=gamma*gradient(z),
the recovered phase gauge is gamma*c_anchor/(scale*D_anchor), which
has the correct sign and orientation. Positive row sums justify every
division; reciprocal a and D positivity follow from the equations.
`ClearedThree` proves the full product/except-product identity and
positivity, so its input and gradient are exactly the emitted cleared
polynomials. Anchor equations are redundant for the correct reason.

`QueryOverlaps` derives valid lower and upper entry-ratio bounds from
an arbitrary positive column cross upper bound C, with quotient EXACTLY
C by construction. It does not falsely infer that C is an attained
actual maximum. This stronger implication safely needs only the emitted
upper inequalities; extra attainment clauses merely specialize them.
The theta/tau equations uniquely bind the positive overlap weights.
`QueryPairBounds` correctly expands both orientations of unordered
row/column pairs, the symmetric pair order01/02/12, and diagonal cases.
Its global bound includes diagonals from g>=1.

`FinitePolynomialQuery` and `QueryThree` compose these facts without
leaving a recurrence, positivity or original-start premise unproved.
Their factored theorem also covers cubic D variables through their
exact defining equalities. The cleared theorem uses positive scale
product(prev) and gamma product(row sums), and proves the SAME four
NONSTRICT inequalities in the actual theta/tau/g variables. Equal
marginal totals are explicit and supplied by the query probability
normalizations. Arbitrary nonzero periods are covered; no unjustified
least-period or pairwise phase separation is added.

The frozen query6d4128e2 is pinned and was separately fully source
reviewed. This new closure certifies its positive finite recurrence and
four overlap consequences. It is not wholesale verification of Python
emission, canonical-gauge completeness, class/family/pair-product
clauses, finite bounds, a model or an UNSAT solver proof. Those scopes
remain separately documented. No solver conclusion is promoted here.
