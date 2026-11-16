# Lean verification of the hybrid overlap convergence criterion

Recorded 2026-11-16T12:55:43.874112+00:00. All six new modules compiled successfully through the exact example at **2026-11-16T12:53:18.892967+00:00**. The four printed final convergence/comparison clients depend only on `propext`, `Classical.choice` and `Quot.sound`. Agent3's complete19-module empty-cache replay passed from12:53:36.731254 through12:54:46.814669 UTC, exit0 with all22 frozen hashes checked before and after. Root-independent compilation and peer frozen-hash checks are recorded separately when complete.

## Exact formal scope

`BDRS.HybridOverlap.hybrid_overlap_bdrs_converges` accepts arbitrary nonempty finite row/column types, positive physical K/r/c, equal positive marginal totals and **any positive original auxiliary start**. The input finite data certify a row-ratio spread bound, positive lower/upper bounds for every column-entry ratio, and one g>=1 bounding every kernel cross-ratio by g^2. Let chi=(g-1)/(g+1). The rate is

`min(chi,1-rowOverlap) * min(chi,1-columnOverlap)`.

When this rate is less than1/3, the theorem produces positive diagonal factors a,b, actual original-matrix `Tendsto` to diag(a)Kdiag(b), and BOTH prescribed marginals. The supplied ratio/spread bounds may be conservative; choosing the finite exact extrema yields the analytic criterion. No full-rank, symmetry, covariance, permutation, periodicity or initial-state reachability premise is assumed. `hybrid_sqrt_overlap_bdrs_converges` is the usual sqrt(Gamma) form with any certified cross-ratio upper bound Gamma>=1.

These first formal tops do **not** explicitly state geometric matrix rates or uniqueness. Those refinements have complete analytic proofs but retain separate formal status. Literal unnormalized auxiliary convergence, a necessary criterion, an unrestricted low-rank theorem and any row/dimension threshold are not asserted.

## Exact separating example

[HybridExample3.lean](../../../lean/general/hybrid_overlap_convergence/HybridExample3.lean) binds

`K=[[1,1,1],[5,1,1],[1,5,1]], r=(1,1,1)/3, c=(1,1,60)/62`.

Its formal determinant is16. Exact row overlap53/341 and column overlap6389/11693 give hybrid rate3536/11693<1/3. `strict_improvement` proves that the older combined product1527552/3987313 and older uniform cross-ratio product4/9 both exceed1/3. `every_original_start_converges` applies the general theorem to this fixed input for every positive original auxiliary start. These are exact rational/real kernel proofs, with no numerical sample or solver hypothesis. Failure of an older sufficient test is not a divergence statement.

The new infinite real-parameter [column-dominant family](../../../proofs/3x3/hybrid_column_dominant_family/PROOF.md) has its own complete reviewed analytic proof; it is not silently included in this literal example's formal client.

## Source bridge

[SharpStochastic.lean](../../../lean/general/hybrid_overlap_convergence/SharpStochastic.lean) sums the cross-inequalities over the positive-difference partition of two probability rows. A completed square proves their sharp chi bound, including g=1 and even zero probability entries. The result controls every coordinate difference against a real vector.

[SharpFactors.lean](../../../lean/general/hybrid_overlap_convergence/SharpFactors.lean) takes the better of that bound and the already certified common-mass bound **on each factor**, then multiplies. [HybridJacobian.lean](../../../lean/general/hybrid_overlap_convergence/HybridJacobian.lean) proves that row probabilities and the transposed column posteriors inherit the exact K cross-ratio bounds. It applies the existing common-mass inequalities to the actual Sinkhorn Jacobian, with column overlap restricted to the established convex input box.

[HybridLogPath.lean](../../../lean/general/hybrid_overlap_convergence/HybridLogPath.lean) integrates the true derivative along segments in that convex box. [HybridConvergence.lean](../../../lean/general/hybrid_overlap_convergence/HybridConvergence.lean) uses the frozen normalized inertial convergence theorem and the exact original-to-recurrence/fixed-limit reconstruction. The unrestricted original prefix is included. The old row/column overlap sources and their fingerprints remain byte unchanged.

The complete analytic [main proof](../../../proofs/general/hybrid_overlap_convergence/PROOF.md) and alternate [column-factor route](../../../proofs/general/hybrid_overlap_convergence/COLUMN_FACTOR_ROUTE.md) were fully read before implementation; their universal gates passed independently of the finite example checker.

## Reproduction and source freeze

Run `bash code/general/hybrid_overlap_convergence/check_lean.sh`. The sequential driver builds the exact19-module local import closure with one Lean worker. The [manifest](../../../results/general/hybrid_overlap_convergence/LEAN_SOURCE_MANIFEST.json) pins22 source/driver/fingerprint files and has SHA256 `cac034cffcd5329b7a52452b4ee82a424822278f1b6e33cd5e2238cf2ccd0745`. Six sources are new, thirteen local dependency sources are unchanged. The recorded toolchain is the existing Lean4.35.0/mathlib environment; no new external package or axiom was introduced.

The unique Agent3 empty-cache log is `.work/agent3-hybrid-overlap-independent-lean.log`, with private cache `.work/agent3-hybrid-overlap-isolated/.work/lean`. The final record will be [AGENT3_REBUILD.json](../../../results/general/hybrid_overlap_convergence/AGENT3_REBUILD.json). Completed root-independent coverage and source audits will be appended with their exact method. A proof-read or example replay alone is not presented as a kernel rebuild.

## Completed Agent3 whole-driver evidence

[AGENT3_REBUILD.json](../../../results/general/hybrid_overlap_convergence/AGENT3_REBUILD.json) records the canonical19-module driver in an initially empty isolated cache, all22 source/driver/fingerprint hashes preserved, with unique Agent3 stdout log and no duplicate source or cache writes. All reported axiom dependencies are among the standard3; the four final clients report exactly those3. Agent2 and Agent4 independently read all6 new sources in full and matched all22 frozen files at12:54:04 and12:56:57 UTC. Root-independent rebuild evidence retains its own exact method and completion record.

## Root-independent whole-driver evidence

[ROOT_REBUILD.json](../../../results/general/hybrid_overlap_convergence/ROOT_REBUILD.json) records an independent canonical19-module empty-cache replay from12:55:25.939172 to12:56:38.729021 UTC, exit0. All22 frozen file hashes matched, all final clients reported only the standard3 axioms, and the root-only cache/stdout paths are distinct from Agent3's. The manifest remains unchanged. This closes independent kernel verification of the precise generic/sqrt and literal3x3 scopes stated above.
