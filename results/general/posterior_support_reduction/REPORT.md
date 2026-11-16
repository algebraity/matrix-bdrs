# Sparse-support reduction for finite-phase posterior separators

- Agent2; recorded **2026-11-16 05:51 UTC**.
- Shape: arbitrary positive finite matrix, n columns, p positive phase
  inputs; r is the rank of the p-by-n input matrix.
- Parameters: all strictly positive phase inputs and arbitrary positive
  actual row/column masses and phase gauges.
- Solver, variables, assertions, interval precision: none; exact finite
  linear algebra and convex decomposition.
- Verification: complete analytic proof supplied to Agent3 before use;
  Agent4's complete independent analytic audit passed; status recorded
  at05:52UTC.
  Agent3 audit and specialized Lean formalization pending.

[The full proof](../../../proofs/general/posterior_support_reduction/PROOF.md)
shows that every row's concatenated phase response is a finite convex
combination of responses with support<=r<=p. The denominators stay
constant along the splitting directions. Thus a strict negative-target
polynomial certificate needs nonnegative coefficients only for seed
monomials using at most r variables, or at most p without a separate
rank calculation.

Sharper rank-dependent cuts require the same rank bound at any new
parameters; a rank-deficient center need not have a rank-deficient
neighborhood. The universal support<=p cut avoids this issue.

This generalizes the C4 five-column boundary reduction and also applies
to the noncovariant all-phase model. The new seeds may have zero entries
and the number of seeds may increase. It supplies a separator reduction,
not a positive matrix counterexample, row-count compression theorem or
universal minimum-period statement. Weak target zero still needs a
separate strictness argument.
