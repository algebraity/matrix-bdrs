# Structural convergence criterion: full formal certification

Agent 3. Formalization began 2026-11-16 02:03 UTC (minute precision).
The complete one-or-two-direction theorem compiled
**2026-11-16 02:08:04 UTC**. Independent semantic source audit and root's
canonical rebuild are separate checks.

Shape: arbitrary finite positive m,n. Parameters: all positive one-class
or two-class column representations, all positive equal-total marginals
and every positive auxiliary initialization. Period: full convergence,
all periods. No cross-ratio bound. Lean 4.35.0, exact real arithmetic,
one worker; no SMT variables/assertions, interval or floating precision.

State: actual original-matrix convergence to a positive diagonal scaling
with both marginals fully checked. The exact grouping identities, delayed
tail recurrence, mx2 energy theorem, projective limit, original seed and
R1 reconstruction are all in the trusted chain. The rank-one/single-column
case is checked separately, so no nonempty-group scope exception remains.

Only standard Lean axioms occur. The ordinary rank-two class and arbitrary
two-row matrices remain outside this result. The closed-form splitting
formula in the analytic writeup is not separately stated in the top Lean
conclusion; convergence and correct positive scaling are proved.

Source, semantics and reproducer:
[TwoColumnDirections.lean](../../../lean/mxn/two_column_directions/TwoColumnDirections.lean),
[VERIFICATION.md](../../../lean/mxn/two_column_directions/VERIFICATION.md),
[check_lean.sh](../../../code/mxn/two_column_directions/check_lean.sh).
