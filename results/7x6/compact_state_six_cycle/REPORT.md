# Fully verified compact seven-by-six counterexample

Root, **2026-11-16T11:11:35.312104+00:00**. This model has a complete unconditional Lean proof and an independent empty-cache rebuild. It supplies a positive actual 7×6 input, a valid positive start, fixed positive rational probability row marginals and uniform column marginals 1/6. Its actual matrix tail, from the first update, has six distinct phases, least positive period six and does not converge. A separately checked formal extension proves rank six and seven pairwise nonproportional actual input rows.

The theorem is `BDRS.CompactSeven.seven_by_six_counterexample` in [CompactSevenCounterexample.lean](../../../lean/7x6/compact_state_six_cycle/CompactSevenCounterexample.lean). Exact root existence, physical calibration identities, derivatives, actual data and every original update are discharged. The only axioms are `propext`, `Classical.choice` and `Quot.sound`; no interval, solver, approximate inverse, supplied trajectory or root-existence premise remains.

| Formulation | Frozen exact packet |
| --- | --- |
| Ten positive current/previous coordinates | [State certificate](interval_certificate.json), SHA256 `151658b1238a094e3912e76965af421492ec3af60e4de2c0503806e88c352bdb` |
| Thirty positive one-step phase multipliers | [Shooting packet](shooting_packet.json), SHA256 `9b5a94102bf6d2ec9a83f900dd0b875ba788ac3838211380079f218d942e29a8` |

K and r are rounded to forty significant digits and exactly normalized. The actual input and start use the proved real root: M=K diag(phase0), v=phase0/phase5. They are not asserted rational. The [full analytic proof](../../../proofs/7x6/compact_state_six_cycle/PROOF.md), [model identity](../../../proofs/7x6/compact_state_six_cycle/MODEL_IDENTITY.md) and [root identity](../../../proofs/7x6/compact_state_six_cycle/ROOT_IDENTITY.md) bind the compact state and shooting formulations by exact physical-data equality and inclusion in the state uniqueness cube. They do not identify this compact model with the different [original deletion model](../remove_row_6_from_compact_eight_six_cycle/REPORT.md), whose certificate begins6c1a3d40.

The exact dyadic inverse has infinity norm 13821269368004983162083/18446744073709551616, below 1024. Independent norm-parameterized audits verify all504 posterior entries,30 center ratios,900-entry Jacobian/defect tables,512-bit calibration enclosures and all fifteen phase gaps. The full thirty-coordinate derivative factor is included: radius10^-20 and the formal entry bounds give contraction constant39765649/9765625000000<1/2. The analytic root displacement is below2×10^-30. The ten-state formulation has separate independent250-digit quotient/posterior checks; they are not premises of the Lean theorem.

The [base manifest](LEAN_SOURCE_MANIFEST.json), SHA256 `39971ae5d710b63168b2df013ae88119f4d73953435041b7c3dad78679d7435f`, pins31 Lean modules and38 source/code/data files. The [fresh independent rebuild](ROOT_REBUILD.json) passed **2026-11-16T11:04:26.430074+00:00–2026-11-16T11:07:21.747017+00:00**, matching all frozen hashes and using no earlier local proof objects. Both peers independently audited all23 definitions/4,021 integer literals and the complete source/hash closure.

| Separate formal extension | Independently checked scope | Root check completed |
| --- | --- | --- |
| [Same-root structure](LEAN_STRUCTURE_SOURCE_MANIFEST.json) | Rank six and all seven actual input rows pairwise nonproportional | [2026-11-16T11:07:37.959817+00:00](ROOT_STRUCTURE_REBUILD.json) |
| [Every larger row count](LEAN_LIFTS_SOURCE_MANIFEST.json) | Every literal m×6, m≥7; uniform six column masses, valid start, least-six nonconvergence; copies may repeat row directions | [2026-11-16T11:08:49.927034+00:00](ROOT_LIFTS_REBUILD.json) |
| [Ambient shapes](LEAN_AMBIENT_LIFTS_SOURCE_MANIFEST.json) | Every m≥7,n≥6 with suitable positive probability marginals and valid start; least-six nonconvergence; row/column copies may repeat directions | [2026-11-16T11:08:58.388689+00:00](ROOT_AMBIENT_REBUILD.json) |

Each extension compiles every additional module over byte-checked objects from the fresh independent root chain: two modules over the31-module base for structure, nineteen over the base for row lifts, and three over the50-module row-lift chain for ambient shapes. All41/58/63 respective frozen file hashes match. This provides complete dependency coverage; another cold run of each entire extension driver is not claimed.

Source rank/row/contrast audits additionally give largest cross-ratio below2^272, preserved by positive input column scaling. This finite arithmetic bound is separate from the frozen base theorem. No stability, actual-input openness, attracting basin, uniform-row example, arbitrary prescribed ambient marginals or universal minimum row count is asserted for this point.

State generation: **10:51:54.101020–10:51:54.629066 UTC**, mpmath1.4.1 at250 directed decimal digits. Shooting export: **10:52:11.418295–10:52:12.006349 UTC**. Exact proof arithmetic uses unbounded integers/rationals and Lean4.35. There is no SMT solver or solver assertion count; the state and shooting systems have ten and thirty real unknowns respectively. Raw guidance stays under ignored `.work`.
