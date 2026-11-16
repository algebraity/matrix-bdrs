# Positive 24 by 6 nonconvergence with exact largest cross-ratio 2^64

The complete theorem
`BDRS.Cycle.Witness24Reduced.counterexample_with_crossratio_bound`
compiled successfully **2026-11-16 01:41:54 UTC**, with only standard
Lean axioms. Run
`bash code/24x6/reduced_crossratio_six_cycle/check_lean.sh` for a complete
source rebuild. The row-ratio enclosure proof has 864 finite cases and
takes several minutes with one Lean worker.

Toolchain: Lean 4.35.0, commit
eb6cafb7290e8bd5f2937522d8d804f58f02bafc, read-only mathlib under
`/hdd/math/machine-proofs-omfg`. All new build artifacts remain in
`.work/lean`; exact module starts and stops are appended to the Agent3 ledger.

The new witness is separate from the earlier 24 by 6 witness and its
stability/robustness data. Its six block lengths remain 3,6,2,6,6,1;
integer exponents and exact positive block masses are newly defined in
`Witness24Reduced.lean` from the frozen matching witness.json. The base
Sinkhorn identity, all positivity and both marginal totals are checked
exactly. The finite row permutations and infinite original BDRS orbit are
proved by the same independently checked general mechanism as before.

`Counterexample24Reduced.lean` proves actual original-iteration
nonconvergence, with positive input, marginals and auxiliary initialization,
probability marginal totals and two distinct phases. Scalar drift of the
auxiliary variable is retained, so exact vector return is not assumed.

`CrossRatio24Reduced.lean` defines exact positive lower and upper ratios
for each ordered column pair. Every row satisfies the enclosures, proved
by finite kernel arithmetic. A generic quotient argument then proves
all K cross-ratios are at most 2^64. Positive column-scaling cancellation
transfers the bound to the actual initial matrix M. An exact attaining
ratio uses rows 16 and 14, columns 3 and 1 (zero-based indices).

The top theorem conjoins all original counterexample conditions, failure
of the actual BDRS matrix sequence to have any limit, the universal upper
bound on its input-matrix cross-ratios, and an attaining ratio. Thus the
largest cross-ratio is **exactly** 2^64, not just a numerical estimate.

The generators are outside the trusted boundary: the generated exact
definitions and every required identity, inequality and infinite-orbit
step are checked by Lean. Separate Z3 and interval/Krawczyk evidence is
not assumed by Lean. No `sorry`, custom axiom, native-decide or numerical
premise appears in the accepted proof. The axiom report contains only
propext/Classical.choice/Quot.sound.

This gives an improved certified six-column failure upper bound. It does
not prove minimal row count, cycle attraction/repulsion or robustness of
this new witness. The earlier witness's robustness proof must not be
transferred to these new masses/exponents without fresh verification.
