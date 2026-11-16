# Kernel verification of the literal seven-row auxiliary multiplier

Recorded 2026-11-16T12:32:57.812082+00:00. The complete new four-module extension compiled successfully through `OriginalGain7.lean` at **2026-11-16T12:30:39.605636+00:00**. Every printed final theorem depends only on `propext`, `Classical.choice` and `Quot.sound`. The root-independent four-module extension replay passed at **2026-11-16 12:33:19.965576 UTC**. The canonical48-module empty-cache Agent3 replay also passed at **2026-11-16 12:36:08.121698 UTC**.

The final theorem is `BDRS.SevenAuxiliaryGain.seven_by_six_counterexample_with_auxiliary_growth` in [OriginalGain7.lean](../../../lean/7x6/phase_advance_structure/OriginalGain7.lean). It constructs **one** positive actual original input M and positive valid auxiliary start v, with the fixed probability row marginals and uniform probability column marginals of the proved compact seven-by-six model. Its actual matrix tail from update1 has six distinct phases, least period6, and no matrix limit. For the **same root, input and start**, it constructs one exact real scalar Lambda satisfying

- Lambda > 2^22;
- for every integer n>=0 and every column j, the literal auxiliary obeys v^(n+6)_j = Lambda*v^n_j;
- therefore v^(n+6)_j > 2^22*v^n_j.

The initial time n=0 is included. Matrix-tail periodicity is not asserted for the initial input matrix. The auxiliary is the actual unnormalized vector in the original algorithm; no normalization removes its scalar growth. Actual M, v and Lambda depend on the proved real shooting root. No rationality, integer input, attraction, full actual-input openness, or global bad-trajectory growth claim is introduced. The frozen base point, elementary KL core and general scalar extension are unchanged.

## Proof bridge

[EntropyCoordinate.lean](../../../lean/general/auxiliary_log_drift/EntropyCoordinate.lean) derives a one-coordinate entropy lower bound by applying the scalar logarithmic inequality to all remaining coordinates. With column target1/6, a posterior w>1/2 and r_i*2^e<1 imply the explicit gain greater than `((e-4)*log2-1)/6`.

[PosteriorBounds7.lean](../../../lean/7x6/phase_advance_structure/PosteriorBounds7.lean) binds exact actual posterior and mass definitions to the fixed physical K/r and phase vectors. Their product is r_i times a row probability, at most r_i. The actual column posterior equals its center value divided by the normalized row and column factors D*G. Frozen shooting bounds give D<=28/25 and G<=31/25. Three exact integer comparisons prove center posterior>3/4 and hence actual posterior>1/2 throughout the whole shooting cube. Three further kernel-evaluated integer comparisons prove row-mass bounds with e=50,48,53 at cells (phase,row,column)=(1,0,5),(3,2,1),(5,4,3).

[AuxiliaryGain7.lean](../../../lean/7x6/phase_advance_structure/AuxiliaryGain7.lean) uses the exact finite-cycle entropy identity. The three selected gains sum to more than `(139*log2-3)/6`; all other gains are nonnegative. The elementary bound log2>=1/2 makes this sum greater than22*log2. Exponentiation proves the true phase product exceeds2^22. No floating logarithm or audited numerical solver output is a Lean premise.

[OriginalGain7.lean](../../../lean/7x6/phase_advance_structure/OriginalGain7.lean) sets the natural profile x_n=q_(n-1 mod6), with previous phase5 and current phase0, and chooses the exact physical gauges at phase n mod6. It proves the recurrence, period and prefix-product indexing. The frozen general scalar theorem then gives the exact six-step multiplier after every positive time. A separate prefix calculation proves the initial-time case. Finally the proved shooting root supplies the same input/start used in all matrix and auxiliary conclusions.

The complete analytic derivation is [FORMAL_GAIN_ROUTE.md](../../../proofs/7x6/phase_advance_structure/FORMAL_GAIN_ROUTE.md). The older sharper1023/1024 probability derivation is separate and is not needed by these formal sources.

## Reproduction and freeze

Run `bash code/7x6/phase_advance_structure/check_gain_lean.sh` from the repository root. The driver builds all48 local modules sequentially with one Lean worker. The [source manifest](../../../results/7x6/phase_advance_structure/LEAN_GAIN_SOURCE_MANIFEST.json) pins60 source/data/script files and has SHA256 `23b26ca2300c085eea106e64186af46d952564bbeac3d8e5788d4a7a8db2b1d0`. It records the exact dependency order, four new sources, final theorem and source scope.

For an incremental independent review, the frozen seven-row31-module base and general scalar17-module closure share exactly4 modules. After validating all source and object bytes, their fresh caches can be united to cover44 dependencies, then only the four new modules compiled. This is an incremental four-module replay, not an independent invocation of the entire48-module driver. The separate Agent3 empty-cache whole-driver replay passed, with a unique `.work/agent3-gain-seven-independent-lean.log` and private cache `.work/agent3-gain-seven-isolated/.work/lean`.

Peer full-source semantic reviews and frozen hash checks are saved alongside [the result report](../../../results/7x6/phase_advance_structure/REPORT.md). Stronger compactness/local-attraction layers of general auxiliary drift and specialized new mechanism certificates remain separate from this point extension.

## Independent root and peer evidence

The [root replay record](../../../results/7x6/phase_advance_structure/ROOT_GAIN_REBUILD.json) records an independent run from12:33:05.828799 to12:33:19.965576 UTC, exit0. All60 frozen file hashes matched. The run verified44 dependency object bytes copied from its fresh seven-row and general scalar caches, with all4 common objects byte-identical, then independently compiled the4 added modules in a new root-only cache. All10 reported axiom lists contain exactly the standard3 axioms. The canonical whole48-module driver was **not** rerun by that incremental root check.

Agent2 and Agent4 separately read all4 new sources completely and matched the full48-module/60-file freeze at12:32:53 and12:33:19 UTC. Their semantic records preserve the same-root and initial-time scopes and distinguish this point theorem from global nonlinear auxiliary-drift claims.

## Agent3 empty-cache whole-driver replay

The [Agent3 rebuild record](../../../results/7x6/phase_advance_structure/AGENT3_GAIN_REBUILD.json) records the canonical48-module driver from12:32:18.426051 through12:36:08.121698 UTC, exit0, in an initially empty isolated object cache. Every one of the60 frozen files was hash-checked before copying and again after completion. The final theorem object was written at12:36:07.943990 UTC; all printed theorem axiom lists use only the standard3 axioms. The unique Agent3 log/cache paths are recorded in that JSON. This whole-driver run is separate from the independently successful root four-added-module replay.
