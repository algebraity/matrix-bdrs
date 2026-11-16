# Six-column fixed-pair Lean verification

Agent3, **2026-11-16 07:32:46 UTC**. Final source compiled at **2026-11-16 07:29:44.663154 UTC**. The new top theorem's axiom list is exactly propext, Classical.choice and Quot.sound.

**Complete formal scope:** the four-moving/two-fixed projective recurrence profile is excluded for the separate integer19b35 point q=(256,128,1,16,1,1), with any nonempty finite row type, strictly positive actual kernel, positive row masses and arbitrary positive phase gauges. Uniform six-column masses1/6 are an explicit formal case, including the exact square-of-previous-direction divided by the direction two phases earlier in the statement. More generally the top accepts ANY strictly positive six-column marginal whose merged fifth mass is in the closed merged marginal strip12288/181825≤a<1/4: its first four masses are a and the two positive fixed masses sum to1−4a. No probability-row-mass, equal-total or covariance premise is imposed. This is a prescribed-profile exclusion, not a universal six-column period-four theorem.

The new [FixedPairMerge](../../../lean/general/orbit_coordinate_merging/FixedPairMerge.lean) is an exact generic arithmetic theorem. For x,q∈R^5, lift repeats their last coordinate. The merged positive kernel's fifth column is the sum of the old columns4,5, and its fifth mass is c4+c5. Direct finite summation proves every row denominator unchanged and every merged gradient coordinate equals the old one, with last coordinate D4+D5. Actual positive Sinkhorn output equations give Dj=cj/(lambda*qj). Thus summing the two fixed gradients yields the exact merged fifth output. The old kernel columns are NOT assumed proportional. Both six-column actual inputs and the five-column merged kernel remain strictly positive. No zero marginal or zero actual column is used.

The frozen [five-column result](../../../proofs/5columns/square_profile_8_7_0_4/VERIFICATION.md) applies to this actual merged kernel. [The new client source](../../../lean/6columns/square_profile_8_7_0_4/IntegerProfile6.lean) discharges every positivity and marginal identity and proves the explicit uniform-six recurrence corollary. The last two target/input coordinates are equal fixed anchors1; arbitrary anchor normalization or arbitrary-coordinate merging is not silently included in the statement. The full general analytic orbit-coordinate-merging proof contains further original-trajectory and other-coordinate claims that remain outside this specialized formal chain.

Lean4.35.0 (`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`), mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, one thread per module. Exact real/rational finite identities, no finite precision or solver premise. No sorry, custom axiom or native_decide in the completed sources. Parent independent clean replay remains separate. Original frozen five-column sources/packet/manifests are unchanged. Fresh four-column and profile-neighborhood results are separate verification tasks.

Replay:

```sh
bash code/6columns/square_profile_8_7_0_4/check_lean.sh
```

[Manifest](../../../results/6columns/square_profile_8_7_0_4/LEAN_SOURCE_MANIFEST.json):17 local Lean modules,23 pinned files, SHA256 `b5a4ae3c70d92005d9d9a3505be705e0c9f06ae45240beb7a5ffaac40dad8f47`. Mathematical sources and canonical driver are frozen. Logs/objects remain under .work; UTC start/exit events are recorded in Agent3 provenance.

## Parent independent fresh rebuild

Recorded **2026-11-16 08:14:09 UTC**. The complete isolated fresh replay passed from **2026-11-16T07:38:03.018219+00:00** to **2026-11-16T07:39:33.300315+00:00**; all23 frozen file hashes matched. Final axiom lists remained standard3axioms. [Replay record](../../../results/6columns/square_profile_8_7_0_4/ROOT_REBUILD.json). No frozen source, packet or manifest changed.
