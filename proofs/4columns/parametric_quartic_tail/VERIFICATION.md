# Whole real C4 tail on four actual columns: Lean verification

Agent3, **2026-11-16 07:40:11 UTC**. Lean4.35.0 commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`, mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. Final proof axiom lists contain only propext, Classical.choice and Quot.sound. Exact real/integer/rational arithmetic, no finite-precision or SMT premise; one thread per module. No sorry/custom axioms/native_decide in completed sources. All new sources and replay scripts are frozen; parent independent fresh rebuild is separate. Logs/objects remain in .work and UTC compile events in Agent3 provenance.

**Complete formal result:** for every REAL t≥4096, q=(2t,t,1,t/8) and its cyclic rotations cannot be the prescribed actual projective recurrence profile of ANY positive m×4 kernel with positive row masses and uniform four-column marginal1/4. The four phase gauges are arbitrary positive values. Both the phase-input and explicit square-of-previous-direction/divided-by-two-phases-earlier statements are formal. There is no covariance, equal-total, row-mass normalization, numerator-positivity or target-sign premise left. This excludes the stated family; it is not a universal period-four or global-convergence theorem.

[PureTail4](../../../lean/4columns/parametric_quartic_tail/PureTail4.lean) compiled **2026-11-16 07:37:01.215943 UTC**. It uses the separately frozen compactcbc5 separator V(t), not an equality claim with the older high-degreef8b5 vector. On the auxiliary boundary seed (s0,s1,s2,s3,0), the full actual polynomial is nonnegative by the compiled nineteen-noncentral-coefficient/uniform-moving theorem. This theorem already handles nonnegative seeds, so no all-five-positive premise is imported. The fresh four-column normalized target has unnormalized numerator proportional to T(t)−81920t²<0, proved by the exact identity4tΣ_j V_j(1/4)Z_j/q_j=T(t)−81920t². All scalings and phase-input identities are proved.

The actual four-column posterior/gradient bridge is [FourResponseBridge](../../../proofs/4columns/c4_phase_mixture/VERIFICATION.md). It keeps all actual four entries and marginal masses positive. Only the auxiliary polynomial's fifth seed entry is zero. Thus the old five-column result is not applied to a zero-mass actual column. The corresponding [full analytic proof](PROOF.md) preceded the formal result; its old separator literal and this compact alternative are distinguished.

Replay:

```sh
bash code/4columns/parametric_quartic_tail/check_lean.sh
```

[Manifest](../../../results/4columns/parametric_quartic_tail/LEAN_SOURCE_MANIFEST.json):23 local Lean modules,34 pinned files, SHA256 `a24c0503cc13a002de8c014ae1e2758c6aeb36435fd58af259ccc6a0d9df853e`. All previous frozen five/six-column sources and manifests remain unchanged. No formal profile-openness or conditioning assertion is added.

## Parent independent fresh rebuild

Recorded **2026-11-16 08:14:09 UTC**. The complete isolated fresh replay passed from **2026-11-16T07:39:21.005704+00:00** to **2026-11-16T07:43:39.534272+00:00**; all34 frozen file hashes matched. Final axiom lists remained standard3axioms. [Replay record](../../../results/4columns/parametric_quartic_tail/ROOT_REBUILD.json). No frozen source, packet or manifest changed.
