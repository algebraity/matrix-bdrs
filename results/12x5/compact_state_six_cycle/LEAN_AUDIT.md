# A positive twelve-by-five BDRS counterexample: complete Lean verification

Agent3, **2026-11-16 09:17:21 UTC**. The complete 31-module canonical source replay exited zero. Final top object: **2026-11-16 09:14:32.938607 UTC**. The unconditional theorem is [twelve_by_five_counterexample](../../../lean/12x5/compact_state_six_cycle/CompactFiveCounterexample.lean), in namespace `BDRS.CompactFive`.

It proves the existence of a positive 12×5 actual ORIGINAL input M and positive original auxiliary start v with the explicit fixed positive probability row marginals r and uniform column marginals c_j=1/5. The matrix sequence produced by the original `bdrsStep` has six pairwise distinct phases from its FIRST update onward, is six-periodic there, has least positive tail period six, and does not converge. Both marginal totals are formally one. No abstract periodic state, unproved reachability condition, interval root, probability approximation, contraction estimate or numerical rank assumption remains as a theorem premise.

This is a counterexample with FIVE columns. The proof imposes no permutation-generated profile assumption and does not assert that every five-column input fails. Four-column universal convergence, the minimum failing row count and the overall smallest failing shape are not decided by this theorem.

## Which exact model is proved

The theorem uses the fixed rational kernel K and rational row marginals from the separate compact physical model [a9829ab0](../../../results/12x5/compact_state_six_cycle/interval_certificate.json). Its literal construction is the cyclic 24-variable one-step [shooting packet00013dac](../../../results/12x5/compact_state_six_cycle/shooting_packet.json), with six rational positive phase centers and their last coordinates one. The actual M and start v depend on the real root proved below; **they are not asserted rational**. They are not replaced by the forty-digit centers.

The original uniform5b62680 and weightedb92fa32d models have different fixed physical data. They retain their separate interval/analytic status; no root is identified with either. The analytic identity between this shooting root and the same-physical-model eight-statea982 root is separately proved in [ROOT_IDENTITY.md](../../../proofs/12x5/compact_state_six_cycle/ROOT_IDENTITY.md), but is not a conclusion of this Lean top. Shared K/r alone is not used to infer equality of roots. The analytic stability/openness certificate is also separate.

## Exact data and probability enclosures

[CompactFiveData](../../../lean/12x5/compact_state_six_cycle/CompactFiveData.lean) defines the positive integer row numerators/common denominators of K, rational probability masses r, six rational direction centers, and positive integer-scaled center inputs. It defines the ACTUAL normalized row probabilities P, actual column probabilities W, and calibration A from these real quantities. The generator reads the frozen [small-integer rounding packetfe1e9013](../../../results/12x5/compact_state_six_cycle/AGENT4_ROUNDING512_PACKET.json) and [dyadic center packet64625b66](../../../results/12x5/compact_state_six_cycle/AGENT4_DYADIC_CENTER_PACKET.json).

[CompactFiveIntegerChecks](../../../lean/12x5/compact_state_six_cycle/CompactFiveIntegerChecks.lean) proves all finite positivity, row-mass sums, center-input cross identities, numerator products and sums,512-bit posterior rounding, coarse64-bit P/W bounds, calibration inequalities and all 15 phase gaps. The finite facts use `decide +kernel`, with unbounded exact integer arithmetic. No native oracle is used. [CompactFiveSelectorCheck](../../../lean/12x5/compact_state_six_cycle/CompactFiveSelectorCheck.lean) proves the integer center Jacobian is precisely the selector-based expression used by the derivative theorem.

[CompactFiveProbabilities](../../../lean/12x5/compact_state_six_cycle/CompactFiveProbabilities.lean) proves P=K_ij z_j/(Kz)_i exactly, the positive probability sums for P and W, the actual center-input recurrence and calibration prefactor identity. [CompactFiveRounding](../../../lean/12x5/compact_state_six_cycle/CompactFiveRounding.lean) transfers the small integer inequalities to these actual real probabilities. It derives P/W errors at most2^-48 and |A−1|≤10^-38, with0<A≤2. Column-mass H bounds come from512-bit row enclosures and the EXACT rational row masses; no huge approximate gradient is treated as exact.

## Complete Newton root existence

The generic [shooting modules](../../../lean/general/periodic_state_multiple_shooting/ShootingRoot.lean) define, for every equation, the exact normalized residual

`F=A*(G_anchor/G_j)−u_next`,

where `D_i=sum_l P_il*u_current,l²/u_previous,l` and `G_j=sum_i W_ij/D_i`. Fixed coordinates are represented by the constant one, and the same selector may occur in multiple places. Every denominator is proved positive on the whole cube. The exact directional derivatives are obtained by finite sums and quotient rules. The complete formal variation bound is **8000r per Jacobian ENTRY** for r≤1/100. The stronger analytic 400r estimate remains separate; it is not needed by this formal proof.

A selector-generic approximation lemma bounds the entrywise center error by 4delta+288eps for twelve rows and five columns, using delta=10^-38 and eps=2^-48. The integer center identity is divided by(2^64)^2, and the defect integer identity by(2^64)^3. [CompactFiveCenterBounds](../../../lean/12x5/compact_state_six_cycle/CompactFiveCenterBounds.lean) thereby proves all center comparisons and the exact finite preconditioner/defect bounds.

The arbitrary finite-dimensional [Newton theorem](../../../proofs/general/finite_newton/PROOF.md) derives nonsingularity of C from its small center defect; it does not assume a numerical or supplied exact inverse. Segment differentiation and the mean-value inequality prove contraction of the preconditioned RESIDUAL map on the complete closed cube. The self-map bound and Banach fixed point then give an actual F=0 root.

[CompactFiveRoot](../../../lean/12x5/compact_state_six_cycle/CompactFiveRoot.lean) supplies every probability, derivative and finite arithmetic premise. Its exact constants are N=128, S=10^-6, r=10^-20, entrywise center error10^-10, calibration error10^-38 and preconditioned displacement bound10^-30. It retains the full24-coordinate factor on the ENTRYWISE center error. Its formal contraction bound is

`63828137/48828125000000 < 1/2`.

This fraction is deliberately coarser than the separately reported analytic row-error fraction. The formal existence statement returns a root in the radius10^-20 cube. No separately stronger root-distance or uniqueness assertion is silently included. This Newton contraction does not assert attraction of the BDRS dynamical orbit.

## Actual original algorithm and exact period

[CompactFivePhysical](../../../lean/12x5/compact_state_six_cycle/CompactFivePhysical.lean) constructs phase vectors x_t=center_t*u_t and proves their exact actual row denominators, column gradients and normalized Sinkhorn outputs equal the probability-normalized residual expressions. Therefore F=0 gives ALL SIX actual normalized phase equations, including the fixed last coordinate. The all 15 finite gap inequalities imply the direction vectors remain pairwise distinct throughout the complete control cube.

[CompactFiveCounterexample](../../../lean/12x5/compact_state_six_cycle/CompactFiveCounterexample.lean) proves by induction that the CURRENT-FIRST positive state map visits `(x_t,x_(t−1))` and returns after six steps. It uses explicit finite modulo indexing, not an assumed permutation of columns. The fully proved [general realization theorem](../../../proofs/general/projective_cycle_realization/VERIFICATION.md) then starts the ORIGINAL algorithm at

`M_ij=K_ij*x_0,j`, `v_j=x_0,j/x_5,j`.

It proves the original matrix at every update, transfers the cyclically shifted current-phase distinctions to the actual matrix phases, and gives least tail period six and nonconvergence. Literal periodicity of the auxiliary scalar or the time-zero M is not asserted.

The current top does not explicitly include rankK=5, pairwise nonproportional input rows, a root identity, stability, nonlinear actual-input openness, rational M/v, or lifted larger shapes. Their separately checked or analytic records are preserved; none is needed for the unconditional twelve-by-five counterexample.

## Replay, metadata and trusted scope

```sh
bash code/12x5/compact_state_six_cycle/check_lean.sh
```

[Manifest](../../../results/12x5/compact_state_six_cycle/LEAN_SOURCE_MANIFEST.json): 31 local Lean modules, 38 pinned mathematical source, driver, generator and data files; SHA256 `d0a30016b257e6b33629774afbe95e4a8bf16dde804364d13ed85f15e5b33ed6`. All those sources/packets are frozen. [UTC events](../../../results/12x5/compact_state_six_cycle/LEAN_EVENTS.json) record the formalization start 08:36:50 UTC, canonical replay and object times. Scratch logs/objects remain under `.work`. The proof/generic sources and all actual original definitions are in this full closure; three inherited projective/dynamics files and the previously frozen generic realization sources were not changed.

Lean4.35.0 commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`; mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. Every printed final theorem has only `propext`, `Classical.choice` and `Quot.sound`. No sorry/custom axiom/native_decide, interval library, external solver or floating-point premise enters the top theorem. Twenty-four existential real controls are used; there is no SMT solver or assertion count. The dyadic512/64 denominators are exact certificate integers. One single-thread compiler pipeline was used. Independent full semantic/data audits from Agents2/4 and the parent's fresh rebuild are separate records; their final frozen-manifest results are appended when complete.


Agent2 independently matched all 38 frozen hashes and reread the final concrete root, calibration and original-period bridge at **2026-11-16 09:16:10.729855–09:16:10.739537 UTC**; full semantic/literal audit passed in [AGENT2_LEAN_AUDIT.md](../../../results/12x5/compact_state_six_cycle/AGENT2_LEAN_AUDIT.md). Recorded by Agent3 at 2026-11-16 09:18:36 UTC. The parent's fresh isolated rebuild is running separately; mathematical sources and the manifest are unchanged.


Independent fresh root rebuild **PASS**, 2026-11-16T09:16:10.436931+00:00–2026-11-16T09:18:43.670098+00:00. All 38 frozen source/code/data hashes matched; an empty isolated cache rebuilt the full 31-module closure and the unconditional top with only standard axioms. [ROOT_REBUILD.json](../../../results/12x5/compact_state_six_cycle/ROOT_REBUILD.json) records this independent replay. Recorded by Agent3 at 2026-11-16 09:22:00 UTC. The mathematical sources and frozen manifest are unchanged.
