# Formal all-row-marginal convergence family

Recorded 2026-11-16T13:04:47.654061+00:00. The three new family modules compiled successfully through the final theorem at **2026-11-16T13:02:15.013609+00:00**, with only `propext`, `Classical.choice` and `Quot.sound`. Agent3's canonical21-module empty-cache replay passed from13:03:13.160899 through13:04:27.886334 UTC, exit0 with all24 frozen hashes unchanged; independent root coverage and frozen peer gates are recorded separately when complete.

## Exact statement

`BDRS.HybridOverlap.ColumnDominant.every_row_marginal_every_original_start_converges` covers ALL real parameters

`L>=4, T>=4*L^2*(L-2)/(L+1)`.

For `K=[[1,1,1],[L,1,1],[1,L,1]]` and `c=(1,1,T)/(T+2)`, EVERY positive probability row marginal r and EVERY positive original auxiliary start v give actual original matrix convergence to positive diagonal factors diag(a)Kdiag(b), with row marginal r and column marginal c. The equality boundary T=T0(L) is included. There is no fixed-point, image, derivative, canonical-initial-state or reachability premise left for the caller.

These first family tops explicitly state `Tendsto`, positive limiting diagonal factors and both marginals. The full reviewed analytic family additionally has geometric convergence, uniqueness, full rank, unbounded attained cross-ratio and the uniform-row boundary comparison against older tests. Those are separate specialized formal clients and are not silently included in this theorem. No conclusion about literal unnormalized auxiliary convergence is added.

## Exact certificate and rate bridge

[ColumnDominantData.lean](../../../lean/3x3/hybrid_column_dominant_family/ColumnDominantData.lean) proves entry bounds1<=Kij<=L, positivity and all required ratio certificates. The row-spread certificate is the conservative constant L^2, including its diagonal. The generic theorem allows valid conservative bounds. The column lower/upper arrays are the exact variable-L arrays in [FORMAL_ALL_ROW_ROUTE.md](../../../proofs/3x3/hybrid_column_dominant_family/FORMAL_ALL_ROW_ROUTE.md). T is positive even at its threshold, and c is a positive probability vector.

[ColumnDominantRate.lean](../../../lean/3x3/hybrid_column_dominant_family/ColumnDominantRate.lean) proves the exact column overlap

`2/(1+L^4+T*L^2)+T/(T+2*L^2)`.

The formal mixed rate is at most chi times the column complement, with chi=(L-1)/(L+1)>0. Keeping the strictly positive subtracted term yields a STRICT upper bound by `chi*2L^2/(T+2*L^2)`. The threshold makes this last expression at most1/3. Thus the true rate is strictly less than1/3 even at equality. No numerical sample, floating-point bound, interval library or solver is used.

[ColumnDominantConvergence.lean](../../../lean/3x3/hybrid_column_dominant_family/ColumnDominantConvergence.lean) discharges every finite premise of the frozen generic hybrid theorem for arbitrary positive probability r and arbitrary positive original v. The parameterized rate estimate is algebraically valid even for arbitrary r; the final actual-convergence theorem explicitly supplies positive probability r. The earlier generic framework and literal3x3 example remain byte unchanged.

The complete [analytic family proof](../../../proofs/3x3/hybrid_column_dominant_family/PROOF.md) and separate [conservative formal route](../../../proofs/3x3/hybrid_column_dominant_family/FORMAL_ALL_ROW_ROUTE.md) were fully reviewed before implementation. Older-test separation uses its own degree-seven identity and retains separate formal coverage.

## Reproduction and independence

Run `bash code/3x3/hybrid_column_dominant_family/check_lean.sh`. The driver builds the complete21-module local import closure sequentially. The [manifest](../../../results/3x3/hybrid_column_dominant_family/LEAN_SOURCE_MANIFEST.json) pins24 files and has SHA256 `cb21172323a83f1599ac955f25c746b3b71c8390b6a5110531031af0f88819fb`. Three local sources are new; eighteen dependencies belong to the independently rebuilt generic framework (the unused literal example is excluded). Its full generic19-module/22-file freeze remains unchanged.

A root reviewer may verify the original generic freeze and byte-copy its eighteen actual dependency objects into a fresh isolated family cache, then compile only the3 family modules. That method must be described as a three-added-module replay, not a canonical whole-driver rerun. Agent3 is separately running the full21-module driver from an empty cache with unique `.work/agent3-hybrid-column-family-independent-lean.log`; [AGENT3_REBUILD.json](../../../results/3x3/hybrid_column_dominant_family/AGENT3_REBUILD.json) will record completion. Peers separately read every new source and verify the frozen hashes.

## Completed Agent3 whole-driver evidence

[AGENT3_REBUILD.json](../../../results/3x3/hybrid_column_dominant_family/AGENT3_REBUILD.json) records the complete21-module driver in an initially empty isolated cache, with all24 pinned files checked before and after and unique Agent3 log/cache paths. All reported axiom dependencies are among the standard3, and the final actual all-start convergence theorem reports exactly those3. The old generic framework was not edited. Peer full-source/hash reviews and any incremental root extension check retain their own separately stated coverage.


The root coordinator independently checked the complete24-file freeze and reused18 byte-identical freshly rebuilt generic dependency objects, then compiled the three new family modules from13:04:32.803313 through13:04:46.853537 UTC, exit0. ROOT_REBUILD.json records this18+3 incremental method; it does not claim another canonical whole21 driver run. No source changed.
