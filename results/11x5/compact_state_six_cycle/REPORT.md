# Fully verified compact 11-by-five counterexample

Root, **2026-11-16T12:14:59.233337+00:00**. This model has a complete unconditional Lean theorem and an independent empty-cache rebuild. It gives a positive actual 11×5 input/start, fixed positive rational probability row marginals, uniform c=1/5, six distinct actual matrix-tail phases, least positive tail period six and nonconvergence. Actual input/start depend on the proved real root and are not asserted rational.

The theorem is `BDRS.CompactElevenFive.eleven_by_five_counterexample` in [CompactElevenFiveCounterexample.lean](../../../lean/11x5/compact_state_six_cycle/CompactElevenFiveCounterexample.lean). Exact root, calibration, derivative and valid-initialization premises are discharged. Its only axioms are `propext`, `Classical.choice` and `Quot.sound`.

| Formulation | Frozen packet |
| --- | --- |
| Eight current/previous coordinates | [State certificate](interval_certificate.json), SHA256 `d526cc6db491d2d60e10ababfac996b61a86bedd3d18dee1b3a4a38a6ec50318` |
| Twenty-four one-step phase multipliers | [Shooting packet](shooting_packet.json), SHA256 `f2dc87fe7c68e67464389e2d5c0cc44f6fd4258836c3dc6d7035dd96520dcf57` |

The [complete proof](../../../proofs/11x5/compact_state_six_cycle/PROOF.md), [model identity](../../../proofs/11x5/compact_state_six_cycle/MODEL_IDENTITY.md) and [root identity](../../../proofs/11x5/compact_state_six_cycle/ROOT_IDENTITY.md) bind these compact formulations through exact K/r/c equality and uniqueness-cube inclusion. Neither is identified with the original uniform/weighted packets or older models. K/r are separately rounded to forty significant digits and exactly normalized.

The exact norm-64 shooting audit verifies all 660 posterior entries,24 center ratios,576-entry Jacobian/defect tables,512-bit calibration and all15 phase gaps. At radius10^-20, the full24-coordinate entry bound gives κ=56328131/48828125000000<1/2 and displacement<2×10^-30. Separate250-digit state replays are not premises of the Lean theorem. Peers independently audited all23 definitions/3,370 integer literals and every frozen source hash.

The [base manifest](LEAN_SOURCE_MANIFEST.json), SHA256 `365554b9ddfe991715feb9f46b7b98198f3ec73010abd622f4a3cf33f1d353fe`, pins31 Lean modules and38 source/code/data files. [Root's cold rebuild](ROOT_REBUILD.json) passed **2026-11-16T11:29:19.528055+00:00–2026-11-16T11:32:01.803851+00:00**, matching every hash in an initially empty private cache.

The original stdout filename was also used by an independent Agent3 run. Separate caches, process exits and pinned hashes establish each rebuild; the shared file cannot attribute individual lines. [Root's private-cache import audit](ROOT_IMPORT_AUDIT.json) additionally rechecks all31 private objects and records the exact theorem/axioms under a unique log filename. Frozen mathematics is unchanged.

| Separate formal extension | Scope | Root verification |
| --- | --- | --- |
| [Same-root structure](LEAN_STRUCTURE_SOURCE_MANIFEST.json) | Rank5 and all11 actual input row directions pairwise nonproportional | [2026-11-16T11:32:10.682438+00:00](ROOT_STRUCTURE_REBUILD.json) |
| [Larger row counts](LEAN_LIFTS_SOURCE_MANIFEST.json) | Every m≥11 at uniform five column masses, positive valid start and least-six nonconvergence; rows may repeat | [2026-11-16T11:33:23.678304+00:00](ROOT_LIFTS_REBUILD.json) |
| [Ambient shapes](LEAN_AMBIENT_LIFTS_SOURCE_MANIFEST.json) | Every m≥11,n≥5 with suitable positive probability marginals and least-six failure; row/column copies may repeat | [2026-11-16T11:33:32.351613+00:00](ROOT_AMBIENT_REBUILD.json) |

Each optional check compiles all additional modules over byte-verified fresh root dependencies:2/19 new modules over the31-module base, then3 over the50-module lift chain. This is complete dependency coverage, not a separate cold run of each whole driver. These structural conclusions are outside the frozen base top.

Exact fixed-matrix audits give rank5, all55 row pairs nonproportional and cross-ratio<2^151, preserved by positive input column recentering. No stability, actual-input openness, attraction, uniform-row example, arbitrary target marginals or universal minimum is inferred.

State generation **2026-11-16T11:25:34.125880+00:00–2026-11-16T11:25:34.558876+00:00**, mpmath1.4.1 at250 directed digits. Shooting export **2026-11-16T11:25:34.791147+00:00–2026-11-16T11:25:35.489669+00:00**. Exact proof arithmetic is unbounded integers/rationals and Lean4.35. No SMT solver/assertion count; root dimensions are eight and twenty-four. Raw guidance remains under ignored `.work`.
