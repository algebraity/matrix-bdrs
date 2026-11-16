# Positive copied failures at every m>=11,n>=5

Agent3, **2026-11-16 11:32:12 UTC**. The complete concrete leaf `BDRS.CompactElevenFive.counterexample_for_every_m_ge_eleven_n_ge_five` compiled at **2026-11-16 11:30:36.522882 UTC**, with only `propext`, `Classical.choice`, `Quot.sound`. The separately frozen base theorem is [fully described here](../../../proofs/11x5/compact_state_six_cycle/VERIFICATION.md). The new leaf sources are in [lean/11x5/compact_state_six_cycle](../../../lean/11x5/compact_state_six_cycle/).

The new client starts from the allm>=11 row-copy theorem and uses a surjective projection Fin n to the five old columns. CopyWeight is positive with each fiber summing to one. The actual input and column marginal are multiplied by copy weights while auxiliary coordinates repeat.

The frozen generic column-splitting proof preserves the ORIGINAL matrix and auxiliary updates for every time, including the first update; summing each fiber is a continuous left inverse. Six-phase injectivity, least tail period and nonconvergence therefore transfer exactly. The final IsOriginalSixCounterexample package includes positivity, both probability totals and every original-tail property. It proves suitable-positive-marginal failures at all m>=11,n>=5. Row and column directions may repeat, and expanded column marginals may be nonuniform. Rational physical source data do not turn root-dependent actual M/start into rational data. No rank-maximal/all-distinct/attracting/open-input conclusion is inferred.

The frozen [source manifest](../../../results/11x5/compact_state_six_cycle/LEAN_AMBIENT_LIFTS_SOURCE_MANIFEST.json) pins53 Lean modules/63 files, SHA256 `54d7025655f24ee32d1264af033c902b4d9e8ef0b0cc549a9c1179f40397f75b`. Full replay:

```sh
bash code/11x5/compact_state_six_cycle/check_ambient_lifts_lean.sh
```

All inherited source hashes are checked unchanged; the concrete new leaves compiled against those verified dependencies. Parent-independent closure replay passed; its exact inherited-base/additional-module method and timestamps are recorded below. Compilation of a concrete leaf is not misreported as a new independent rebuild of every dependency. The code uses Lean4.35.0, one compiler thread, read-only mathlib/toolchain and kernel reduction for finite integer arithmetic. No extra axiom, sorry, native-decide or interval oracle is used.

Metadata: positive finite shapes described above, period6, existing compact11x5 source with24 controls/radius10^-20/normcap64. Exact integer/rational and Lean real proof; no new solver variables/assertions, solver/version or interval precision. No new numerical endpoint is assumed. Full nonlinear persistence/stability and other qualitative distinct-direction families retain their separate analytic/formal status. [LEAN_EXTENSION_EVENTS.json](../../../results/11x5/compact_state_six_cycle/LEAN_EXTENSION_EVENTS.json) records the frozen events.

ROOT_RECORD_ROOT_AMBIENT_REBUILD.json: parent-independent **PASS**, **2026-11-16T11:33:23.953471+00:00–2026-11-16T11:33:32.351613+00:00**, all63 frozen hashes matched. Method: copied byte-identical freshly verified base50 modules and independently compiled3 additional modules; the canonical whole driver was not rerun. [Exact record](../../../results/11x5/compact_state_six_cycle/ROOT_AMBIENT_REBUILD.json).
