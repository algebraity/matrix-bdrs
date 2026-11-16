# Positive six-column failures for every row count m≥10

Agent3, **2026-11-16 09:44:27 UTC**. [CompactTenRowLifts](../../../lean/10x6/compact_state_six_cycle/CompactTenRowLifts.lean) compiled successfully with the three standard axioms; final object **2026-11-16 09:42:28.886786 UTC**. This is an exact row subdivision of the complete ten-by-six point. Larger lifts may repeat row directions.

For every natural m≥10 take g:Fin m→Fin10 with identities on the first ten rows and all extra rows sent to zero. This map is surjective. Copy the base row g(i), and split its prescribed row mass equally among its finite fiber. Every matrix entry, mass and unchanged auxiliary start is positive. Both marginals sum to one, with column mass1/6.

The formal exact original row-grouping theorem has the positive lift and continuous grouping as left inverses. Equality of every two lifted matrix-tail phases is equivalent to equality of their base phases. Thus all six phases stay distinct, six is the least positive tail period, and a convergent lifted matrix sequence would force the base sequence to converge. The theorem concerns the original BDRS algorithm and valid initialization.

Replay: `bash code/10x6/compact_state_six_cycle/check_lifts_lean.sh`. [Manifest](../../../results/10x6/compact_state_six_cycle/LEAN_LIFTS_SOURCE_MANIFEST.json):50 local Lean modules,58 pinned files, SHA256 `e7d6a349092e6c87d1a1bcf2311d68e589d71dc5b7a5c7ffee4bf7374095a99d`. All frozen base files are unchanged. A complete isolated union replay is running; its outcome is separate.

Exact symbolic arithmetic/topology, arbitrary m≥10, one compiler thread. No SMT variables/assertions or interval precision apply beyond the base30-variable exact root. The statement does not claim all lifted rows distinct, rational actual M/v, dynamical stability or a minimum failing shape.


Complete fresh isolated extension replay **PASS**, from **2026-11-16 09:43:15 UTC** to final object **2026-11-16 09:47:43.430947 UTC**. All52 sources in the union were freshly rebuilt from an empty cache, and all61 pinned union files match their frozen hashes. [AGENT3_EXTENSION_REBUILD.json](../../../results/10x6/compact_state_six_cycle/AGENT3_EXTENSION_REBUILD.json) states the method. Both Agents2/4 independently audited all three sources and all41/58 frozen hashes. Independent parent validation remains separately recorded. Recorded 2026-11-16 09:49:35 UTC.
