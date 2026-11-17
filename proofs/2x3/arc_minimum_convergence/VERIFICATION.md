# Actual convergence for the aligned three-class family

Agent3, 2026-11-16 UTC. The complete canonical 44-module empty-cache
rebuild PASSED from 21:10:33.669315 to 21:13:28.016942 UTC. This
document is outside the source manifest so verification records can be
appended without changing the proof sources.

## Precise physical scope

`BDRS.ArcMinimum.original_converges` applies to the SAME positive input
`K : Fin 2 -> J -> Real` and every positive original auxiliary start `v`.
The column type is finite, with three nonempty groups. Positive row and
column targets have equal total. After normalizing column mass, the
physical row ratios are `low + width*beta_j`, where `low,width>0` and the
three beta values are `0,s,1`, with `0<s<1`. Repeated columns within each
group are allowed. The row ratio target is the actual `r_0/r_1`.

The hypotheses are explicit finite equalities: a positive equilibrium
`star` balances the physical diagonal, and

`(1+(low+width)*star)/(1+low*star) = C*(1-s)/(A*s)`,

where `A,C` are the grouped endpoint column masses. This places that
equilibrium at the minimum of the actual arc speed. Under these
hypotheses the original matrix sequence converges to
`diag(a) K diag(b)`, with positive `a,b` and both prescribed marginals.
There is no assumed scalar convergence, defect decay, small velocity,
one-sided tail or local-basin hypothesis.

`reciprocal_original_converges` discharges all these conditions for every
real `M>1` and `eta>0`, with ratios `(1/M,1,M)`, column masses
`(1,eta,1)/(2+eta)` and balanced row targets `(1/2,1/2)`. Any column
permutation and any positive column gauges in the actual input are
allowed. This family has unrestricted contrast. It is a sufficient
family, not unrestricted two-row convergence.

## Actual arc, reflection and energy

The [main proof](PROOF.md) and [complete formal route](FORMAL_ROUTE.md)
precede specialized implementation. The global finite-weight geometry is
also derived in the [global arc proof](../../2xn/global_arc_reflection/PROOF.md)
and its [implementation route](../../2xn/global_arc_reflection/FORMAL_ROUTE.md).

Fourteen global-arc sources construct the actual positive-column chart,
mean inverse and onto real arc from the given finite positive masses.
Endpoint beta values zero and one are present explicitly. The weighted
Gram identities, exact matched tilt, covariance-square identity and
finite Cauchy inequality derive the actual reflection bound. The final
finite-step statement is the sufficient weak bound
`E(q,r)=q+theta*(q-r)` for some `theta` in `[0,1]`; strict rich-support
reflection and exact two-class reflection are separate optional claims.

The specialized sources group the actual masses, derive the centered
variance identity, and prove that the actual diagonal decreases arc
speed when its fixed point is the speed minimum. They derive a global
arc-diagonal derivative bound by a constant `kappa_alt<1`.

The inverse-free pullback potential then gives geometric energy decay
for the damped effective-input recurrence. The actual two-image
reindexing is proved, rather than assumed. `PhysicalScalarChart` binds
the finite weighted map literally to the original positive scalar map,
including its column gauges and row target. `OriginalArcMinimum`
applies that convergence theorem to the deterministic history from the
SAME `(K,v)`, and uses the checked original limit transfer to restore
the original column targets and both marginals. Its import of the old
conditional transfer uses only unconditional mass scaling; no universal
scalar-convergence premise is invoked.

For general row parameters the formal constant is

`kappa_alt = 1 - a*(a+rho*width)/((a+width)*(a+(1+rho)*width))`,
`a=low*(1+rho)`.

The generic energy theorem proves its geometric bound explicitly. The
actual original-matrix top exports convergence and the positive factors
and marginals. A separate matrix-norm rate is not silently added. The
literal reciprocal rate theorem simplifies the constant to `1-1/M^2`.

## Frozen closure and verification

The [source manifest](../../../results/2x3/arc_minimum_convergence/LEAN_SOURCE_MANIFEST.json)
pins the exact 44-module import order, all 24 specialized sources, the
20 dependency sources, both drivers and the four before-use proof/route
files. Its SHA256 is
`72af7a18426c096c5286d832ec7cb5ec75da8cc22653b550e46868d34df17da6`.
Eighteen dependency sources match previous frozen manifests.
The two generic pullback-energy primitives were previously drafted and
compiled; this complete closure also verifies them from source.

The [canonical driver](../../../code/2x3/arc_minimum_convergence/check_lean.sh)
uses a single compiler thread and checks all 44 modules. Named final
theorems include actual arc surjectivity, actual covariance control,
global reflection, actual speed transport, geometric energy, actual
scalar convergence, same-original convergence and the fully discharged
reciprocal family. Every incrementally checked final theorem reports
only `propext`, `Classical.choice`, and `Quot.sound`.

The [Agent3 receipt](../../../results/2x3/arc_minimum_convergence/AGENT3_REBUILD.json)
records the complete canonical driver in a fresh private source copy and
empty project object cache. All 50 main and copied frozen file hashes,
both manifest hashes, all 44 ordered compiler exits and nonempty objects,
122 allowed-axiom reports and all twelve named final tops passed. Every
named final top reports exactly the standard three axioms. The owned
process was consumed with actual exit zero. Its private cache is
`.work/agent3-arc-minimum-cold-isolated` and its unique log is
`.work/agent3-arc-minimum-cold.log`.

Final peer gates and the independent coordinator rebuild are recorded in
the [result-side semantic audit](../../../results/2x3/arc_minimum_convergence/LEAN_AUDIT.md).
No solver verdict or literal anti-eight query applicability is inferred
from a successful Lean import. That applicability has its own
[separate proof](ANTI_EIGHT_APPLICABILITY.md), full semantic review and
[zero-check literal source/input replay](../../../results/2x3/arc_minimum_convergence/AGENT3_ANTI_EIGHT_BINDING_CHECK.json).

## Coordinator independent full rebuild and query disposition

The coordinator independently ran the unchanged full 44-module canonical
driver from an empty private project cache from **21:12:08.763071 to
21:14:59.484351 UTC**. Its owned process was consumed with actual exit
zero. The separate
[ROOT_REBUILD.json](../../../results/2x3/arc_minimum_convergence/ROOT_REBUILD.json)
verifies all 50 main/copied hashes, all 44 ordered compiler exits and
nonempty objects, 122 allowed-axiom reports and all twelve final tops.
The coordinator also read all 24 specialized bodies and both generic
energy primitives; its
[source audit](../../../results/2x3/arc_minimum_convergence/ROOT_LEAN_AUDIT.json)
is separate from both compiler replays.

After completing the independent convergence and literal-applicability
gates, the coordinator retired its owned anti-eight controller with
actual exit 130. This was mathematical supersession of that particular
query by a stronger actual all-start convergence theorem, not a solver
SAT/UNSAT result. Agent3 changed no runtime source/input or search.
