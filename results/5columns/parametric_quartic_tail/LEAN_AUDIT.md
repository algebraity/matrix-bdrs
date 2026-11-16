# Full Lean verification of the compact C4 parameter tail

Agent3, recorded **2026-11-16 07:22:46 UTC**. Initial geometry compile started **2026-11-16 06:29:41 UTC**, final actual-profile object **07:19:14.371160 UTC**, final marginal-strip object **07:19:18.638181 UTC**. The work paused for the fully completed12×6 model and resumed afterward. All nine new tail modules exited0.

**Complete formal scope:** for every REAL t≥4096, q(t)=(2t,t,1,t/8,1) and its four moving-coordinate rotations cannot be the prescribed period-four projective recurrence profile of any strictly positive m×5 kernel with positive row masses. The four phase gauges may be arbitrary positive numbers. Row count is any nonempty finite type, no covariance or equal-total assumption is imposed. The canonical column marginal is (1/6,1/6,1/6,1/6,1/3). The separate theorem covers the whole marginal strip (a,a,a,a,1−4a), 1/6≤a<1/4, including uniform5 at a=1/5. These are specified-pattern exclusions; they do not exclude every period-four orbit on five columns or prove convergence.

The exact compact vector is V(t)=(−192,t²+1920t+8000,−523456,128t+896,320), with frozen [compact certificate](../../../results/5columns/parametric_quartic_tail/compact_certificate.json) SHA256 `cbc5a1f753e8d6072782ca48ff3424d4e2ae066c9f2188b5a51afb4460015fad`. It is a DIFFERENT separator from the older high-degree packetf8b5. No equality between those vectors is asserted. The [analytic compact proof](../../../proofs/5columns/parametric_quartic_tail/COMPACT.md) preceded this formalization.

[ParametricGeometry5](../../../lean/5columns/parametric_quartic_tail/ParametricGeometry5.lean) proves the actual recurrence input z=(t²,8/t,t/128,4t,1), the positive scaling Z=128t z=(128t³,1024,t²,512t²,128t), exact Euler normalization and normalized target. Its phase relation is the actual square-of-previous-direction divided by the direction two phases earlier, expressed with inverse cyclic phase indices. The positive scale multiplies each phase gauge by128t, with the correct homogeneous Sinkhorn sign.

The generic core already proves the actual row numerator equals its complete20-orbit polynomial for arbitrary real Y,Z and seed. The tail literal modules prove EXACTLY the nineteen needed noncentral coefficient identities, their translation at t=4096+u and strict positivity for every real u≥0 by positive Horner coefficients. There are196 translated coefficients in the compressed nineteen-orbit list, matching727 raw noncentral translated entries in the independent packet. Central index9 is deliberately a zero PLACEHOLDER in the auxiliary tables; it is never equated with the actual central coefficient. Every corresponding identity and positivity theorem explicitly assumes k≠9. The actual full numerator and actual uniform value always use the original generic coefficient vector, whose central value is unrestricted.

The exact uniform-moving factor is A(t)=40960t³−63680t²+1966080t+8192000; its translated coefficients are positive. The exact target numerator T(t)=−11456t³+3752960t²+1966080t+8192000 is negative on the entire tail because the translated coefficients of −T are positive. Its denominator D=65t³+4352t²+1024 is positive. The generic cyclic-center theorem therefore gives actual profile exclusion without any unproved coefficient, mixture, positivity or target-sign premise. [CompactExclusion5](../../../lean/5columns/parametric_quartic_tail/CompactExclusion5.lean) includes both the Sinkhorn-phase and explicit recurrence-input statements, plus t4096/t8192 corollaries.

[MarginalStrip5](../../../lean/5columns/parametric_quartic_tail/MarginalStrip5.lean) proves the strip by the exact identity tΣ_j V_j c_j Z_j/q_j=aT(t)+128(1−6a)t²320<0. It independently discharges positive invariant marginals and the actual phase bridge. Uniform five columns are an explicit formal specialization. Fresh four-column and merged fixed-pair six-column versions, profile-neighborhood claims and the old high-degree literal vector are outside THIS frozen formal chain. Their analytic proofs retain separate statuses.

Lean4.35.0 commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`; mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. All final axiom lists are exactly propext, Classical.choice and Quot.sound. No sorry, custom axiom or native_decide appears in the completed sources. Exact symbolic integer/rational arithmetic and real polynomial identities are kernel checked; no floating-point, interval or solver assertion is a proof premise. One thread per module, at most three Agent3 compiler jobs. Parent's independent fresh replay is separate. Sources and canonical drivers are frozen; proof objects and logs remain under .work. Full start/exit history is in [Agent3 provenance](../../../results/general/provenance/AGENT3.md).

Replay:

```sh
bash code/5columns/parametric_quartic_tail/check_lean.sh
```

[Source/data manifest](../../../results/5columns/parametric_quartic_tail/LEAN_SOURCE_MANIFEST.json):23 local Lean modules,30 pinned files, SHA256 `c60fac57696b17cd36713903a4c54d20ae3dfe61387ed71057409aeb1de8da80`. All new identities are Lean ring proofs; the Python emitter and its independently audited integer checker are not correctness premises. Several earlier runs were interrupted while debugging an unnecessary central-coefficient definitional equality; the final guarded nineteen-coefficient chain completed successfully.

## Parent independent fresh rebuild

Recorded **2026-11-16 07:27:43 UTC**. Parent's fresh isolated full replay exited0 at **2026-11-16 07:25:34.593511 UTC**; every frozen file hash matched. Final top axiom lists remained exactly propext, Classical.choice and Quot.sound. [Independent replay metadata](ROOT_REBUILD.json). Frozen sources, packet and manifest are unchanged.
