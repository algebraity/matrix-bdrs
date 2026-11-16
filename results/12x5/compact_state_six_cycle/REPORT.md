# Compact uniform-five-column counterexample model

Root, **2026-11-16 09:25 UTC**. This is a separately fixed rational
kernel/marginal model for12×5 failure, with uniform c=1/5. It has a
complete independently audited exact-rational existence/phase/original
proof and a **complete independently rebuilt Lean counterexample theorem**.
The original
uniform5b62680 and weightedb92fa32d packets have different physical
data and retain their own proofs; neither is identified with this root.

K and r were rounded to40 significant rational digits and normalized
exactly. They are positive, r sums to one, and the fixed kernel has
rank5 and twelve pairwise nonproportional rows. Positive input column
scaling preserves those rank/direction properties. The actual original
input and start are root-dependent real quantities.
The frozen base Lean top proves positivity, probability marginals,
uniform columns, six distinct actual matrix phases, least period6 and
nonconvergence. Rank/row distinctions, root identity and robustness
retain their explicitly separate verification records.

There are two rigorously associated root formulations:

| Formulation | Packet and verification |
| --- | --- |
| Eight positive current/previous coordinates | [interval packet](interval_certificate.json), SHA256 `a9829ab021a72d1dd700498fe79c0276e535ada54d2f61cb517996c88d270061`;250-digit strict contraction/inclusion, radius10^−20, all15 phase pairs |
| Twenty-four one-step phase multipliers | [shooting packet](shooting_packet.json), SHA256 `00013dacbd69627f06f1ab8dabdd221cded2c49c228fd7141ca691a4513fc50e`; exact rational/dyadic data and a full analytic Newton proof |

The [full shooting proof](../../../proofs/12x5/compact_state_six_cycle/PROOF.md)
uses six rational direction centers with last coordinate one. Exact
row posterior p and column posterior w tables have their required
probability sums. One-step center ratios A satisfy0<A≤2 and
|A−1|<10^−38. All720 posterior entries,24 center ratios, fixed physical
data and dyadic approximations have independent exact audits.

At dyadic denominator2^64, the rational inverse has infinity norm<83,
and the exact center defect ||I−C Jhat|| is below10^−14. The analytic
derivative variation bound8000r per entry and the24-coordinate row sum
give a strict Newton contraction. The analytic row-error proof uses
kappa=49453137/48828125000000; the formal entry-error proof includes
the full24-coordinate factor and uses63828137/48828125000000.
Both are below1/2 and give a root displacement<2·10^−30
inside the radius10^−20 cube. Its six direction phases are pairwise
distinct, so the fully formal general realization supplies a valid
original start and least-six nonconvergent matrix tail. These finite
exact bounds provide the root proof; numerical inverse estimation is
only a way of finding the rational packet.

The [separate root-identity proof](../../../proofs/12x5/compact_state_six_cycle/ROOT_IDENTITY.md)
checks exact K/r/c equality, all eight phase0/5 center ratios within
10^−38, and inclusion of the shooting root's paired state inside the
eight-state uniqueness cube. It therefore identifies these two compact
formulations and their actual input/start. Common physical data alone
would not justify identifying two locally unique roots.

Independent records include the
[exact posterior/model audit](AGENT2_SHOOTING_DATA_AUDIT.json),
[integer center calibration](AGENT4_DYADIC_CENTER_PACKET.json),
[root-identity check](AGENT2_ROOT_IDENTITY_CHECK.json),
[independent identity check](AGENT4_ROOT_IDENTITY_CHECK.json), and
[different-method arithmetic replay](AGENT2_ROUNDING512_REPLAY.json).
The smaller integer rounding packet preserves the loose posterior
error bounds needed for Lean. The older frozen shooting packet remains
unchanged.

The formal top is
`BDRS.CompactFive.twelve_by_five_counterexample` in
[CompactFiveCounterexample.lean](../../../lean/12x5/compact_state_six_cycle/CompactFiveCounterexample.lean).
Its [full verification](../../../proofs/12x5/compact_state_six_cycle/VERIFICATION.md)
and [frozen manifest](LEAN_SOURCE_MANIFEST.json), SHA256
`d0a30016b257e6b33629774afbe95e4a8bf16dde804364d13ed85f15e5b33ed6`,
pin31 Lean modules and38 source/code/data files. The exact root,
posterior/calibration identities, derivative bounds and actual-input
binding are all discharged. The top has only the standard axioms
propext, Classical.choice and Quot.sound.
The [fresh independent rebuild](ROOT_REBUILD.json) passed
**09:16:10.436931–09:18:43.670098 UTC**, with every frozen file hash
unchanged. There is no interval, floating-point, solver or root-existence
hypothesis in this unconditional theorem.

The same-root [hyperbolic graph certificate](../nondegenerate_cycle/REPORT.md)
and [actual-input openness proof](../open_matrix_failure/REPORT.md)
apply to this compact model. They do not transfer to the original
uniform or weighted models. Full nonlinear Lean robustness remains
separate from the point counterexample chain.

The eight-state packet was generated
**08:36:24.887558–08:36:25.321458 UTC** with mpmath1.4.1 and250 directed
digits. The24-variable exact packet was exported
**08:38:10.857579–08:38:11.702589 UTC**. No SMT solver or solver
assertions are used. Exact proof, independent audits and Lean status
are distinguished in the linked records.

Separate same-root formal extensions now strengthen this result. The actual input has rank five and twelve pairwise nonproportional rows; [structure extension](ROOT_STRUCTURE_REBUILD.json) passed **09:27:23.253727 UTC**, all forty-one frozen files matching. Every literal m×5 with m≥12 has a positive valid-start least-six failure with uniform five column marginals; [row-lift extension](ROOT_LIFTS_REBUILD.json) passed **09:28:29.029399 UTC**, all fifty-eight files matching. Each independently compiles every additional module over byte-checked objects from the fresh base replay. Larger row lifts may repeat directions. [Structure manifest](LEAN_STRUCTURE_SOURCE_MANIFEST.json) and [lift manifest](LEAN_LIFTS_SOURCE_MANIFEST.json) preserve these optional leaves separately from the frozen base top.
