# Positive ten-by-six failure: complete Lean verification

Agent3, **2026-11-16 09:39:58 UTC**. The complete 31-module canonical replay exited zero, with final top object **2026-11-16 09:35:49.601313 UTC**. [ten_by_six_counterexample](../../../lean/10x6/compact_state_six_cycle/CompactTenCounterexample.lean), in namespace `BDRS.CompactTen`, is unconditional and uses only the standard three Lean axioms.

It proves a positive actual ORIGINAL10×6 matrix M and positive auxiliary start v, fixed positive probability row marginals r and uniform column marginals c_j=1/6. The original `bdrsStep` matrix tail is six-periodic from update1, all six phases are pairwise distinct, its least positive tail period is six, and the matrix sequence does not converge. Both marginal totals are formally one. No periodic-point, interval root, reachability, finite calibration or derivative bound remains an assumption of the top theorem. It gives a smaller failing row count than the earlier formal twelve-row construction; it does not prove ten is minimal.

The fixed physical K,r are rational, from the separate compact92e2cd36 model. The actual M and start use the proved real root and are NOT asserted rational or integer. This model differs from the original037d72 ten-row physical data. The separately audited analytic92e2 state-root identity is not part of this formal top; neither is a stability or openness transfer. The prior formal12×5 result is also unchanged.

## Exact finite data and the actual normalized model

The [shooting packet52ee0e85](../../../results/10x6/compact_state_six_cycle/shooting_packet.json) uses six positive rational direction centers with column5 fixed at one and thirty free multipliers, indexed5t+j. [CompactTenData](../../../lean/10x6/compact_state_six_cycle/CompactTenData.lean) defines exact positive integer row/input data, probability masses, probability-normalized residuals and rounded center tables. The smaller [P512/H packet](../../../results/10x6/compact_state_six_cycle/AGENT4_ROUNDING512_PACKET.json) and [dyadic center packet](../../../results/10x6/compact_state_six_cycle/AGENT4_DYADIC_CENTER_PACKET.json) supply finite proof witnesses, not oracle assumptions.

[IntegerChecks](../../../lean/10x6/compact_state_six_cycle/CompactTenIntegerChecks.lean) proves all positive integer data, exact mass sums, center-input cross identities, row posterior products/sums,512-bit row enclosures, coarse64-bit P/W inequalities, calibration inequalities,900-entry Jacobian/defect identities and all15 phase gaps. [SelectorCheck](../../../lean/10x6/compact_state_six_cycle/CompactTenSelectorCheck.lean) proves the exact finite selector expression matches every center-table entry. These closed facts use `decide +kernel`, with unbounded exact integer arithmetic.

[Probabilities](../../../lean/10x6/compact_state_six_cycle/CompactTenProbabilities.lean) identifies P_ij=K_ij z_j/(Kz)_i and the actual column probabilities W, with exact positive probability sums. [Rounding](../../../lean/10x6/compact_state_six_cycle/CompactTenRounding.lean) proves |P−Phat| and |W−What|≤2^-48 and |A−1|≤10^-38 for the ACTUAL real values. The large exact gradient denominator is bypassed by rigorously derived H intervals, with every small-integer comparison kernel checked. Independent literal parsers matched all4495 integer entries; no approximate probability is treated as normalized or exact.

## Unconditional root and every original update

The fully proved generic [shooting/Newton chain](../../../proofs/general/periodic_state_multiple_shooting/VERIFICATION.md) computes actual directional derivatives of each one-step residual

`F_tj=A_tj*(G_t,5/G_t,j)−u_(t+1),j`.

The normalized row/column averages have positive denominators throughout the whole radius10^-20 cube. The formal variation bound is8000r per Jacobian ENTRY, with arbitrary shared selectors. The stronger analytic400r estimate is not needed. The selector-generic center error is4delta+280eps for ten rows/six columns, with delta10^-38 and eps2^-48.

[CenterBounds](../../../lean/10x6/compact_state_six_cycle/CompactTenCenterBounds.lean) discharges the actual center comparison using integer denominator(2^64)^2, the defect using(2^64)^3, and exact C/defect row sums. [Root](../../../lean/10x6/compact_state_six_cycle/CompactTenRoot.lean) supplies every remaining finite premise to the arbitrary-dimensional Banach proof. Its constants N128,S10^-6,r10^-20,entry-center-error10^-10,calibration-error10^-38 and displacement bound10^-30 give

`kappa = 3378907/2441406250000 < 1/2`.

The full thirty-coordinate factor on the ENTRYWISE center error is retained. C is proved nonsingular from its small defect, not assumed to be an exact or numerical inverse. This yields an actual F=0 root in the stated closed cube. The base top does not additionally formalize uniqueness or the sharper displacement<2·10^-30 from the analytic proof. The Newton residual contraction is not dynamical attraction of the BDRS orbit.

[Physical](../../../lean/10x6/compact_state_six_cycle/CompactTenPhysical.lean) proves exact factorization of the actual row denominators and gradients for x_t=center_t*u_t. Hence F=0 is exactly all six normalized Sinkhorn phase equations, including column5. The current-first state map visits `(x_t,x_(t−1))`, with explicit modulo-six indexing; no column permutation or row covariance is assumed. Every pair of these directions stays separated on the entire cube.

The complete [general realization theorem](../../../proofs/general/projective_cycle_realization/VERIFICATION.md) starts the ORIGINAL algorithm at

`M=Kdiag(x_0)`, `v=x_0/x_5`.

It proves every original matrix update, and equality of two matrix phases would identify their positive normalized right factors. The six separated directions therefore give six distinct actual matrix phases, least tail period six and nonconvergence. Literal periodicity of time-zero M or of the auxiliary scalar is not asserted.

The base top leaves explicit rank6, ten nonproportional row directions, larger-shape subdivisions, state-root identity, hyperbolicity, attraction and actual-input openness as separate conclusions. Exact/analytic records for those statements are preserved and are not silently promoted by this proof.

## Replay and verification metadata

```sh
bash code/10x6/compact_state_six_cycle/check_lean.sh
```

[Manifest](../../../results/10x6/compact_state_six_cycle/LEAN_SOURCE_MANIFEST.json):31 local Lean modules,38 pinned mathematical source, code and data files; SHA256 `bcf3f75c80d84e9b286c0a21ae242d991ab8904710652c43c9da8c24a3854f09`. All are frozen. [UTC events](../../../results/10x6/compact_state_six_cycle/LEAN_EVENTS.json) record the09:28:22 formalization start, canonical replay and object times. Scratch objects/logs remain under `.work`; the earlier generic and five-column frozen sources were not edited.

Lean4.35.0 commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`, mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. All printed final axioms are exactly propext, Classical.choice and Quot.sound. No sorry/custom axiom/native_decide, interval library, floating-point premise or external solver is used. There are thirty existential real controls, no SMT solver/assertion count;512/64-bit dyadic constants are exact certificate integers. The one compiler pipeline uses one thread. Independent full source/literal/hash audits from Agents2/4 passed. The parent's fresh rebuild is separately recorded when complete.


Independent parent complete empty-cache31-module base replay **PASS**, **2026-11-16T09:38:35.884006+00:00–2026-11-16T09:41:36.552273+00:00**. All38 frozenbcf3f75c files match. [ROOT_REBUILD.json](../../../results/10x6/compact_state_six_cycle/ROOT_REBUILD.json) records the scope and isolated cache; the unconditional original-point top was rebuilt with standard axioms. This is separate from the subsequently complete52-module extension union replay. Recorded 2026-11-16 09:58:38 UTC.
