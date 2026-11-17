# Formal verification of all positive matrices of rank at most two

Agent3, 2026-11-16 UTC. The complete final original-input theorem is
`BDRS.RankTwoArc.original_rank_at_most_two_converges` in
[RankTwoConvergence.lean](../../../lean/general/rank_two_arc_reflection/RankTwoConvergence.lean).
All sixteen new modules compile with only `propext`, `Classical.choice`
and `Quot.sound`. Both independent complete canonical empty-cache
rebuilds and all three complete source/semantic gates have PASSED.
The exact evidence is recorded separately below.

The theorem quantifies over arbitrary finite nonempty row and column
types and the ORIGINAL strictly positive matrix K. Its only substantive
assumptions are `Matrix.rank K ≤ 2`, positivity of the original r,c,v,
and equality of the two original marginal totals. It supplies positive
row and column factors a,b, convergence of the SAME original matrix
iteration from `(K,v)` to `a_i*K_ij*b_j`, and BOTH original prescribed
marginals. Single rows/columns, constant or repeated ratio classes and
nonunit common totals are included. No supplied factorization, scalar
limit, dynamical budget, symmetry, balance or contrast bound is assumed.

## Full mathematical source and implementation route

The complete [analytic theorem](CHORD_GLOBAL_CONVERGENCE.md),
[exact finite binding](CHORD_BINDING_ROUTE.md), and
[before-code formal route](FORMAL_CHORD_ROUTE.md) were read in full by
Agent2, Agent4 and root before implementation. The formal route is
`987867c3e9f19a7d9737ee56f295fec5e2785fd97ea808b360c4199b28c2d8ca`.
The original eighty-five-file unrestricted two-row package remains
byte unchanged; its curve, TP2, reflection and finite chord primitives
are reused, and the diagonal-dependent chord proof is generalized in
new files only.

| Sources under `lean/general/rank_two_arc_reflection` | Exact role |
| --- | --- |
| `RankTwoFactorization` | Derives either a positive rank-one product or an attained positive two-generator factorization from ONLY original positivity and ordinary rank at most two. Normalized rows retain the rank bound by left diagonal multiplication. Every selected 3×3 determinant vanishes by rank, even with repeated selection maps. Finite coordinate extrema yield nonnegative coefficients and actual pure endpoint rows. |
| `MixedRows`, `MixedRowResponse` | Original finite row masses and coefficients define actual U,V,Phi. Positive finite Gram minors prove strict decreasing Phi and strict positive mixed chi. The same lambda moments give its exact derivative and chi bounded by Delta/high. `Rows.toResponse` proves every field of the intermediate response interface. |
| `MixedArcResponse`, `MixedArcSpeed` | Derive the literal mixed diagonal, positive slope, fixed point/restoring signs, true open inverse range and GLOBAL diagonal-times-SAME-kernel bound. Speed derivatives use the actual frozen reflection. No arc-diagonal contraction premise is inserted. |
| `MixedChordKernelWork`, `MixedChordPotential` | Actual TP2 transports both derivative factors. The NEW matching projected-chord force and weighted chord kinetic have the exact common endpoint derivative. This is a different energy from the old implicit arc-displacement energy. |
| `MixedChordTurnPayments`, `MixedChordSpeedDescent`, `MixedChordGlobalDescent` | Prove strict rest/turn payment and both orientations of finite nonturn speed integration, including inward outputs beyond the matched input. The exhaustive result is strict descent for every actual nonfixed pair. |
| `MixedChordCompact` | Energy/map are continuous on the actual inverse-range J×J SUBTYPE. Strict compact descent gives entire, potentially aperiodic history convergence. No zero-safe inverse is assumed globally continuous. |
| `MixedProfile`, `MixedPhysicalMap`, `MixedScalarConvergence` | Literal positive physical column output retains its common scale. The actual Phi-of-weighted-mean map is conjugated to the mixed diagonal and SAME reflection. A positive compact image after a fixed prefix and the positive fixed raw scalar are derived, giving unconditional mixed scalar convergence. |
| `MixedOriginalConvergence` | Extracts the SAME cumulative Q from the original `(K,v)`, retains the actual positive column gauge and original total C, derives its scalar recurrence from two actual profile outputs, and applies `R1_original` to ORIGINAL K,r,c,Q after proving a positive normalized profile limit. |
| `RankTwoConvergence` | Constructs every mixed row/column datum from the rank-derived factors and original masses, or invokes the existing unconditional positive rank-one theorem. The final top discharges all intermediate factor/response/scalar premises. |

`chartOnlyParameters.rho=1` reuses the old low/width chart identities
only. The actual mixed output is always the newly derived Phi/response;
it is never replaced by the pure two-row `rho/m` formula.

The original profile identity is, with positive scales s_n,

    Q_(n+2),j = s_n * cp_j/[d_j*(1+k_j*x_n)].

Its scalar recurrence follows after cancelling the common positive
`s_(n+1)^2/s_n`. Here cp=c/C is used solely for geometry, while the
actual s_n contains C and the original row masses remain unchanged.
The final `R1_original` call uses the original equal-total marginals.
It forces the projective fixed multiplier to one and proves both
original prescribed margins, without an extra assumed U=W identity.

## Frozen source closure and canonical rebuild

[CHORD_LEAN_SOURCE_MANIFEST.json](../../../results/general/rank_two_arc_reflection/CHORD_LEAN_SOURCE_MANIFEST.json)
has SHA
`3254f594d69ad1a3b8f7b23b7048f521597a743af40faac2dade5ba7c0ba1e65`.
It pins 100 files and the exact 89-module dependency order, sixteen new
bodies with 2,062 lines, 133 local import edges and twenty named tops.
Seventy-one inherited modules match the unrestricted two-row freeze;
the two additional preexisting modules are `MatrixBridge` and `RankOne`.
The full prior eighty-five-file freeze also remains unchanged.

The complete canonical driver is
[check_chord_lean.sh](../../../code/general/rank_two_arc_reflection/check_chord_lean.sh).
It runs every custom module in topological order with one Lean thread.
Installed Mathlib dependencies are reused read only; an empty project
cache is required for each independent canonical rebuild.

Agent3's complete private canonical rebuild PASSED at
`2026-11-16T23:33:01.562418–23:38:36.108431 UTC`, owned handle `86250`
consumed with actual exit zero, in
`.work/agent3-rank2-chord-cold-isolated`, logging to
`.work/agent3-rank2-chord-cold.log`. Its final receipt is
[AGENT3_CHORD_LEAN_REBUILD.json](../../../results/general/rank_two_arc_reflection/AGENT3_CHORD_LEAN_REBUILD.json).
All 100 main/copied pins, the exact 89-module order, every zero
compiler exit/nonempty object, all 268 allowed intermediate axiom
reports and all twenty advertised tops exactly the standard three
passed. No old source changed and no cold restart was needed.

Complete Agent2 and Agent4 sixteen-body semantic/hash gates passed at
`23:36:27.326154 UTC` and `23:34:24.883216 UTC`, respectively. Their
`AGENT2_CHORD_LEAN_AUDIT.md` / `AGENT4_CHORD_LEAN_AUDIT.md` and matching
frozen-check JSON records are saved beside the manifest. Both check
all 100 pins, 89 modules, 133 edges, twenty tops and the unchanged prior
eighty-five-file package; the additional inherited rank-one dependencies
were also read. Neither peer launched a compiler or calibration.

Root independently completed the entire 89-module canonical
empty-project-cache rebuild at
`2026-11-16T23:36:08.669771–23:41:45.121810 UTC`; owned handle `21621`
was authoritatively consumed with actual exit zero. Its
[ROOT_CHORD_LEAN_REBUILD.json](../../../results/general/rank_two_arc_reflection/ROOT_CHORD_LEAN_REBUILD.json)
checks all 100 main/copied pins, the exact 89-module order, every zero
exit/nonempty object, all 268 allowed intermediate axiom reports and
all twenty advertised tops exactly the standard three.

Root's full sixteen-body semantic/hash gate, including the two extra
preexisting rank-one dependencies, passed at
`23:41:06.556162 UTC` in
[ROOT_CHORD_LEAN_SOURCE_CHECK.json](../../../results/general/rank_two_arc_reflection/ROOT_CHORD_LEAN_SOURCE_CHECK.json).
The parent-owned
[ROOT_CHORD_FINAL_GATES.json](../../../results/general/rank_two_arc_reflection/ROOT_CHORD_FINAL_GATES.json)
records both consumed independent builds and all three source gates.
All required source, scope and independent canonical build gates are
closed. No additional cold build or numerical calibration is needed.

This theorem covers ordinary rank at most two, including low-rank
parts of 3xn and mx3. Ordinary rank three remains separate research.
It asserts neither a uniform global rate nor convergence of the literal
auxiliary/cumulative scaling representatives. No solver verdict or
README change is part of this verification work.
