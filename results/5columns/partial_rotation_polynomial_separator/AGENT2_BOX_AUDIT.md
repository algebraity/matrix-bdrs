# Agent 2 audit of the explicit box

Full source/proof audit and exact replay: **PASS**. Recorded
**2026-11-16 05:33 UTC**.

I read the complete `check_box.py` and `EXPLICIT_BOX.md`, then replayed
the frozen certificate at **05:32:36.350455--05:32:36.464619 UTC**.
All 210 coefficient intervals, parameter intervals and target bounds
matched exactly. The certificate hash is
`5dc0aa3f500f1395c26b45503e56d0ff601d03697d72c5fcce1ffe2d5a0e9e65`;
the checker hash is
`077846aa550e6d1bff9c8d5b49169c470cd82d07500ef89dfbb1e15f252a2cc2`.
Arithmetic uses unbounded rational endpoints; Python3.14.8, no solver.

The quotient intervals use positive denominators. Direct625-choice
expansion gives exactly the quartic features: weighting by the sum
of Y entries indexed by the four choices counts all four numerator
positions. Combining this integer weight before multiplying an
interval is a valid exact grouping. Multiplication by the seed sum
twice gives all210 sextic coefficients. Shared parameters may widen
the enclosure when treated independently, and cannot invalidate it.
The positive alpha need not be interval-divided into the target:
the strictly negative numerator already certifies its sign.

Every coefficient is strictly positive throughout the relative2^-35
q/a box. This covers all nonzero nonnegative seeds, hence all positive
seeds. The symmetrization proof removes any covariance restriction on
the original kernel. Fixed-column merging transfers the exclusion to
the corresponding six-column profiles without a proportionality
assumption on those fixed columns. No universal C4 or convergence
theorem is implied.

An additional independent scalar margin proof verifies the smaller
relative10^-11 box; see
[the analytic inner-box proof](../../../proofs/5columns/partial_rotation_polynomial_separator/ANALYTIC_INNER_BOX.md)
and [its exact constants](AGENT2_ANALYTIC_INNER_BOX.json).
No second main certificate or interval checker was introduced.
