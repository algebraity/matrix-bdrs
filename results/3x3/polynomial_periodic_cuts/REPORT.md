# Exact polynomial cuts for three-by-three periodic search

**Complete analytic derivation; Agent4 full review passed.**
The [full proof](../../../proofs/3x3/polynomial_periodic_cuts/PROOF.md)
checks canonical first-row/first-column normalization with free phase0,
exact positive polynomial orbit equations, original-start realization,
hybrid gauge invariance and finite exact-max encodings.

With g the positive square root of the EXACT maximum cross-ratio and
u=1-Theta_r,v=1-Theta_c, every positive nonconstant projective cycle
must satisfy all four inequalities

`3(g-1)^2 >= (g+1)^2`, `3(g-1)u >= g+1`,
`3(g-1)v >= g+1`, `3uv >= 1`.

Spreads and overlap denominators have exact polynomial equations and
max-attainment disjunctions. The infinite-family threshold is translated
to the canonical matrix variables, with its off-slice original-input
argument supplied. No-two/no-three exclusions retain their generic scope.

The coordinator owns all solver workers and code. No search, query,
solver or compiler is run by Agent2 here. The general periodic-profile
hybrid bridge and literal positive three-coordinate transition/overlap
clients now have full Lean proofs and independent rebuilds. Canonical
gauge, exact-max specification, structural clauses, optional pair-product
clauses and solver-proof checking retain separate bindings. No global3x3
convergence, least-period claim for arbitrary p, numerical bound
equivalence or unverified UNSAT conclusion is inferred.

The standalone [exact rational calibration](../../../code/3x3/polynomial_periodic_cuts/check.py)
imports no solver or production search code. It passed
**2026-11-16 13:23:04.139408–13:23:08.075222 UTC**: 36 gauge
identities, 144 positive polynomial transitions, 144 original updates,
24 spread lists, 343 four-product equivalences and 15 family-threshold
cases. The explicit boundary g=5,u=1/2,v=2/3 gives kappa=1/3 and
confirms that strict replacement of the cuts is unjustified. The
[receipt](exact_check.json) records source hashes and exact arithmetic.
These finite calibrations supplement the universal analytic proof;
they do not replace it or establish a new solver result.

The separate [structural companion](../../../proofs/3x3/polynomial_periodic_cuts/STRUCTURAL_BOUNDS.md)
has Agent4's full analytic review. Positive image ratios are strict
weighted averages whenever the column directions differ. The existing
formal two-column-class convergence theorem excludes repeated column
directions at every nonconstant period; row-direction exclusions apply
only at periods four and five. Ordinary rank two with three distinct
directions remains permitted. A standalone [rational checker](../../../code/3x3/polynomial_periodic_cuts/check_structural.py)
passed **13:26:20.227183–13:26:20.257215 UTC** on 405 positive image
comparisons, including 297 strict and 108 proportional-equality cases,
and five exact row/column classifications. The
[receipt](structural_exact_check.json) includes an explicit rank-two
matrix passing all three-direction clauses. Literal query binding and
the structural clauses' specialized formal binding remain separate
from the formal hybrid-transition chain described below.

Agent2 also fully read the three campaign sources. The
[source audit](AGENT2_CAMPAIGN_AUDIT.md) and
[hash receipt](AGENT2_CAMPAIGN_SOURCE_CHECK.json) pin query `6d4128e2`,
worker `78b0f17a` and launcher `c174cae7` at **13:28:14 UTC**.
The optional pair-product clause has its own
[complete finite-sum proof](../../../proofs/3x3/polynomial_periodic_cuts/PAIR_PRODUCT.md),
valid in all three encodings including their positive gradient gauges.
No solver answer or new full formal literal-client status is inferred
from this audit.

The [22-module formal bridge](AGENT2_LEAN_AUDIT.md), manifest
`9c352e41`, proves the arbitrary-shape off-slice profile exclusion and
all four nonstrict products. Root's complete empty-cache rebuild
passed **13:35:03.169281 UTC**, all 26 frozen files matching.
The [seven-module extension](AGENT2_QUERY_LEAN_AUDIT.md), manifest
`4d43cbf9`, binds finite cyclic indexing, exact positive cleared/cubic/
factored transitions, reciprocal triangle bounds and theta/tau equations
to those same four clauses. All 36 files matched Agent2's full semantic
and hash audit at **13:46:58 UTC**. Root independently compiled the
seven additional modules over byte-verified fresh 22-module dependencies
at **13:45:54.430357 UTC**; this was not another whole-29 cold rebuild.
Valid conservative cross bounds suffice for the formal implication;
the query's additional attaining equalities enforce its exact-max
specification without weakening that proof. These formal necessary
conditions are separate from any solver SAT/UNSAT conclusion.
