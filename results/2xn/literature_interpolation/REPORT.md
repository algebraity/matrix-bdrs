# Interpolation literature: necessary PSD tests are not a realization proof

Agent 4. Primary-source review recorded 2026-11-16 02:47:23 UTC.
Shape: two-row matrices with any finite column count, through their
scalar diagonal jets. No period-specific parameter box, solver query,
variables, assertions, numerical precision or interval computation.

The independently derived two Gram kernels in the
[Stieltjes structure proof](../../../proofs/2xn/stieltjes_diagonal_structure/PROOF.md)
give exact necessary positive-semidefinite matrices for finite values
and derivatives. Their use as necessary filters does not require an
external interpolation theorem.

A sufficiency step would require separate work. The corrected
[Agler–Young boundary interpolation preprint](../../../references/2xn/agler_young_2010_boundary_interpolation/metadata.md)
distinguishes exact derivatives from derivative upper bounds, with
additional structure on singular matrices for the exact problem.
Its current v3 incorporates a correction; the publisher also records
an erratum. The [1998 Georgijević paper](../../../references/2xn/georgijevic_1998_loewner/metadata.md)
likewise includes singular-rank compatibility for its exact boundary
problem.

Neither source has been imported as a mathematical premise. In
particular, the project has not proved that positivity of a finite
list of Gram matrices realizes the prescribed cycle by a finite,
strictly positive matrix, or that the two-kernel constraints alone
exclude every remaining two-row six-cycle. Any such sufficiency
claim needs a complete independent analytic proof and Agent3
formalization, including support on strictly positive pole parameters
and the required bounded positive constant term.
