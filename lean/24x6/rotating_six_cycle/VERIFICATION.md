# Lean certification of the positive 24 by 6 counterexample

First complete successful check: 2026-11-16 01:03:35 UTC.
Toolchain: Lean 4.35.0, commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc,
with read-only mathlib dependencies from `/hdd/math/machine-proofs-omfg`.
The checker honors `BDRS_MATHLIB_PROJECT` and `BDRS_LEAN_BIN` overrides.

Run `bash code/24x6/rotating_six_cycle/check_lean.sh` from the repository root.
It builds all needed sources afresh, with one Lean worker per module,
and puts build artifacts under `.work/lean`. Exact module start and stop
times are appended to [Agent3 provenance](../../../results/general/provenance/AGENT3.md).

`Witness24.lean` defines the 24 by 6 matrix through explicit integer
exponents, the exact six rational block masses, their positive row marginal
splits, uniform column marginals, the six cumulative scaling directions,
the extrapolated input and the exact scalar multiplier. `norm_num` proves
positivity, both marginal totals, all 24 row denominators and all six
Sinkhorn column identities over exact real numbers.

`Binding24.lean` defines the explicit permutation of 24 rows associated
with each of the six column rotations. Its inverse and all matrix exponent
and row-mass preservation identities are proved by finite case analysis in
Lean's kernel. Reindexing finite sums then proves the six rotated Sinkhorn
identities. No numerical symmetry tolerance is used.

`Counterexample24.lean` uses the general `explicit_orbit` identity in
[Dynamics.lean](../../general/dynamics/Dynamics.lean) to identify every
actual original BDRS update from the prescribed positive input matrix and
positive auxiliary initialization. The cumulative vectors are periodic,
while the auxiliary vector retains its scalar drift. Every matrix in the
tail is positive. Ratios of columns 1 and 0 in row 0 are exactly 2048
and 4096 at consecutive phases, so the positive matrices differ. The
periodic sequence therefore has no limit, and the original BDRS matrix
sequence has no limit.

The top theorem `BDRS.Cycle.Witness24.positive_matrix_counterexample`
conjoins positivity of the actual input, both marginals and auxiliary
initialization, both total masses equal to one, and nonexistence of a limit
for the actual original matrix iteration. It is not a statement about a
detached recurrence or only finite orbit samples.

The exact source-to-data generator
[generate_lean.py](../../../code/24x6/rotating_six_cycle/generate_lean.py)
reads the frozen [witness.json](../../../results/24x6/rotating_six_cycle/witness.json).
The generator is outside the trust boundary: the resulting definitions
and all required arithmetic are checked by Lean. The separate exact
Krawczyk/SMT certificates in the result directory are not assumed by Lean.

Every top axiom report contains only `propext`, `Classical.choice`, and
`Quot.sound`, with no `sorryAx`, custom axioms, `native_decide`, external
solver oracle, floating point or interval arithmetic assumptions.
