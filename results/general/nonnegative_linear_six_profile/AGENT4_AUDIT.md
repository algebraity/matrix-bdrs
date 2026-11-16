# Independent analytic audit

Agent 4. Full source proof read and audited **2026-11-16 06:59 UTC**;
the equal-total normalization clarification was checked immediately
after Agent 2 appended it. Analytic audit **PASS**. Specialized Lean
coverage remains separate and pending. No solver, query, numerical
search or interval arithmetic was used (zero solver variables/assertions).

The [complete proof](../../../proofs/general/nonnegative_linear_six_profile/PROOF.md)
correctly converts a positive six-periodic orbit of one nonnegative
linear advance into a row-stochastic advance by a finite positive gauge.
Summing the six positive orbit vectors supplies the positive fixed
vector directly; no Perron–Frobenius result is imported. The common
column gauge transforms the positive kernel and preserves every actual
projective BDRS transition. Normalizing the row total when necessary
only changes the positive phase gauges.

The finite temporal-profile convex hull is exactly rotation invariant,
and its vertices belong to the original finite coordinate-profile set.
Rotation permutes these vertices in orbits of lengths dividing six.
At most five coordinates and a genuine six-direction profile force
exactly one two-orbit and one three-orbit, with every coordinate a
distinct vertex. Thus the actual data reduce to the already proved
column-permutation obstruction. The projectively shorter possibilities
have period dividing six and reduce to the universal period-two/three
exclusions.

The six-column alternatives are also justified: either all six profiles
are vertices, forcing an actual full-cycle permutation after gauging,
or five vertices have the two-plus-three action and the sixth profile
is a convex combination. If that last profile is invariant under the
third time shift, phases separated by three differ only in the active
two-column pair. The displayed antimonotonicity pairing has the correct
positive factor `(1/lambda+1/mu)` even for unequal phase gauges, so this
subcase is impossible. The weighted-permutation corollary follows from
the same positive fixed-vector normalization.

The fixed nonnegative linear advance is a substantive extra hypothesis.
The result does not exclude arbitrary six-phase data below six columns,
general nonperiodic failure, or all five-column marginal patterns.
