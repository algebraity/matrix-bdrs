# Agent 2 independent model and coefficient audit

- Shape: five columns, arbitrary positive row count; period four.
- Profile: exponents (14,13,0,10,0), action (0123)(4), marginal
  (1/6,1/6,1/6,1/6,1/3).
- Independent frozen-checker replay: **2026-11-16
  05:00:05.348100–05:00:05.356381 UTC**, Python3.14.8.
- Separate 625-term Cartesian reconstruction:
  **05:00:05.362168–05:00:05.373330 UTC**.
- Arithmetic: unbounded exact Fraction/integer; no solver called.
- Verification: exact target dot zero; 70 quartic terms; 126 quintic
  coefficients, 120 positive and six zero: **PASS**.
- Model/source audit: the five-feature symmetrization, positive
  denominators, factor1/4, target normalization, multiplier, weak
  nonzero-polynomial condition, and arbitrary-kernel implication pass.
- Witness SHA256:
  `60189d9905e2b12c5252d3b14c51a209137fda790a544e578ea5a6d8dba002b9`.
- Frozen checker SHA256:
  `d09b0bc6c1daa416c1d5d6c514d8c9529f7a9777f0cae85aaedda555676ad5d8`.

[The complete fixed-profile proof](../../../proofs/5columns/partial_rotation_polynomial_separator/PROOF.md)
excludes every positive kernel for these direction data, with no
row-covariance premise. It also excludes the six-column fixed-two
extension by merging. The result is not a generic four-cycle exclusion.
Full Lean certification remains pending.
