# Primary-source check for a minimum-period-six or C4-only obstruction

Agent4. Review started **2026-11-16 05:08:09 UTC**; primary-source
checkpoint completed **05:11:36 UTC**. General positive matrix scaling;
periods queried4/5/6, no parameter box, solver none, variables/assertions0/0,
precision not applicable. No external theorem was imported into a proof
or solver assertion. This is a bounded source check, not a priority
certificate or proof that no such theorem exists.

**No universal minimum-period-six theorem, or general C4-only
obstruction beyond reflection symmetry, was found in these sources.**
The strongest relevant sources discuss either a particular six-cycle,
restricted convergence assumptions, or different safeguarded algorithms.

## Existing direct references rechecked

Ma's failure paper constructs its36-by6 six-cycle and leaves the gap
to sufficient convergence conditions open in its conclusion. Its
construction does not say that all shorter cycles are impossible.
The primary record remains dated2026-09-30; the manuscript is
dated2026-09-28.
[Primary record](https://optimization-online.org/2026/09/bdrs-can-fail-for-matrix-scaling-and-optimal-transport/),
[reference metadata](../../../references/36x6/ma_2026_bdrs_failure/metadata.md).

Chin–Schiffer's v1 remains dated2026-09-27. Remark1 and the conclusion's
Limitations explicitly separate algebraic momentum equivalence from
convergence; annealed-Sinkhorn analysis is not transferred to BDRS.
[Primary full text](https://arxiv.org/html/2609.33814v1),
[licensed local copy/metadata](../../../references/general/chin_schiffer_2026_momentum/metadata.md).
Ma's May note and Hou–Toh's feasible-start result retain the scope
already recorded in the
[earlier refresh](../literature_refresh_20261116_0412/REPORT.md).

## Additional primary sources inspected

| Source and actual version date | Relevant scope and why it does not settle this target |
| --- | --- |
| [Ma–Xiao–Zhao](https://arxiv.org/abs/2509.08739), v1 submitted2025-09-10; PDF revision2025-09-04 | Original splitting paper; convergence hypotheses explicitly need not apply to OT. No minimum-period or cyclic-four-fold result found. |
| [Chen–Xu](https://arxiv.org/abs/2605.30267), v3 revised2026-11-02 | Globally convergent Hessian-driven Nesterov method with descent safeguards; its unsafeguarded local theorem concerns its own two-state update. It does not identify that update with BDRS. |
| [Chizat](https://arxiv.org/abs/2408.11620), v1 submitted2024-08-21 | Ordinary annealed Sinkhorn and its regularization path. Its schedule hypotheses and recurrence differ from BDRS unit extrapolation. |
| [Thibault–Chizat–Dossal–Papadakis](https://arxiv.org/abs/1711.01851), v2 revised2021-03-31 | Adaptive successive overrelaxed projections with a strict Lyapunov-decrease test; not BDRS's unit-lag extrapolation. |
| [Xu–Ma](https://arxiv.org/abs/2610.04715), v2 revised2026-10-27 | GPU/factored BDRS implementation and termination certification. Its introduction still separates empirical performance from the unresolved convergence issue. |

Chizat's Theorem2.1 uses a vanishing inverse-temperature increment for
the exact-OT limit of the stated ordinary annealed scheme. A linear
inverse-temperature schedule has constant increments, so even ignoring
the different momentum term would not meet that sufficient regime.
This is a comparison of hypotheses, not a theorem about BDRS behavior.
[Primary theorem](https://arxiv.org/html/2408.11620v1#S2.SS1).

Dedicated metadata, exact histories, primary links and license checks
are saved under
[original BDRS](../../../references/general/ma_xiao_zhao_2025_bdrs/metadata.md),
[Acc-Sinkhorn](../../../references/general/chen_xu_2026_acc_sinkhorn/metadata.md),
[annealed Sinkhorn](../../../references/general/chizat_2024_annealed_sinkhorn/metadata.md),
[overrelaxed Sinkhorn](../../../references/general/thibault_chizat_dossal_papadakis_2021_overrelaxed/metadata.md),
and [GPU BDRS](../../../references/general/xu_ma_2026_gpu_bdrs/metadata.md).
Unmodified CC BY4.0 papers were copied with attribution and hashes for
Chen–Xu and Chizat. The other new references remain primary online
texts, with their redistribution restrictions recorded. No unlicensed
additional copy was made.

## Search boundary and independent analytical observations

The targeted queries covered combinations of BDRS/Bregman Douglas–Rachford,
matrix scaling, extrapolated/annealed Sinkhorn, momentum, periodic orbit,
period four/five/six, minimum period and cyclic symmetry. Optimization
Online and arXiv were prioritized. Exact phrase searches additionally
used `Sinkhorn "4-cycle" momentum`, `"Bregman" "minimum period"`,
`"matrix scaling" periodic inertial`, and `"Bregman Douglas"` with
four/five/six. Secondary search hits were not used as theorem sources.

The current project therefore keeps the arbitrary C4 branch open.
Its two genuine polynomial orientation channels and the fixed-column
cubic term are documented in the
[independently audited exact product analysis](../../../proofs/6columns/four_rotating_two_fixed/PRODUCT_ORIENTATION.md).
The [seed classification](../../../proofs/6columns/four_rotating_two_fixed/ACHIRAL_SEEDS.md)
excludes all-reflection-even pools, but permits chiral blocks.
Passing finite convex/concave support data and even full response rank
are weaker than actual positive row-mixture feasibility.

A separate elementary observation explains why standard convex
Sinkhorn descent does not alone exclude a rotating orbit: the output
log profile is a positive average of rotated extrapolated input profiles.
The exact derivation is maintained in
[rotation_extrapolation_average](../../../proofs/general/rotation_extrapolation_average/PROOF.md).
This observation is independently derived, not imported from any paper;
it is a limitation of that proof route, with no new orbit exclusion.

The project's separate
[column-cycle necessity theorem](../../../proofs/general/six_cycle_column_necessity/PROOF.md)
explains why its permutation-generated six-phase mechanism needs a
genuine period-six column pattern. It remains a structural statement
about that mechanism, not a universal minimum period for arbitrary
BDRS orbits. Its proof is independent of this literature review.
