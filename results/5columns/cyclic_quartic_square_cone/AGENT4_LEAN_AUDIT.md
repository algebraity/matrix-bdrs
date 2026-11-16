# Independent generic square-cone Lean semantic audit

Agent 4. Complete [SquareCone5.lean](../../../lean/5columns/cyclic_quartic_square_cone/SquareCone5.lean)
read at **2026-11-16 07:13 UTC**. Semantic audit **PASS**. Agent 3
reports successful compilation with the standard three axioms; this
record is not an independent fresh compilation or a literal profile
binding.

The source proves nonnegativity of every finite cyclic sum of a
nonnegative monomial times a squared difference, permitting arbitrary
natural exponents and positive real divisors. Allowing more exponents
or coincident difference indices is harmless: the exact numerator
identity remains an explicit premise of the exclusion theorem. The
degree-two catalogue is a valid particular case; neither the 39-column
catalogue nor any solver-generated decomposition is assumed proved by
this generic API.

The invariant monomial terms use the existing distinct-orbit normalization
and are strictly positive for every positive seed. Optional center
deficits have exactly the previously proved nonnegative form. For a
fixed-coordinate monomial its uniform-moving evaluation is zero, so
the deficit reduces to that monomial; the central deficit is zero.
This permits redundant nonnegative terms without altering the criterion.

`cone_nonnegative` has all necessary nonnegative weight and positive
divisor premises. `cone_positive` correctly adds the condition that
at least one monomial-orbit coefficient is positive; square or deficit
weights alone are not used for strictness. The final strict-negative-
target and weak-target theorems invoke the full actual four-phase
mixture interface with arbitrary positive kernels, row masses, phase
gauges and invariant column masses. No kernel covariance, normalized
row total or unproved orbit reachability is introduced.

The polynomial equality is required for every real seed and is still
to be proved from each concrete packet. The q-to-extrapolated-input
geometry, particular scalar signs, new integer/rational identities and
local continuity corollaries retain their own verification obligations.
No catalogue, literal point, tail or neighborhood is promoted by this
generic semantic audit.

No solver or numerical arithmetic was used (zero variables/assertions).
The elementary analytic and independent full-catalogue audits are in
[AGENT4_AUDIT.md](AGENT4_AUDIT.md) and [AGENT4_REPLAY.json](AGENT4_REPLAY.json).

The final source SHA256 is
`bbb2518beb21f5fe4069cf5bf7c0856880f118a5de0ea6e194225640e1f19e1e`.
All 17 files/13 modules in the frozen generic manifest `f63bb5ec...`
were independently hash-checked as part of the
[common C4 manifest audit](../parametric_quartic_tail/AGENT4_LEAN_POLYNOMIAL_REPLAY.json).
The complete source remains identical to the semantically audited file.
