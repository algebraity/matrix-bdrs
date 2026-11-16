# Fully verified compact 9-by-five counterexample

Root, **2026-11-16T12:14:59.233337+00:00**. This model has a complete unconditional Lean theorem and an independent empty-cache rebuild. It gives a positive actual 9×5 input/start, fixed positive rational probability row marginals, uniform c=1/5, six distinct actual matrix-tail phases, least positive tail period six and nonconvergence. Actual input/start depend on the proved real root and are not asserted rational.

The theorem is `BDRS.CompactNineFive.nine_by_five_counterexample` in [CompactNineFiveCounterexample.lean](../../../lean/9x5/compact_state_six_cycle/CompactNineFiveCounterexample.lean). Exact root, calibration, derivative and valid-initialization premises are discharged. Its only axioms are `propext`, `Classical.choice` and `Quot.sound`.

| Formulation | Frozen packet |
| --- | --- |
| Eight current/previous coordinates | [State certificate](interval_certificate.json), SHA256 `d90b448ed82c9b6d93fad8dab30a32e331636c7c73359242cf3e92e1e0ea98fb` |
| Twenty-four one-step phase multipliers | [Shooting packet](shooting_packet.json), SHA256 `db5a67ec6d2b0652eeed3d8803ec28677592170bb1de4015ce9e7ed036c30862` |

The [complete proof](../../../proofs/9x5/compact_state_six_cycle/PROOF.md), [model identity](../../../proofs/9x5/compact_state_six_cycle/MODEL_IDENTITY.md) and [root identity](../../../proofs/9x5/compact_state_six_cycle/ROOT_IDENTITY.md) bind these compact formulations through exact K/r/c equality and uniqueness-cube inclusion. Neither is identified with the original uniform/weighted packets or older models. K/r are separately rounded to forty significant digits and exactly normalized.

The exact norm-512 shooting audit verifies all 540 posterior entries,24 center ratios,576-entry Jacobian/defect tables,512-bit calibration and all15 phase gaps. At radius10^-20, the full24-coordinate entry bound gives κ=108828173/48828125000000<1/2 and displacement<2×10^-30. Separate250-digit state replays are not premises of the Lean theorem. Peers independently audited all23 definitions/3,104 integer literals and every frozen source hash.

The [base manifest](LEAN_SOURCE_MANIFEST.json), SHA256 `45fce2921598ec143265831856cf75931faebbe62306c81f90b5951c3f758bf4`, pins31 Lean modules and38 source/code/data files. [Root's cold rebuild](ROOT_REBUILD.json) passed **2026-11-16T12:04:28.810400+00:00–2026-11-16T12:07:01.438248+00:00**, matching every hash in an initially empty private cache.

The cold replay uses a unique root-owned log filename; every theorem and axiom line is attributable to this private run.

| Separate formal extension | Scope | Root verification |
| --- | --- | --- |
| [Same-root structure](LEAN_STRUCTURE_SOURCE_MANIFEST.json) | Rank5 and all9 actual input row directions pairwise nonproportional | [2026-11-16T12:07:09.512371+00:00](ROOT_STRUCTURE_REBUILD.json) |
| [Larger row counts](LEAN_LIFTS_SOURCE_MANIFEST.json) | Every m≥9 at uniform five column masses, positive valid start and least-six nonconvergence; rows may repeat | [2026-11-16T12:08:21.354056+00:00](ROOT_LIFTS_REBUILD.json) |
| [Ambient shapes](LEAN_AMBIENT_LIFTS_SOURCE_MANIFEST.json) | Every m≥9,n≥5 with suitable positive probability marginals and least-six failure; row/column copies may repeat | [2026-11-16T12:08:29.943486+00:00](ROOT_AMBIENT_REBUILD.json) |

Each optional check compiles all additional modules over byte-verified fresh root dependencies:2/19 new modules over the31-module base, then3 over the50-module lift chain. This is complete dependency coverage, not a separate cold run of each whole driver. These structural conclusions are outside the frozen base top.

Exact fixed-matrix audits give rank5, all36 row pairs nonproportional and cross-ratio<2^187, preserved by positive input column recentering. No stability, actual-input openness, attraction, uniform-row example, arbitrary target marginals or universal minimum is inferred.

State generation **2026-11-16T11:59:57.729329+00:00–2026-11-16T11:59:58.161734+00:00**, mpmath1.4.1 at250 directed digits. Shooting export **2026-11-16T11:59:58.395171+00:00–2026-11-16T11:59:58.880547+00:00**. Exact proof arithmetic is unbounded integers/rationals and Lean4.35. No SMT solver/assertion count; root dimensions are eight and twenty-four. Raw guidance remains under ignored `.work`.
