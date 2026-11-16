# Formal ambient-shape failures for every m≥8,n≥6

Agent3, **2026-11-16 10:29:41 UTC**. `BDRS.CompactEight.counterexample_for_every_m_ge_eight_n_ge_six` in [CompactEightAmbientLifts](../../../lean/8x6/compact_state_six_cycle/CompactEightAmbientLifts.lean) is complete, final initial object **2026-11-16 10:20:21.283219 UTC**, standard three axioms only.

For EVERY natural m≥8 and n≥6 it constructs a positive ORIGINAL m×n input/start and suitable positive probability marginals. The explicit `IsOriginalSixCounterexample` predicate contains strict positivity of all matrix entries, both marginals and the auxiliary start, both marginal totals equal to one, six distinct actual matrix-tail phases, least positive tail period six and nonconvergence of the whole original matrix sequence. There is no new root or supplied trajectory premise. Actual M/start are real root-dependent objects.

The source is the complete m≥8 uniform-six-column row-copy theorem. The n-column projection fixes the first six columns and maps extras to column0. Positive reciprocal fiber-count weights sum exactly to one. The generic column-splitting theorem scales each copied input column and its prescribed mass by the same weight, while copying the auxiliary coordinate. It intertwines EVERY original matrix/auxiliary update. Finite aggregation is a left inverse, so phases remain distinct, least period is preserved and convergence of the lift would force convergence of the base.

This is an ambient copy construction: larger inputs may repeat row and column directions. Expanded column masses are generally nonuniform; all are positive and have total one. The theorem does not assert every input/marginal at these shapes fails, all directions distinct, rational actual M/v, rank/contrast bounds or dynamical stability.

Replay: `bash code/8x6/compact_state_six_cycle/check_ambient_lifts_lean.sh`.

[Manifest](../../../results/8x6/compact_state_six_cycle/LEAN_AMBIENT_LIFTS_SOURCE_MANIFEST.json):53 Lean modules/63 files, SHA256 `1ba8884dc4c7f1b9228a890ee57acb4716cdcfb3b3bba2291d295b9c10236504`. All are frozen.

Agent3 private ambient replay **PASS**, **2026-11-16 10:24:30.331049 UTC–2026-11-16 10:24:32.910389 UTC**:50 verified fresh eight-row lift objects plus two separately verified column-copy objects were copied with exact source/object hashes, then this new leaf was independently compiled. All63 frozen hashes match. Whole53-source canonical driver was not rerun in this incremental check. [AGENT3_AMBIENT_REBUILD.json](../../../results/8x6/compact_state_six_cycle/AGENT3_AMBIENT_REBUILD.json) records the exact method. Peer source/manifest audits passed; parent replay is separately recorded.

No new numerical certificate, SMT solver or interval library is used. All root existence is inherited from the exact point theorem; finite copy identities use exact arithmetic/topology.


Independent parent extension validation **PASS**, **2026-11-16T10:30:10.746272+00:00–2026-11-16T10:30:19.077763+00:00**, all63 pinned hashes matching. It reused50 source/object-checked freshly rebuilt base modules and independently compiled ALL3 additional modules in a private cache. Whole canonical driver was not rerun in this incremental check. [ROOT_AMBIENT_REBUILD.json](../../../results/8x6/compact_state_six_cycle/ROOT_AMBIENT_REBUILD.json) states the exact method. Recorded 2026-11-16 10:49:32 UTC; frozen sources unchanged.
