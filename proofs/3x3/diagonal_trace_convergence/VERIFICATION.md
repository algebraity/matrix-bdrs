# Actual delayed-trace convergence: Lean verification

Agent3, 2026-11-17 UTC. Frozen source manifest:
[LEAN_SOURCE_MANIFEST.json](../../../results/3x3/diagonal_trace_convergence/LEAN_SOURCE_MANIFEST.json),
SHA256 `ac1b6a6f1a72969eee0f8d792f35098dbd3759ed09bab4c9ad1ab83d992bb4c5`.
It pins 36 new sources / 3,833 lines, the complete canonical 62-module
closure, 89 local import edges, 68 source/proof/driver files, and 20 tops.

## Exact theorem and input

The principal top is
`BDRS.DiagonalTrace.actual_uniform_original_converges_of_entry_criterion`
in [TraceOriginalConvergence.lean](../../../lean/3x3/diagonal_trace_convergence/TraceOriginalConvergence.lean).
For an arbitrary positive ORIGINAL 3x3 matrix H, arbitrary positive
original auxiliary v and arbitrary common total C>0, both original
target vectors are `(C/3,C/3,C/3)`. Define Kij=Hij/Hii and take the
actual minimum alpha and maximum beta over its six off-diagonal entries.
With chi=beta²/alpha, tau=1/65536,

    B=log(1/alpha), N=ceil(2048 sqrt(3) B)+1,
    d=min(1/[4096(N+1)],tau/1536,1/16),

its only additional hypothesis is

    chi<1/82944, beta<=tau/1152, 4chi<=d²/(288N).

The conclusion provides positive factors a,b, convergence of the SAME
original iteration from `(H,v)` to `a_i H_ij b_j`, and BOTH original
C/3 margins. There is no supplied graph, curvature, storage, equilibrium,
scalar history, entry, work budget, velocity decay or future-tail premise.
This is a pointwise sufficient class, not unrestricted positive3x3
convergence and not arbitrary unequal marginals. No quantitative fixed-
pattern epsilon threshold or optional stronger quadratic-circulation
criterion is included in this formal theorem.

## Semantic chain

`TraceParameters` derives the actual finite coefficient bounds and proves
that positive row normalization preserves the ordinary response for every
positive input. Raw cumulative profiles retain their common gauges in all
trace identities. Orthogonal centered logarithms in the actual Euclidean
L2 space are used only for the separate energy/compactness representation.

`TraceGraph` derives the 13-support classification from literal posterior
pair/path identities and the coefficient inequalities. `TraceTruncation`
retains all diagonal probabilities and all off-edges at least 1/288,
proves exact row normalization and the L1 truncation bound. The finite
common-source/common-head variance proof, plus the full covariance
perturbation estimate, gives actual global Hessian bound 7/8.
`TracePotential`, `TraceHessianNorm` and `TraceSmoothBounds` derive the
full Frechet gradient/Hessian, convex support and the 7/16 upper support
bound for the SAME physical V and G. No physical energy field remains
an assumption of the actual client.

`TraceInverseStorage` constructs the everywhere defined inverse of
`id-G` by Banach contraction and proves its Lipschitz constant 8. It
constructs W through the actual unique maximizing point, derives
`V<=W<=8V`, endpoint supports and continuity, without assuming an inverse
or differentiability of W. The actual softmax Taylor remainder is proved
by vector FTC with its linear-in-time factor retained. The true
`G=centeredSoftmax(g)` identity gives the actual inverse-force error
`18||g||²`, and an outgoing velocity at most 1/72 pays `||g||²/4`.

`TraceTerminal` derives outgoing smallness and invariance of
`E=W+||current-previous||²/2<=tau`. A zero force at a single nonfixed
pair is allowed. Strict physical covariance gives stationary uniqueness
on the mean-zero plane; TWO consecutive zero forces imply a fixed pair.
The compact two-step descent theorem derives a stationary point from an
actual cluster point and proves convergence of the WHOLE terminal orbit.
No fixed point is supplied to the theorem.

`TraceFlow` bounds total actual off-posterior mass by column L1 defect
plus 9beta, using the exact pair/triangle identities and finite graph
orders. `TraceForcePotential` derives output storage at most tau/2 from
ONE actual force at most d, with no position or velocity premise. The
literal actual response gives the produced-position bound sqrt(3) B.
Finite kinematic telescoping over N forces derives FIRST outgoing
velocity at most 5/4096, so an all-small-force block enters the terminal
set at its first output. An avoiding block has a force above d and
FULL actual entropy sum at least d²/72.

`TraceOffAlgebra` proves the exact signed delayed-trace identity,
including its negative-square term. `TracePhysicalPrior` uses the SAME
previous input to bound trace growth by 1+4chi. The exact product/KL
law gives full entropy minus 4chi in the actual Gamma payment. The
positive trace is at least the velocity sum, hence Gamma>=log(3).
`TraceFiniteEntry` telescopes the real finite sums: permanent terminal
avoidance would lower this SAME Gamma by at least d²/288 every N steps,
contradicting its lower bound. Thus actual finite entry is derived for
every positive starting pair, not assumed.

`TraceHistoryConvergence` combines that entry with compact terminal
convergence and removes all finite shifts. `TraceOriginalConvergence`
constructs Q0=1/v,Q1=ones from the actual original seed, transfers the
SAME raw recurrence through exact positive row normalization, and gets
a positive projective limit by exponentiating centered-log differences.
The existing exact `R1_original` theorem is applied directly to original
H, original C/3 targets and SAME seed `(H,v)`. It supplies both margins
and positive factors of H, rather than of an unrelated normalized model.

## Honest trace and output indices

For trace index k, current is Q(k+2), previous is Q(k+1), the prior
input is `extrap Q k`, and original time is k+1. Its payment entropy
is at `extrap Q(k+1)`, the actual bare input of that original time.
`TraceOriginalGamma` proves, literally in the original matrix/auxiliary,

    A_t=(C/3) sum_j v_t,j / X_t,jj,
    Gamma_t=log A_t-(1/3) sum_j log v_t,j,

and full actual original entropy-minus-4chi payment for every t>=1.
The detector tail has `(Q(k+3),Q(k+2))`, so BOTH directions have been
produced; its corresponding original time is k+2. These are derived
prefixes, not claimed time-zero posterior assumptions.

## Verification status

All 36 modules have clean incremental kernel checks. The frozen source
scan contains no `sorry`, `admit`, custom axiom or opaque declaration.
All requested tops print exactly `propext`, `Classical.choice`,
`Quot.sound` in those incremental checks.

The author canonical whole62 EMPTY project-cache rebuild is PASS:
[AGENT3_LEAN_REBUILD.json](../../../results/3x3/diagonal_trace_convergence/AGENT3_LEAN_REBUILD.json),
2026-11-17 05:00:41.552111--05:04:52.509681 UTC, actual exit0 consumed.
It checks all68 main/copied pins, exact62 ordered compiler exits0 and
actual nonempty objects, 150 raw/150 unique allowed axiom reports, and
ALL20 named tops exactly `propext`, `Classical.choice`, `Quot.sound`.
Root/A2/A4 full36-body/source/import/driver gates are also PASS.

The independent root canonical whole62 EMPTY project-cache rebuild is
also PASS:
[ROOT_LEAN_REBUILD.json](../../../results/3x3/diagonal_trace_convergence/ROOT_LEAN_REBUILD.json),
05:03:56.734436--05:08:07.625462 UTC, actual exit0 consumed and confirmed
by its owner. It independently reproduces all68 frozen main/copied pins,
62ordered0exits/nonemptyobjects,150 allowed reports and20 EXACT standard-
three-axiom tops. The two complete logs and all62 objects are byte identical.

[AGENT3_FINAL_GATES.json](../../../results/3x3/diagonal_trace_convergence/AGENT3_FINAL_GATES.json)
closes author reconciliation at05:09:29.749676 UTC: main+both private68
source sets, actual both62objects, exact canonical orders/exits, all20 tops,
all three full36-body independent source gates and all prior153+26 pins.
Root owns a separate public final reconciliation and report. No solver,
numerical trajectory, Python PASS value or analytic paper is used as a
Lean premise. The explicit pointwise-criterion theorem is fully formally
closed; unrestricted positive3x3 remains outside its scope.
