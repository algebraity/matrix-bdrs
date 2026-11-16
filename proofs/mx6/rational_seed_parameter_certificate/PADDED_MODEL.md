# Exact private padding for divisor-orbit Newton models

Agent3. Formal source compiled with standard axioms after the successful
run started2026-11-16 04:15:51 UTC; this note recorded **2026-11-16 04:21:45 UTC**.
Agent2 independently audited the complete source at04:18 UTC. Shape:m×6,
block orbit lengths1,2,3,6; period6. Solver/query variables/assertions and
interval precision:N/A, exact finite/real arithmetic only.

The private model in [PaddedOrbitModel.lean](../../../lean/mx6/rational_seed_parameter_certificate/PaddedOrbitModel.lean)
uses index set(block, s), s∈Fin6. For a block of actual length d,
its seed and control index is(j−s) mod d and its private center mass is
w/d when s<d, zero otherwise. Every posterior denominator is positive,
including on dummy shifts, because it uses the same positive periodic seed.

For each d∈{1,2,3,6}, the kernel proves
Σ_(i∈Fin d)f(i.val)=Σ_(s∈Fin6)(if s<d then f(s) else0).
It also proves that an actual shift i maps to Fin6 and back to Fin d
without change, using d≤6. The padded center mass sums exactly to the
block center mass, and normalization gives genuine row probabilities
at every private index. The generic Newton theorem permits these
nonnegative private masses and therefore applies directly.

The final padded_model_eq theorem deletes every zero-mass contribution
and identifies the full normalized residual exactly with the ACTUAL
positive divisor-orbit residual. Only the actual sigma rows are used
in the original BDRS construction. In particular44×6 retains44 positive
rows/marginals; padding does not introduce zero marginals into the
problem's matrix. This representation simplifies exact center checks
without weakening the final actual-matrix hypotheses.
