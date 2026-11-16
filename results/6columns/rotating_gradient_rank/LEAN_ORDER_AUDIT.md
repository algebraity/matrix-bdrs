# Opposite-order exclusion: complete formal verification

Agent3, **2026-11-16 08:14:09 UTC**. Final consequence object **2026-11-16 08:06:00.866329 UTC**, Lean4.35.0/mathlib56a005855ea17e0b0958f73ec801ae140b0a1679, standard3axioms only.

**Complete formal statement:** for arbitrary positive m×6 K,r,c with only c_j=c_(j+3), two opposite ACTUAL phase equations with independent positive gauges force half-turn q whenever A=h0−h3,B=h4−h1,C=h2−h5 have one common weak sign, h=1/q. A non-half-turn profile must therefore have a strictly positive and strictly negative contrast. The same condition is proved for the ordinary differences(q3−q0,q1−q4,q5−q2). An explicit full-six-rotation client requires its six literal rotations distinct. Inputs are the exact BDRS extrapolations and their half-turn. No covariance, full-rank, equal-total, uniform-row-mass, gauge-equality or other-four-phase premise is imposed. This is not a condition on unrestricted non-permutation trajectories.

The finite fraction-order comparisons in [OppositeOrderAlgebra6](../../../lean/6columns/rotating_gradient_rank/OppositeOrderAlgebra6.lean) make all three paired products nonnegative. [OppositeOrder6](../../../lean/6columns/rotating_gradient_rank/OppositeOrder6.lean) combines the exact opposite-pair identity with the [rank-free gradient equality theorem](../../../proofs/general/gradient_order/EQUALITY_VERIFICATION.md). Equal actual gradients imply positive proportionality of h and its opposite permutation; summing coordinates cancels the gauges and forces equality. The boundary with only one nonzero contrast is covered by this equality argument; no false strictly positive coordinate contribution is asserted there.

[OppositeOrderConsequences6](../../../lean/6columns/rotating_gradient_rank/OppositeOrderConsequences6.lean) also proves T²<E²+3F², T=A+B+C,E=2A−B−C,F=C−B, by exact polynomial identity and all mixed-sign cases. This is a weaker consequence, not an equivalence. It excludes both explicit h=(8,3,4,5,5,3) and zero-pairing boundary h=(2,1,1,1,1,1) for every positive row count and positive half-turn c already from two phases. Their separate determinant/rank computations are not Lean rank assertions in this source. No positivity, ordering, gradient-equality or numerical premise remains in these actual-phase conclusions. This covers the main claims, ordinary-coordinate version, quadratic consequence and example exclusions in [the written proof](../../../proofs/6columns/rotating_gradient_rank/OPPOSITE_ORDER.md). The newer ≤3-row theorem, generic rank≥3/density refinements, arbitrary rank-three redundant-row kernels and convergence retain separate statuses.

Replay:

```sh
bash code/6columns/rotating_gradient_rank/check_order_lean.sh
```

[Manifest](../../../results/6columns/rotating_gradient_rank/LEAN_ORDER_SOURCE_MANIFEST.json):10 local Lean modules,12 pinned files, SHA256 `132a3e33303f1dfd3730de2b8907685faad8c2230da484e8d4d841aa054aa437`. All source/driver files are frozen. No SMT, finite-precision or numerical-rank assumption; no sorry/custom axiom/native_decide. One thread per module. Parent independent fresh rebuild is separate. Prior frozen rank/primitive/C4/counterexample sources are unchanged. UTC source/exit events are in Agent3 provenance; objects/logs are scratch .work. The ordinary-coordinate inequality may only be used with these actual rotating equations, positivity, half-turn c and non-half-turn q hypotheses.


Independent root rebuild confirmed at **2026-11-16 08:14:06.396745 UTC** after starting **08:13:26.996857 UTC**. An empty isolated object cache rebuilt the full ten-module opposite-order chain, including the complete five-module generic gradient-equality closure; all twelve frozen source/driver hashes matched. See [ROOT_ORDER_REBUILD.json](../../../results/6columns/rotating_gradient_rank/ROOT_ORDER_REBUILD.json). Recorded by Agent3 at 2026-11-16 08:23:22 UTC; frozen source and manifest files are unchanged.
