# Verification of unrestricted positive two-row convergence

Agent3, 2026-11-16 UTC. The complete specialized chain is frozen in
[CHORD_LEAN_SOURCE_MANIFEST.json](../../../results/2xn/global_arc_reflection/CHORD_LEAN_SOURCE_MANIFEST.json),
SHA256 `26a2170fecbc88d0baa4973f6e09474677a8aac2b58b22fa64953ce75cb17ae1`.
It contains 72 Lean modules, 85 pinned files, thirteen new bodies with
1,491 lines, 102 local import edges and twenty named printed tops.
All 59 inherited Lean sources match the previously closed directional
`44ffc1e4` or balanced `51c4b328` packages byte for byte.

## Exact final statement

The top `BDRS.GlobalArc.original_two_row_converges` quantifies over
every finite nonempty column type, strictly positive original matrix
`K : Fin 2 → J → ℝ`, positive prescribed row and column marginals
of equal total, and every strictly positive original auxiliary start v.
It constructs positive row factors a and column factors b such that
the matrix component of the SAME original `bdrsStep` iteration tends
to `a_i*K_ij*b_j`. That limit has BOTH ORIGINAL prescribed marginals.

There is no balance, symmetry, contrast, support-count, scalar-convergence,
velocity, forcing-decay, energy-budget, local-basin or periodicity premise.
Repeated and constant ratio classes, one column, nonunit common target
total and aperiodic histories are included. A uniform convergence rate
is not claimed. The separate earlier theorem for at most two columns
is not obtained by transposing this algorithm.

The exact source is
[OriginalTwoRowConvergence.lean](../../../lean/2xn/global_arc_reflection/OriginalTwoRowConvergence.lean).
The canonical full driver is
[check_chord_lean.sh](../../../code/2xn/global_arc_reflection/check_chord_lean.sh).

## Why the source proves this theorem

The mathematical source is the final eight-section
[chord convergence proof](CHORD_ENERGY_GLOBAL_CONVERGENCE.md), SHA `5b53d553`.
The complete before-use [formal route](CHORD_FORMAL_ROUTE.md), SHA `ec910e58`,
specifies the same physical curve, inverse range, finite work identities
and original reconstruction. Both received full independent mathematical
reviews before specialized implementation.

| New source | Semantic role |
| --- | --- |
| `ChordTP2Algebra` | Finite coefficient matrices and a single shared Hankel Gram give the exact cross-moment determinant. The mass-one Schur identity gives the actual covariance minor. |
| `ChordTP2Moments` | Four strictly positive affine denominators define the SAME unnormalized finite weight. Its positive Hankel Gram proves TP2 of the actual endpoint covariance and normalized Pearson kernel, including repeated parameters/support and two-class degeneracy. |
| `ChordCurve` | Coordinatewise actual centered log columns have the derived unit tangent. Its finite inner product equals the SAME Pearson kernel; attained endpoint differences prove curve injectivity. Global actual lag/kernel and diagonal/kernel bounds are inherited without an output-between-inputs restriction. |
| `ChordFiniteCalculus` | The finite projection and half weighted squared chord have exact derivatives, FTC representation, positivity and equality guards. No abstract vector-integration assumption replaces the actual curve. |
| `ChordKernelWork` | BOTH TP2 orderings transport the actual kernel-weighted lag slope. Actual correlation order and reflection length compare the full finite projections, including inward outputs beyond the matched input. |
| `ChordPotential` | The NEW force is the tangent projection of the chord from the current output to its actual inverse-diagonal point. Its integral is positive away from the derived fixed point and matches the NEW chord kinetic exactly in the output derivative. |
| `ChordTurnPayments` | Actual inverse order pays outgoing chord kinetic at turns and from rest, strictly off the fixed pair, in both directions. |
| `ChordSpeedDescent` | Exact signed speed derivative, strict loss on every nonturn, and finite IVT threshold/baseline comparison handle both incoming velocity signs. No same-map reciprocal symmetry is assumed. |
| `ChordGlobalDescent` | An exhaustive split into positive, zero and negative incoming velocity proves strict actual pair-energy descent for every nonfixed pair. |
| `ChordContinuity` | The actual matched reflection is jointly continuous. The energy and pair map are continuous on the CORRECT ambient space `J × J`, with J the actual open inverse range. The existing generic compact-descent theorem is applied on this subtype. |
| `ChordPhysicalAbsorber` | The literal positive scalar map sends outputs strictly into the elementary row interval. Its continuous image of the positive compact square yields an actual compact arc subset of J. The finite prefix and whole-history convergence are derived. |
| `ChordScalarConvergence` | The positive limiting raw scalar is derived from the existing fixed endpoint state, not assumed or numerically computed. Literal chart inversion transfers the arc limit to raw scalar convergence. Finite extrema and exact mass-scaling cover every nonconstant kernel; the constant-map branch includes one column. |
| `OriginalTwoRowConvergence` | The deterministic scalar history from `original_scalar_spec` is the SAME original K/r/c/v history. Its newly proved positive limit feeds the existing actual-history original transfer, producing positive factors and BOTH original margins. |

The determinant implementation uses the equivalent four-denominator
Hankel factorization instead of a separate Cauchy--Binet development.
The physical uniform rate in the work comparison is the proved coarser
`correlationRate=(AD-BC)/(AD+BC)<1`; no sharp-rate equality is advertised.
Both choices preserve all conclusions of the written global proof.

## Domain, prefix and energy safeguards

J is the actual diagonal's open order-convex range. The chosen total
inverse is used only on J, where its inverse identities and continuity
are proved. Global continuity of that inverse or potential outside J
is neither true in general nor assumed here. `ChordPair` is the product
of two J subtypes, so the compact-descent API has genuine global
continuity on its stated ambient space.

Every positive raw scalar output lies strictly between
`rho/(low+width)` and `rho/low`. The continuous map on the corresponding
closed positive square has a compact image inside the true inverse
range. The arc history shifted by four scalar indices lies in this
compact image. The final top removes that finite shift by the standard
at-top shift identity; no eventual-image hypothesis remains.

The new potential and kinetic BOTH change from the old implicit arc
energy: the force is a projected column-log CHORD, and kinetic is the
finite weighted squared CHORD. The old inverse-displacement force and
quadratic arc kinetic are not substituted into the matching derivative.
The separately certified inward increase for that OLD energy remains
valid and is consistent with every new theorem.

Original column-mass normalization cancels from the scalar quotient.
The original cumulative recurrence and arbitrary start are retained;
only its projective scalar history is used in the limit proof. No
literal auxiliary scalar limit is assumed. The final existing original
transfer retains the original common marginal total and derives both
prescribed marginals of the SAME positive scaling.

## Verification gates

All thirteen new bodies and all twenty named tops have passed incremental
Lean compilation with the three standard axioms. The complete unchanged
canonical 72-module replay passed in a fresh private directory with an
empty project olean cache at
`2026-11-16T22:57:38.713283–23:02:18.212654 UTC`, actual exit0.
All 85 main/copied hashes, 72 ordered zero exits/nonempty objects,
224 allowed standard-axiom subset reports and all twenty named tops
with exactly the standard three axioms passed. Its completion record is
[AGENT3_CHORD_LEAN_REBUILD.json](../../../results/2xn/global_arc_reflection/AGENT3_CHORD_LEAN_REBUILD.json).
Independent complete thirteen-body/frozen-source reviews also pass:
Agent2 at `22:59:24 UTC` and Agent4 at `22:59:02 UTC`, with all 85 pins,
72 modules/102 edges and 59 unchanged inherited sources checked.
Their [Agent2 audit](../../../results/2xn/global_arc_reflection/AGENT2_CHORD_LEAN_AUDIT.md)
and [Agent4 audit](../../../results/2xn/global_arc_reflection/AGENT4_CHORD_LEAN_AUDIT.md)
are separately authored. The coordinator's complete thirteen-body
[source and semantic gate](../../../results/2xn/global_arc_reflection/ROOT_CHORD_LEAN_SOURCE_CHECK.json)
passed at `23:00:22.721604 UTC`. The coordinator independently rebuilt
the full unchanged canonical closure from an empty private project cache
at `2026-11-16T22:58:34.190677–23:03:15.733526 UTC`:
[ROOT_CHORD_LEAN_REBUILD.json](../../../results/2xn/global_arc_reflection/ROOT_CHORD_LEAN_REBUILD.json).
All 85 main/copied pins, 72 ordered zero compiler exits/nonempty objects,
224 allowed axiom reports and all twenty exact standard-three tops
passed independently. All mathematical, semantic, frozen-source and
independent canonical build gates for the stated unrestricted two-row
theorem are closed.

The finite source/binding packet
[CHORD_SOURCE_MANIFEST.json](../../../results/2xn/global_arc_reflection/CHORD_SOURCE_MANIFEST.json),
SHA `6eee8984`, is separately frozen. Agent2's one declared exact
calibration and the parent's one independent replay check the universal
coefficient identities, actual matching/target normalization and both
kernel-weighted derivative directions, including inward outputs, plus
literal original updates. They evaluate no new energy, root, quadrature
or periodic search. These finite controls do not replace the universal
Lean proofs and were not duplicated by Agent3.

No solver verdict, maximal period, numerical counterexample, runtime
mutation or README edit is asserted by this verification file. The
separate analytic extension to general ordinary-rank-two matrices and
unrestricted rank-three convergence remain outside this specialized
Lean closure.
