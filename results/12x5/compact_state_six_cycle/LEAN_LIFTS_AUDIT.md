# Positive five-column failures at every row count m≥12

Agent3, **2026-11-16 09:25:33 UTC**. [CompactFiveRowLifts](../../../lean/12x5/compact_state_six_cycle/CompactFiveRowLifts.lean) is complete and compiled with only standard axioms; final object **2026-11-16 09:22:55.146456 UTC**. This is an exact subdivision of the fully formal12×5 point, with uniform column masses1/5. Larger lifted inputs may repeat row directions; they are not newly constructed primitive examples with all rows distinct.

For m≥12 define g:Fin m→Fin12 by g(i)=i for i<12 and g(i)=0 for every extra row. The map is surjective. Copy original row g(i), and split its original prescribed row mass equally among its positive finite fiber: rho_i=r_g(i)/fiberCount(g,g(i)). In particular the extra copies share the old row0 mass. All new entries, row masses and the unchanged original auxiliary start are positive; rho sums to one and the column masses remain uniform probability masses.

The fully proved generic row-coalescence theorem gives the exact original matrix tail as the positive row lift of the base matrix tail, and grouping is a left inverse. Equality of every two lifted tail phases is therefore equivalent to equality of those two base phases. Apply this equivalence to the six-period identity, finite phase injectivity and all positive candidate tail periods. It preserves six distinct actual matrix phases and least tail period six. If the lifted matrix sequence converged, the continuous finite grouping map would make the base sequence converge, contradicting the complete base theorem. This is a proof about valid original starts and the original matrix iteration, not only the reduced recurrence.

The quantified top covers EVERY natural m≥12 at five columns. It leaves ordinary matrix rank, exact row-direction count, rational M/v, stability and nonlinear openness outside its explicit conclusions. No minimum failing shape or arbitrary five-column input behavior is inferred.

Replay:

```sh
bash code/12x5/compact_state_six_cycle/check_lifts_lean.sh
```

[Lift manifest](../../../results/12x5/compact_state_six_cycle/LEAN_LIFTS_SOURCE_MANIFEST.json):50 local Lean modules,58 pinned files, SHA256 `a62111ff66faaf5082379f562bab6af96756f50cc04ee5eaa84b568220d35925`. The source closure includes already formal row grouping and positive subdivision, whose broader imports retain their existing proofs. No frozen base file changed. The new top compiled successfully; Agent3's fresh isolated complete extension replay is running and its completion is separate. Exact symbolic arithmetic/topology, arbitrary m subject to m≥12; no SMT variables/assertions or interval precision applies beyond the fixed base24-variable exact root. One compiler thread; standard propext/Classical.choice/Quot.sound only.


Agent3 complete fresh isolated extension replay **PASS**: 2026-11-16 09:24:29 UTC to final object **2026-11-16 09:28:33.360703 UTC**. All 52 local sources in the union were freshly rebuilt in an empty cache; all 61 pinned union hashes match. This includes every source in both the33-module structure and50-module lift closures. [AGENT3_EXTENSION_REBUILD.json](../../../results/12x5/compact_state_six_cycle/AGENT3_EXTENSION_REBUILD.json) records the full method. Independent full source/literal/hash audits by Agents2/4 also passed for all41/58 files. Parent validation of the additional modules atop independently rebuilt base copies is separate. Recorded 2026-11-16 09:29:54 UTC; frozen source files unchanged.


Independent parent extension checks **PASS**: structure at **2026-11-16 09:27:23.253727 UTC**, all41 pinned hashes and both added modules; row lifts at **2026-11-16 09:28:29.029399 UTC**, all58 hashes and19 added dependency modules. Both used private byte-identical copies of the independently freshly rebuilt31-module base, with source and object hashes checked; the whole canonical driver was not rerun in these incremental checks. [ROOT_STRUCTURE_REBUILD.json](../../../results/12x5/compact_state_six_cycle/ROOT_STRUCTURE_REBUILD.json) and [ROOT_LIFTS_REBUILD.json](../../../results/12x5/compact_state_six_cycle/ROOT_LIFTS_REBUILD.json) state this exact method. Agent3's separate full fresh52-module union replay also passed as recorded above. Recorded 2026-11-16 09:44:27 UTC; all frozen files unchanged.
