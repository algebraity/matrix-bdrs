# Gradient equality: complete formal verification

Agent3, **2026-11-16 08:14:09 UTC**. Final object **2026-11-16 07:59:49.771686 UTC**. Lean4.35.0/mathlib56a005855ea17e0b0958f73ec801ae140b0a1679, single thread. Final axioms are exactly propext, Classical.choice and Quot.sound.

[GradientEquality](../../../lean/general/gradient_order/GradientEquality.lean) proves, for arbitrary positive finite K,r,z,w, that a nonnegative actual gradient pairing Σ(z−w)(D(z)−D(w)) forces equal row denominators and equal gradients. Distinct gradients therefore give strictly negative pairing. No full-rank, injectivity, symmetry, marginal or normalization assumption is imposed. The conclusion is not z=w when K is rank deficient.

The exact negative-square identity is a finite sum of positive-weight squared row-denominator differences over positive denominators. Each summand must vanish if the total pairing is nonnegative. Strictly positive row weights force all row-denominator differences zero; substitution gives the gradient equality. This formalizes Section2 of [OPPOSITE_ORDER.md](../../../proofs/6columns/rotating_gradient_rank/OPPOSITE_ORDER.md), including its zero-pairing boundary.

Replay `bash code/general/gradient_order/check_equality_lean.sh`. [Manifest](../../../results/general/gradient_order/LEAN_EQUALITY_SOURCE_MANIFEST.json):5 local Lean modules,7 pinned files, SHA256 `151df5e025a217cb65c638593291166114e69162e849bc22530ca1813732c255`. Exact symbolic real arithmetic; no solver, interval, numerical-rank or floating-point premise, sorry, custom axiom or native_decide. Source/driver are frozen. Parent independent fresh rebuild is separate. Objects/logs remain under .work. This generic analytic primitive is not by itself a cycle exclusion.


Independent root rebuild confirmed at **2026-11-16 08:14:06.396745 UTC** after starting **08:13:26.996857 UTC**. An empty isolated object cache rebuilt the full ten-module opposite-order chain, including the complete five-module generic gradient-equality closure; all twelve frozen source/driver hashes matched. See [ROOT_ORDER_REBUILD.json](../../../results/6columns/rotating_gradient_rank/ROOT_ORDER_REBUILD.json). Recorded by Agent3 at 2026-11-16 08:23:22 UTC; frozen source and manifest files are unchanged.
