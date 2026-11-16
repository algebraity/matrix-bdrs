# Infinite full-rank family for the hybrid convergence criterion

Root, 2026-11-16 UTC. Complete analytic construction with full [Agent2](AGENT2_AUDIT.md),
[Agent3](AGENT3_AUDIT.md) and [Agent4](AGENT4_AUDIT.md) independent reviews PASS. [Full proof](../../../proofs/3x3/hybrid_column_dominant_family/PROOF.md).

For every real L>=4, take K=[[1,1,1],[L,1,1],[1,L,1]] and
c=(1,1,T)/(T+2), with T>=4L^2(L-2)/(L+1). The reviewed parent
hybrid theorem gives geometric original-matrix convergence from EVERY
positive auxiliary start and EVERY positive probability row marginal.
These inputs have rank3 and unbounded cross-ratio L^2.

At the boundary T=4L^2(L-2)/(L+1) with uniform row marginals,
the new criterion succeeds while both the old combined-overlap and
uniform cross-ratio constants strictly exceed1/3 for EVERY L>=4.
A positive-coefficient degree7 identity certifies the latter strict
inequality over the whole real parameter range.

The [standalone exact checker](../../../code/3x3/hybrid_column_dominant_family/check.py)
checks that polynomial identity and raw finite matrices/marginals.
No solver, orbit query, numerical worker or interval precision is used.
The generic parent criterion is fully formally checked. The separate all-real/all-row-marginal family client is also compiled and peer-audited; its independent root extension evidence is recorded below. The degree-seven comparison with older tests and analytic geometric/uniqueness refinements retain separate scopes.

The final theorem `BDRS.HybridOverlap.ColumnDominant.every_row_marginal_every_original_start_converges` in [ColumnDominantConvergence.lean](../../../lean/3x3/hybrid_column_dominant_family/ColumnDominantConvergence.lean) proves ACTUAL original-matrix convergence for every real L≥4, T≥T0(L), positive probability row marginal and positive original auxiliary start, INCLUDING equality at the threshold. It returns positive limiting factors and both target marginals. The input and marginal functions are literal; no derivative, box, rate, initial-reachability or balanced-scaling premise remains.

The [separate manifest](LEAN_SOURCE_MANIFEST.json), SHAcb21172323a83f1599ac955f25c746b3b71c8390b6a5110531031af0f88819fb, pins21 modules/24 files. [Root's independent extension](ROOT_REBUILD.json) passed **2026-11-16T13:04:32.803313+00:00–2026-11-16T13:04:46.853537+00:00**, all24 frozen hashes matched. It copies exactly18 byte-verified freshly rebuilt generic dependencies (excluding the unused literal-example module), then compiles all three new modules in a private root cache/log. This is complete dependency coverage through the earlier cold generic build plus three new modules, rather than a second root whole21-module cold run. Agent3's separate whole21 empty-cache run passed13:04:27.886334 UTC. Complete final [Agent2](AGENT2_LEAN_AUDIT.md) and [Agent4](AGENT4_LEAN_AUDIT.md) semantic/frozen-source audits pass.

The formal client uses a conservative row-spread certificate L² and bounds the row factor by chi; it does not need a formula for the arbitrary row marginal. Its top does NOT separately state rank, the degree-seven older-test comparison, an explicit matrix geometric rate or uniqueness. Those remain completely reviewed analytic refinements. [Formal verification](../../../lean/3x3/hybrid_column_dominant_family/VERIFICATION.md) records this distinction. Lean4.35, exact real algebra, no SMT/interval/floating-point premise or new numerical worker.
