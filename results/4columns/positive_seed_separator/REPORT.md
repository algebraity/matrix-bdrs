# Fixed-direction rotating four-cycle excluded for every positive seed mixture

Discovery: Agent 1. Polynomial/semantic audit and simpler integer
certificate: Agent 4. Solver search start
2026-11-16 01:06:06.243449 UTC, stop 01:06:06.248329 UTC.
Independent certificate and report completed
2026-11-16 01:07:50 UTC.

**Exact analytic exclusion:** no rotating four-column construction
with direction \(q=(8,32,16,1)\), uniform column marginal and cyclic
block row weights can use any mixture of strictly positive circulant
seed blocks to produce that cycle. This covers all positive real seed
entries, every divisor block size, and arbitrarily many blocks/rows.
It does not exclude a different direction or a general four-column orbit.

* Matrix size: arbitrary rows, four columns, under the stated rotating
  block symmetry.
* Exact parameters: \(q=(8,32,16,1)\),
  \(z=(64,256,1/8,2)\), \(p=(1024,1024,1,256)/2305\),
  separator \(y=(-1,1,64,-1)\).
* Period: prescribed rotating period four.
* Solver: Z3 5.4.1.0, QF_LRA, four real variables and 36 assertions
  (35 nonnegative polynomial coefficient constraints and one negative
  target constraint). SAT means a separator was found; it is not an
  orbit-SAT result. No UNSAT solver proof is being asserted.
* Arithmetic: exact unbounded rational search; independent Python
  3.14.8 checker uses exact arbitrary-size integers and fractions.
  No floating point, interval approximation or interval root problem.
* Certificate: 35 strictly positive integer coefficients after scaling
  \(z\) by eight, minimum \(423100416\), and exact target dot product
  \(-192/2305\).
* Verification: search-program exact check and independent standard-library
  expansion check pass; full mathematical denominator/sign and divisor-block
  proof supplied; matching Lean verification requested and pending.

[Full proof](../../../proofs/4columns/positive_seed_separator/PROOF.md).
[Exact certificate](certificate.json).
[Independent checker](../../../code/4columns/positive_seed_separator/check.py).
[Search implementation](../../../code/general/rotating_polynomial_separator.py).
Fixed-direction Lean source and semantics:
[Separator4.lean](../../../lean/4columns/positive_seed_separator/Separator4.lean),
[verification coverage](../../../lean/4columns/positive_seed_separator/VERIFICATION.md).
The polynomial, arbitrary finite positive mixture exclusion, and exact
Sinkhorn binding compiled by 2026-11-16 01:12:02 UTC. Agent 4 read
the full source and checked its formulas against the certificate.
The proportionality-constant normalization and shorter-block duplicate-row
interpretation are analytic steps unless expressly added to the Lean coverage.

The search trace remains scratch in `.work/rotating/poly4-obstruction.jsonl`;
the small standalone certificate above contains every numerical quantity
needed for independent verification. No literature theorem is a premise.

## Explicit box extension

Investigation started 2026-11-16 01:10:19 UTC; standalone exact checker
passed 2026-11-16 01:12:02 UTC. With separator
\(y=(-8,9,512,-8)\), the exclusion holds simultaneously for every
real direction in the closed box

\[
(399/400)(8,32,16,1)_j\le q_j\le(401/400)(8,32,16,1)_j.
\]

All seed entries remain arbitrary positive reals, with any finite
number of circulant/divisor blocks. The proof splits the 35 polynomial
coefficients into positive and negative center term sums, and checks
their signs uniformly using exact multiplicative rational bounds.
The target remains strictly separated throughout the box.

No additional solver query or interval root problem was used. There
are 35 exact signed-coefficient comparisons and two rational power
inequalities; all arithmetic uses unbounded integers/fractions in
Python 3.14.8. The complete analytic box implication and certificate
are written; full matching Lean coverage of this extension remains pending.

[Box proof](../../../proofs/4columns/positive_seed_separator/ROBUST_BOX.md).
[Box certificate](box_certificate.json).
[Box checker](../../../code/4columns/positive_seed_separator/check_box.py).
