# Strict-target boundary certificates can be made robust

Agent2, recorded **2026-11-16 05:46 UTC**. Shape: five-column C4
row-orbit separator, arbitrary positive phase/profile data. Period4.
No solver, variables or assertions; exact algebra and continuity,
no numerical/interval precision. Full proof supplied to Agent3 before
use. Agent4's complete independent proof audit passed; Agent3 audit
and specialized Lean coverage remain pending.

[The full proof](../../../proofs/5columns/partial_rotation_boundary_reduction/ROBUSTNESS.md)
adds epsilon times the all-ones vector, with0<epsilon<the magnitude
of the negative target dot. The target remains negative and every
retained boundary coefficient becomes strictly positive by the exact
Euler polynomial identity. The fiber slope is unchanged.

Finitely many strict coefficient/target signs persist for nearby
normalized rotating profiles and invariant column marginals. This
gives a relative open forbidden-profile region for all positive
kernel row counts. It is not actual-matrix convergence openness.
An optional exact scalar formula bounds a radius when the center
has the canonical1/6 moving marginal, but a concrete radius still
requires separate finite checks.
