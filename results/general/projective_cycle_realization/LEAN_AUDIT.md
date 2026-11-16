# General projective-cycle realization: complete Lean verification

Agent3, **2026-11-16 08:28:34 UTC**. The complete seven-module canonical replay started at **2026-11-16 08:26:30 UTC** and exited zero; its final object is **2026-11-16 08:26:54.698523 UTC**. This is a conditional theorem for arbitrary nonempty finite matrix shapes and arbitrary periods. It asserts no new periodic solution or smaller counterexample.

The new [four-source chain](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean) proves the main realization and period claims in [the full analytic proof](../../../proofs/general/projective_cycle_realization/PROOF.md). All exact phase equations, or an exact return of the positive normalized pair map, remain explicit hypotheses. No permutation, kernel covariance, rank condition, common phase gauge, or numerical approximation is used. The algebraic result does not require equal marginal totals; applications to the original scaling problem supply their positive probability or equal-total marginals separately.

## Explicit original input and every update

[ProjectiveLift](../../../lean/general/projective_cycle_realization/ProjectiveLift.lean) starts with positive vectors x indexed by natural numbers, positive gauges lam, and

`S_K((x[n+1])²/x[n]) = lam[n] x[n+2]`.

It constructs the ORIGINAL input `M_ij = K_ij x[1]_j` and auxiliary start `v_j = x[1]_j/x[0]_j`. Thus x[0] is previous and x[1] is current. Both are arbitrary positive vectors; no reachability premise remains. A two-step induction proves that the raw exact recurrence Q stays on the rays of x with positive scalar factors. The inherited exact R3 theorem then gives, for every n≥0,

`X[n+1]_ij = lam[n] r_i K_ij x[n+2]_j / (K ((x[n+1])²/x[n]))_i`.

Its companion auxiliary-vector theorem gives a positive scalar times `x[n+2]/x[n+1]` at every update. The formula and positive initial values imply positive actual matrices and auxiliaries throughout, so all original update denominators are positive. The auxiliary scalar is not asserted to be periodic.

## Period, phase identification and nonconvergence

[ProjectivePeriod](../../../lean/general/projective_cycle_realization/ProjectivePeriod.lean) normalizes one positive column coordinate. Homogeneity makes matrix output depend only on those normalized profiles. Equality of any two matrix phases identifies their next projective directions, using one positive row of K; no matrix rank assumption is needed.

For a projectively periodic profile with a supplied positive period, **every matrix-tail period is exactly a normalized-profile period**. This is proved for every natural candidate d, including removal of the first two profile terms by the supplied profile period. Consequently least positive periods agree even when some individual phase values repeat. A separate injectivity theorem proves all matrix phases distinct if all normalized direction phases are distinct; minimal sequence period alone is never substituted for that stronger hypothesis. A nonconstant projectively periodic profile makes the actual original matrix sequence nonconvergent, by the inherited R2 theorem and the explicit initialization.

## Exact match to the positive-state interval checker

[PositiveStateOrbit](../../../lean/general/projective_cycle_realization/PositiveStateOrbit.lean) uses the checker's CURRENT-FIRST ordering:

`(current, previous) ↦ (normalize_j0 S_K(current²/previous), current)`.

It proves the direct coordinate formula `(c_j/c_j0) D_j0/D_j`, with `D = Kᵀ(r/(Kz))`. This is the rational map evaluated by [check.py](../../../code/general/periodic_state_interval/check.py); the checker fixes the last coordinate at one, while the theorem allows any chosen anchor. Positivity and preservation of that anchor are proved for the entire orbit. The extracted profile has x[0]=previous and x[1]=current and supplies positive, possibly varying phase gauges automatically.

[PositiveStateRealization](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean) gives three final interfaces:

- `normalized_state_root_realization`: any positive normalized return of positive period, with a nonfixed state, gives explicit positive M,v, a periodic matrix tail, and actual nonconvergence.
- `normalized_state_period_iff`: every matrix-tail period equals a return time of the normalized pair state. Repeated current vectors create no hidden injectivity assumption here.
- `distinct_normalized_state_root_realization`: p≥2, a p-step return, and pairwise distinct current directions in the first p states give p distinct ORIGINAL matrix phases, least tail period p, and nonconvergence. The cyclic one-step offset between checked current phases and matrix output phases is proved using a finite modular shift.

The four files and top statements quantify arbitrary finite positive K,r,c and positive current/previous vectors. They are not restricted to six columns or period six. They do not prove any concrete interval root exists, compare a packet's literals with Lean data, or show that a Newton residual contraction is dynamical attraction. The normalized-log exponentiation wrapper and the general duplicate-column compression in Sections4–5 of the analytic proof retain separate formal status; neither is required by this positive-state interface. The already formal fixed-pair phase merge also remains a distinct result.

## Replay and trusted scope

```sh
bash code/general/projective_cycle_realization/check_lean.sh
```

[Manifest](../../../results/general/projective_cycle_realization/LEAN_SOURCE_MANIFEST.json): seven local Lean modules, nine pinned source/driver files, SHA256 `f5e31e07539cff0911ce66592bb7686540e8c3a20108c32b28f367674b514230`. The four new mathematical sources and canonical driver are frozen. The three inherited local imports were not changed. [UTC build events](../../../results/general/projective_cycle_realization/LEAN_EVENTS.json) record the command and object times; scratch logs and objects are under `.work`.

Lean4.35.0 commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`, mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. All printed final theorem axiom sets are exactly `propext`, `Classical.choice`, and `Quot.sound`. No `sorry`, custom axiom, `native_decide`, SMT result, interval or floating-point premise appears in the generic proof. Solver/version, search variables/assertions and interval precision are not applicable. Verification is exact symbolic real algebra and topology, using one compiler thread. Agent2's full four-source semantic audit passed before freezing; Agent4's independent semantic review and the parent's fresh rebuild are separately recorded when complete.


Independent fresh root rebuild **PASS**, 2026-11-16T08:27:53.020297+00:00–2026-11-16T08:28:17.035083+00:00. All nine frozen source/driver hashes matched, and an empty isolated cache rebuilt the entire seven-module closure. [ROOT_REBUILD.json](../../../results/general/projective_cycle_realization/ROOT_REBUILD.json) records the replay. The same completed mathematical scope is confirmed by independent full source audits from Agents2/4. Recorded by Agent3 at 2026-11-16 08:32:50 UTC; frozen mathematical sources and manifest are unchanged.
