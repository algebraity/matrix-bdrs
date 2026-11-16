# Full generic weighted-square cone verification

Agent3, recorded **2026-11-16 07:22:46 UTC**. First compile **2026-11-16 07:12:19 UTC**; final successful object **07:12:37.091184 UTC**. [SquareCone5](../../../lean/5columns/cyclic_quartic_square_cone/SquareCone5.lean) compiles with standard axioms only.

The complete formal criterion uses an arbitrary finite list of cyclic sums of nonnegative natural monomials times squared coordinate differences, divided by arbitrary positive constants. This includes positive gcd-normalized primitive generators. Nonnegative sums of the20 actual core monomial-orbit terms and optional cyclic-center deficits are permitted. The deficit theorem is valid for all20 indices; the central one vanishes and fixed-coordinate deficits are already nonnegative monomial terms. Arbitrary natural exponents are allowed by the positivity primitive: degree2 is a concrete quartic-packet condition, not necessary for nonnegativity.

An exact functional identity between the ACTUAL row numerator and the nonnegative cone, together with a strictly negative normalized actual target, excludes all four actual phase equations for every positive kernel/row count/marginal and positive phase gauges. Column marginals must be invariant under the moving C4 action. There is no covariance, probability-row-mass, equal-total or reachability premise. The weak-target variant requires an explicitly positive monomial-orbit weight, proving strict positivity for every positive row. Nonzero square or deficit weights alone cannot replace it, since these vanish on uniform seeds.

The polynomial identity remains an explicit certificate obligation in the GENERIC theorem. Thus this theorem alone is not a concrete profile exclusion. The exact39-column catalogue enumeration is independently integer-checked and analytically audited; its arrays are not automatically imported into this formal statement. Each concrete list can instead prove its full identity by ring, as the separate integer19b35 profile now does. Catalogue and core orbit-order conventions differ; literal emitters must match exponents explicitly.

Lean4.35.0 commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`; mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. All final axiom lists are exactly propext, Classical.choice and Quot.sound. No sorry, custom axiom or native_decide appears in the completed sources. Exact symbolic integer/rational arithmetic and real polynomial identities are kernel checked; no floating-point, interval or solver assertion is a proof premise. One thread per module, at most three Agent3 compiler jobs. Parent's independent fresh replay is separate. Sources and canonical drivers are frozen; proof objects and logs remain under .work. Full start/exit history is in [Agent3 provenance](../../../results/general/provenance/AGENT3.md).

Replay:

```sh
bash code/5columns/cyclic_quartic_square_cone/check_lean.sh
```

[Manifest](../../../results/5columns/cyclic_quartic_square_cone/LEAN_SOURCE_MANIFEST.json):13 local Lean modules,17 pinned files, SHA256 `f63bb5eceab39ce5d71479f6ad28b4d83c96792d0627b051279fba800df10b11`. Agent2/4 independently read the completed source semantics; exact catalogue replay/audits are adjacent to the result. There is no SMT result, new convergence theorem or universal period-four exclusion in the generic statement.

## Parent independent fresh rebuild

Recorded **2026-11-16 07:27:43 UTC**. Parent's fresh isolated full replay exited0 at **2026-11-16 07:22:43.779842 UTC**; every frozen file hash matched. Final top axiom lists remained exactly propext, Classical.choice and Quot.sound. [Independent replay metadata](../../../results/5columns/cyclic_quartic_square_cone/ROOT_REBUILD.json). Frozen sources, packet and manifest are unchanged.
