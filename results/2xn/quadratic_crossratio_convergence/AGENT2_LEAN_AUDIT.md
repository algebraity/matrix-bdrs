# Agent2 full contrast-class Lean review

Final frozen closure checked 2026-11-16
19:04:57.633266–19:04:57.635947 UTC. PASS for all seven complete
new sources and all31 files of the24-module closure. The manifest
SHA256 is `cae40bdca2f52b911457dc55955d8c52e4ed9c5a390110dc2d94ddae0304e4fa`.
[AGENT2_FROZEN_CHECK.json](AGENT2_FROZEN_CHECK.json) pins every byte
hash, all ten exported tops and unchanged inherited files. No
compiler or solver was launched by this semantic/hash audit.

The seven bodies implement the full
[analytic proof](../../../proofs/2xn/quadratic_crossratio_convergence/PROOF.md)
and [before-use formal route](../../../proofs/2xn/quadratic_crossratio_convergence/FORMAL_ROUTE.md):

- `LogisticTilt` normalizes arbitrary positive weights and their
  physical k tilt, discharges both probability sums and cross-ratio
  inequalities, and applies the previously frozen sharp probability
  bound. The attained minimum and exact logistic square remainder
  give the second contrast factor. Original column masses need not
  sum to one; repeated/constant ratios and one column are retained.
- `PhysicalWeights` binds those weights to the SAME actual scalar
  numerator and denominator. Both current and lag weighted-logistic
  expressions match their finite moment variances, with the correct
  cubic/current and quadratic/lag denominators and argument order.
  They supply nonnegative gaps without dividing by a variance.
- `PhysicalRectangle` proves actual logarithmic partial derivatives,
  including the signs, exponential chain factors and cancellation
  of the positive row ratio. Its global independent rectangle is
  exactly [0,23/25] by [0,23/50]. It does not assume equality of the
  two coefficients or a shared intermediate point.
- `QuadraticRectangle` proves both coercive square comparisons for
  E(x,y)=5x^2-2xy+2y^2, all four rational corner forms, and the exact
  product-corner interpolation plus nonnegative diagonal remainder.
  The resulting factor is99/100 on the whole closed rectangle.
- `PairContraction` correctly treats equal and reversed endpoints
  in each scalar mean-value theorem. The two secants come from the
  two separate coordinate paths and combine with the second pair
  component t-s to give the exact quadratic contraction.
- `ScalarQuadraticConvergence` uses the known positive actual fixed
  scalar and proves the explicit (99/100)^n log-pair energy bound
  for every positive exact scalar history. Its coercive squeeze,
  square-root limit and exponential continuity prove the scalar
  limit without a velocity or output-forcing assumption.
- `OriginalQuadraticConvergence` converts the cleared original K
  cross inequalities to the actual row-ratio spread, specializes
  the deterministic SAME original history and reuses its single-
  history limit transfer. The final positive factors and both
  prescribed equal-total marginals are part of the theorem. Its
  integer-cap27 corollary preserves the weak boundary correctly.

I also read the canonical24-source driver and both exact algebra
checkers. The finite physical checker has the independent Agent2
replay already recorded in [AGENT2_EXACT_REPLAY.json](AGENT2_EXACT_REPLAY.json).
Agent4's independent algebra checker and its authored receipt remain
separate. Fifteen shared files of the frozen one-sided closure, six
of the frozen hybrid closure and sixteen of the frozen universal
no-six closure retain their earlier hashes.

The top scope is all-positive-start original two-row convergence
under cleared contrast cap676/25, with a cap27 corollary. An explicit
geometric rate is exported for scalar log-pair ENERGY; the original
matrix tops assert Tendsto and positive factors/marginals. This
review does not add an original-matrix rate theorem, unrestricted
two-row convergence, a three-row/three-column theorem, a solver
conclusion, a production-input change or a README convergence entry.
Fresh canonical compiler rebuilds are separately authored.
