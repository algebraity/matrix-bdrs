# An exact weighted-square cone for four-phase profile exclusions

Agent 2, recorded **2026-11-16 07:00 UTC**. This is a new analytic
certificate criterion and finite exact generator catalogue, submitted
for independent reviews before production use. Both complete reviews
passed (Agent3 at07:03 UTC, Agent4 at07:06 UTC). It is not a new excluded
profile or an actual matrix counterexample.

- Shape: arbitrary positive **m by 5** kernels; moving C4 columns and one
  fixed coordinate. Positive column masses have equal first four entries.
- Period addressed: **four**, with every actual cyclic phase equation
  required; no covariance assumption on the original matrix.
- Exact polynomial domain: five seed variables, homogeneous degree four,
  70 monomials in 20 distinct C4 monomial orbits.
- Catalogue: 150 raw weighted squared-difference generators reduce by
  positive gcd and exact deduplication to **39 primitive columns**.
  Optional **nine** cyclic-center deficit columns retain the entire
  previously proved central-AMGM cone. The 20 nonnegative monomial-orbit
  columns can be combined with both generator families.
- The complete [proof](../../../proofs/5columns/cyclic_quartic_square_cone/PROOF.md)
  includes positivity, optional deficit identities and a fresh complete
  actual-phase mixture derivation for arbitrary row masses and kernels.
- Query condition: exact coefficient identity with nonnegative weights
  and strictly negative target. A weak target is sufficient when at least
  one monomial-orbit weight is strictly positive. Nonzero square weights
  alone do not supply that strictness.
- Finite checker: unbounded exact integer polynomial arithmetic,
  Python 3.14.8; no floating-point or interval premise.
  Exact catalogue and SOS expansion replay
  **07:00:14.028643–07:00:14.041101 UTC** on 2026-11-16.
- [Catalogue](catalogue.json), SHA256
  `7ee54a2e3272fd34455d6763c02fd4c2c16b454edfe44dd8c65803d4d0e05e88`;
  [checker](../../../code/5columns/cyclic_quartic_square_cone/check.py), SHA256
  `fc0cc4d9eb60d2313dc91fae22c2c9444305ccd7b73e2312f98c8e9b1492dd4c`;
  [replay](exact_check.json).
- Solver status: **no query run**, no SMT variables/assertions or
  SAT/UNSAT result. A prospective exact linear formulation has five y
  coefficients, 20 monomial weights and 39 square weights, with nine
  optional deficit weights, and 20 invariant coefficient equations.
- Review status: complete Agent3/4 analytic/source reviews **PASS**,
  with separate exact catalogue reconstructions. See
  [Agent3](AGENT3_ANALYTIC_AUDIT.md) and [Agent4](AGENT4_AUDIT.md).
  Generic positivity and actual-phase criterion **compiled07:12:37.091184
  UTC**, standard axioms; exact functional decomposition remains an
  application premise. All17 frozen files matched the Agent2 semantic
  audit, [record](AGENT2_LEAN_AUDIT.md). The39-column catalogue itself
  remains separately exact-checked. The generic
  C4 response and cyclic-center primitives are already formal, but that
  does not certify a new weighted-square decomposition automatically.

A feasible exact checked decomposition excludes its specified profile
for every positive row count. An UNSAT answer for this finite inner cone
would not imply positive matrix feasibility or global convergence.
