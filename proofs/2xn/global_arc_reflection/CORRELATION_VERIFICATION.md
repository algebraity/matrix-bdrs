# Verification of general correlation and directional implicit work

Agent3, 2026-11-16 UTC. The frozen source closure is
[CORRELATION_LEAN_SOURCE_MANIFEST.json](../../../results/2xn/global_arc_reflection/CORRELATION_LEAN_SOURCE_MANIFEST.json),
SHA256 `44ffc1e47ec978b3ce89b99238acd8cffc7ef2af73890202f8e961cadc64e30c`.
It contains 56 Lean modules and 67 files, including fifteen new modules
with 1,869 lines. All 41 inherited Lean sources retain the exact bytes
of the independently closed aligned package `72af7a18`.

The result implements the [same-measure correlation and work proof](CORRELATION_AND_EXCURSION_WORK.md)
using the approved [direct Hankel route](CORRELATION_HANKEL_ROUTE.md).
The separately documented [elementary diagonal rate](CORRELATION_DIAGONAL_RATE.md)
is deliberately coarser than the sharp square-root rate in the original
paper. The mathematical directional conclusions are unchanged.

## Meaning of the formal statements

The finite model has positive probability masses and endpoint-column
coefficients in `[0,1]`, with both endpoints attained. Its endpoint
probabilities, arc, mean inverse and matched reflection are the literal
functions from the earlier frozen global construction. Zero coefficients,
unit coefficients and repeated ratio classes are included.

| New source | What is proved and bound to the actual model |
| --- | --- |
| `CorrelationAlgebra`, `CorrelationMoments` | Positive transformed weights on the SAME finite measure; normalized mass identity; covariance equals a positive two-moment minor; the correlation derivative numerator equals `sigma*(sigma-1)` times the positive Hankel Gram. Strict numerator signs have explicit distinct-value guards. |
| `EndpointProbability`, `ActualCorrelation` | Actual endpoint-cell calculus, mean/complement/variance identities, literal Möbius relation, positive covariance and Pearson correlation, and the finite probability covariance bound. |
| `EndpointCovarianceCalculus`, `CorrelationMonotonicity` | Exact derivative of squared Pearson correlation and its order toward the fixed base state on the whole real line. The MVT is applied to actual cells, not an independently supplied correlation function. |
| `CorrelationReflection` | The old actual covariance SOS is retained before Cauchy, giving the sharpened lag bound by SAME-model Pearson correlation. |
| `CorrelationDiagonal` | The literal fractional-linear diagonal has positive derivative. Its ordered product with the actual lag derivative is bounded by the derived `correlationRate=(AD-BC)/(AD+BC)` in `(0,1)`. The output-between-inputs condition is explicit. No separate global arc-diagonal contraction is assumed. |
| `MonotoneRangeInverse`, `PhysicalImplicitGeometry` | The actual diagonal's range is open and order-convex. The actual inverse is constructed on that range; the fixed point and restoring signs are derived. The integral of the actual inverse force is differentiable and strictly positive away from the fixed point. |
| `ImplicitSpeedWork`, `ImplicitWorkOrder` | Exact finite-speed work in both orientations, the compensated interval estimate, and strict outward/crossing losses. Threshold speeds are obtained by IVT and monotonicity, rather than assumed. Crossing includes an exact hit of the fixed point. |
| `PhysicalCorrelationWork` | Literal positive raw-scalar conjugacy and work inequalities for the SAME finite kernel/masses/target ratio. Incoming speed signs are derived from the actual map. |
| `OriginalCorrelationWork` | The deterministic scalar history of the SAME original positive matrix and auxiliary start. Column-mass normalization cancels algebraically in the scalar map. The actual arc recurrence and interval membership after its finite prefix are derived, then both work inequalities apply at every later update. |
| `GeneralCorrelationWork` | Finite min/max indices construct the endpoint model for every nonconstant positive finite two-row kernel. The final existential model has literal original row ratios, normalized original column masses and original target ratio; its work predicate includes both explicit all-time inequalities. |

The main named tops are `BDRS.GlobalArc.Model.actual_ordered_coupled_slope`,
`BDRS.GlobalArc.Model.original_outward_implicit_work`,
`BDRS.GlobalArc.Model.original_crossing_implicit_work`, and
`BDRS.GlobalArc.original_general_directional_work`. The full list of
nineteen printed tops is in the manifest. The canonical driver is
[check_correlation_lean.sh](../../../code/2xn/global_arc_reflection/check_correlation_lean.sh).

## Original-time and energy conventions

`originalWorkArc` is the arc of the actual `originalScalar K r c v`
extracted from the deterministic cumulative original recurrence. Its
scalar recurrence is proved from `original_scalar_spec`, with the SAME
`K`, row targets, column targets and arbitrary positive original start
`v`. No universal scalar convergence premise is invoked. The final
inequalities compare the pairs at scalar times `(n+3,n+2)` and
`(n+4,n+3)` for every natural `n`; both pairs are beyond the derived
two-step absorbing-range prefix. This indexing is explicit in the tops.

The energy is precisely the implicit arc energy
`V(q)+(q-r)^2/2`, where `V' = actualDiagonalInverse-id` on the actual
diagonal range. It is different from the direct balanced logit-force
energy used by the separate fully closed balanced-target convergence
theorem. No convexity of this implicit potential is assumed.

## Verification state and limits

All fifteen new modules compiled incrementally with standard axioms.
The complete canonical 56-module private empty-cache replay passed at
`2026-11-16T22:21:53.807604–22:25:35.353024 UTC`, with actual exit0.
Its completion receipt is
[AGENT3_CORRELATION_REBUILD.json](../../../results/2xn/global_arc_reflection/AGENT3_CORRELATION_REBUILD.json).
All 67 main/copied hashes, 56 ordered zero compiler exits and nonempty
objects, 171 allowed standard-axiom subset reports, and all nineteen
named tops with exactly the three standard axioms passed.
Independent full source reviews and the parent rebuild are separate
gates. Agent2 and Agent4 have now completed independent full reads of
all fifteen new bodies and all 67 frozen hashes: Agent2 at
`22:28:52 UTC` and Agent4 at `22:26:22 UTC`. Their receipts are
[AGENT2_CORRELATION_LEAN_AUDIT.md](../../../results/2xn/global_arc_reflection/AGENT2_CORRELATION_LEAN_AUDIT.md)
and [AGENT4_CORRELATION_LEAN_AUDIT.md](../../../results/2xn/global_arc_reflection/AGENT4_CORRELATION_LEAN_AUDIT.md).
The parent independently rebuilt the whole unchanged canonical closure
from an empty private project cache at
`2026-11-16T22:25:52.931839–22:29:35.775354 UTC`, actual exit0.
Its [ROOT_CORRELATION_LEAN_REBUILD.json](../../../results/2xn/global_arc_reflection/ROOT_CORRELATION_LEAN_REBUILD.json)
checks all 67 main/copied pins, 56 ordered zero exits/nonempty objects,
171 allowed reports and all nineteen tops exactly standard-three.
The parent's complete fifteen-body semantic gate and exact frozen-source
check are recorded in
[ROOT_CORRELATION_LEAN_AUDIT.md](../../../results/2xn/global_arc_reflection/ROOT_CORRELATION_LEAN_AUDIT.md).
All source and independent build gates for this directional scope are closed.

The original finite checker was independently replayed at
`21:57:06.369381–21:57:06.646813 UTC`: four universal identities,
36 same-model ordered controls, 72 correlation controls, 264 cross-Gram
determinants, 72 literal scalar bindings and twelve two-class equality
controls passed. This finite calibration is not a substitute for the
Lean universal proofs.

The final scope has no balance, symmetry, contrast or three-support
restriction and no independent velocity, forcing or work-budget
premise. Constant-ratio kernels are outside the positive-variance arc
definition; their already proved convergence remains separate. Strict
rich-support Pearson MVT and two-class equality clients are not explicit
final tops. No turn/rest classification, inward same-side payment,
whole-excursion budget, unrestricted unequal-row convergence, period
claim, solver assertion or README change is made. In particular the
separately certified inward implicit-energy increase is consistent with
every statement in this package.
