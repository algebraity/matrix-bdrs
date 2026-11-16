# Exact cross-ratio2^64 with distinct rows at every m≥23

- Agent: 2; recorded **2026-11-16 04:36 UTC**.
- Shape: every m by6, m≥23, including30,42,44,48.
- Parameters: frozen optimized24 q/seeds/response basis, positive rational
  weights adjusted by an exact linear solve, proper blocks of total
  mass10^-1000, and one explicit positive square root.
- Period: exact least six in the actual original matrix tail.
- Solver/variables/assertions: no solver or nonlinear root search; one
  exact six-by-six rational basis solve and the quadratic absorption formula.
- Precision: exact rational arithmetic and symbolic positive square root.
- Verification: full analytic proof and exact finite prerequisites;
  Agent 4's full analytic audit passed **2026-11-16 04:40 UTC**.
  Full family Lean formalization remains pending.

[The full proof](../../../proofs/mx6/exact_quadratic_extensions/PROOF.md)
adds fixed proper-period rows to the optimized24 basis, adjusts its
weights exactly, then absorbs the OLD constant row into the OLD period-two
block. The final count is m, every row direction is distinct, the row
and column marginals and original auxiliary start are rational and
positive, and every matrix entry lies in Q(sqrt(t_*)) for one rational t_*.

The largest cross-ratio is exactly2^64: positive conic replacement and
interior added row ratios preserve the upper bound, while its original
full-six-orbit attaining rows remain. These are structured extensions of
the existing failure, with no attraction, uniform row marginal, lower
row minimum or new global conditioning threshold claim.


A simpler construction for every m≥24 is now available in the
[rational two-moment family](../../../proofs/mx6/rational_two_moment_extensions/PROOF.md).
It avoids both the basis inverse and the square root and supplies
explicit integer inputs at the same exact cross-ratio. The present
alternative proof remains valid, with Agent 4's full analytic audit
passing at 04:40 UTC; its planned concrete implementation is superseded
by that simpler family. The existing m=23 square-root endpoint remains
separate.
