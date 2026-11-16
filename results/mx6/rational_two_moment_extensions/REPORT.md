# Exact integer six-cycle inputs with distinct rows, every m≥24

**Result recorded 2026-11-16 04:44 UTC.** For every integer m≥24, the
construction gives a positive integer m-by-6 input, rational positive
row probability marginals, uniform column marginals and the fixed
rational start `(1/4,16,2048,1/4,1/64,1/32)`. The actual matrix tail
has exact least period six; all row directions are distinct; the
largest cross-ratio is exactly **2^64**. Row marginals are nonuniform.

**Formal update, 2026-11-16 06:24 UTC:** a separate ebar-based formula
now has a complete unconditional Lean theorem on every literal Fin m
shape m≥24, with positive Nat input, rational row probabilities and
start, all rows nonproportional, least-six actual tail and attained
contrast exactly2^64. Root independently rebuilt the full chain in an
empty artifact cache; all29 frozen files matched and the driver exited
zero. The final object completed **06:19:22.206307 UTC**.
[Full formal scope](../../../proofs/mx6/rational_two_moment_extensions/VERIFICATION.md)
and [rebuild metadata](ROOT_REBUILD.json) preserve the evidence.
The saved tbar-based JSON inputs below are a different explicit
parameterization and are not identified with the formal ebar arrays.

This replaces only the optimized24 source's period-two and constant
blocks. Their per-unit gradients lie on an exact rational affine line.
Preserving total mass and one rational eta moment permits arbitrarily
many distinct, low-contrast two-row blocks. The other21 rows are kept.
An optional constant row handles parity, so every m≥24 occurs.
All seeds and masses are rational. Clearing input denominators by one
scalar preserves the first updated matrix, auxiliary update and the
whole subsequent orbit, with the same rational original start.

The [full proof](../../../proofs/mx6/rational_two_moment_extensions/PROOF.md)
and [exact checker](../../../code/mx6/rational_two_moment_extensions/check.py)
give the complete formulas. Concrete integer inputs, rational seeds,
masses and exact finite summaries are saved for
[30 rows](../../30x6/rational_two_moment_extensions/REPORT.md),
[42 rows](../../42x6/rational_two_moment_extensions/REPORT.md),
[44 rows](../../44x6/rational_two_moment_extensions/REPORT.md) and
[48 rows](../../48x6/rational_two_moment_extensions/REPORT.md).
Controls24/25/26 were also verified. The four requested cases passed
2026-11-16 **04:41:13.747008–04:41:29.063009 UTC**.

Verification is exact rational/integer arithmetic using Python3.14.8;
there is no solver, root-finding, interval arithmetic or floating-point
inference. Solver variables/assertions: **0/0**. The checker recomputes
the frozen source identity, both mass moments, all six phase gradients,
eight actual BDRS updates for each rational and integer input, all row
pairs, and cross-ratio upper envelopes plus a retained attaining pair.
Each shape's exact parameter values and start/stop times are in its
`witness.json` and `exact_check.json`.
The coordinator independently replayed all four requested inputs at
**04:50:59.934252–04:51:15.453640 UTC**; the
[replay metadata and frozen input hashes](ROOT_REPLAY.json) are preserved.

Source: [optimized24 exact certificate](../../24x6/reduced_crossratio_six_cycle/witness.json),
SHA256 `9e4024812b74a5dfd2102105b3a8f5880f41030a3b7b4f501bc9461b34f87211`.
Its existing Lean theorem is in
[the source verification](../../../lean/24x6/reduced_crossratio_six_cycle/VERIFICATION.md).
The tbar family has a full analytic proof and exact arithmetic checks;
its separate literal JSON-to-Lean bindings remain pending. No external
theorem is used. The [ebar-based variant](FORMAL_FAMILY.md) has the
completed formal existence theorem described above. For m>24 its
inputs generally differ from the frozen requested-shape tbar packets.

This strengthens arithmetic explicitness of the larger-row examples.
It does not improve the smallest failing row count18, the largest
known conditioning improvement2^64, or assert uniform-row or attracting
failure. It remains a structured extension of the same six-cycle.
The [exact23 quadratic endpoint](../../23x6/reduced_crossratio_absorption/REPORT.md)
is separate. No priority claim is made.

Reproduce the requested shapes with

```sh
python code/mx6/rational_two_moment_extensions/check.py --rows 30 42 44 48
```
