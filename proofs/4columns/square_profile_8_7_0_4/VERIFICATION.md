# Integer SOS point on four actual columns: Lean verification

Agent3, **2026-11-16 07:40:11 UTC**. Lean4.35.0 commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`, mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. Final proof axiom lists contain only propext, Classical.choice and Quot.sound. Exact real/integer/rational arithmetic, no finite-precision or SMT premise; one thread per module. No sorry/custom axioms/native_decide in completed sources. All new sources and replay scripts are frozen; parent independent fresh rebuild is separate. Logs/objects remain in .work and UTC compile events in Agent3 provenance.

**Complete formal result:** q=(256,128,1,16) and its four rotations are excluded as the prescribed actual projective recurrence profile for EVERY positive m×4 kernel and positive row masses, with uniform four-column masses1/4 and arbitrary positive phase gauges. Both phase and explicit recurrence-input statements are formal. No covariance, equal-total or probability-row-mass assumption is imposed. This is a fixed-profile exclusion, not a universal four-column period-four theorem.

[IntegerProfile4](../../../lean/4columns/square_profile_8_7_0_4/IntegerProfile4.lean) compiled **2026-11-16 07:37:00.993942 UTC**. The source uses the separate all-integer19b35 certificate, not the older rational6586 packet. Its full kernel-checked numerator identity is restricted only as a POLYNOMIAL to fifth auxiliary seed coordinate0. Every monomial orbit and weighted-square term remains nonnegative there, proved by the generic cone theorem on the nonnegative orthant. The actual matrix still has four strictly positive columns and positive marginals throughout.

The fresh four-column normalized target dot is exactly −132673/198657<0. This is computed from only the first four numerator/target coordinates, with a newly normalized positive four-column target. The [fresh actual four-column bridge](../../../proofs/4columns/c4_phase_mixture/VERIFICATION.md) supplies the correct posterior mixture, and input scaling Z=16z is discharged. Phase compatibility and the explicit original recurrence input come from finite checks against the prescribed q. No polynomial identity, mixture, root, finite-precision or solver premise remains in the literal top.

Replay:

```sh
bash code/4columns/square_profile_8_7_0_4/check_lean.sh
```

[Manifest](../../../results/4columns/square_profile_8_7_0_4/LEAN_SOURCE_MANIFEST.json):17 local Lean modules,24 pinned files, SHA256 `d23123c9e33af235c75859c803bb629eca696a2946ffba5d5d120f58b883f46c`. All frozen five/six-column packet bindings are unchanged. Profile-neighborhood conclusions remain analytic and are not included in this statement.

## Parent independent fresh rebuild

Recorded **2026-11-16 08:14:09 UTC**. The complete isolated fresh replay passed from **2026-11-16T07:39:21.023337+00:00** to **2026-11-16T07:40:52.411548+00:00**; all24 frozen file hashes matched. Final axiom lists remained standard3axioms. [Replay record](../../../results/4columns/square_profile_8_7_0_4/ROOT_REBUILD.json). No frozen source, packet or manifest changed.
