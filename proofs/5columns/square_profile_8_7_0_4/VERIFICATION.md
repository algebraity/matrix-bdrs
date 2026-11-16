# Full integer SOS point and closed marginal threshold: Lean verification

Agent3, recorded **2026-11-16 07:22:46 UTC**. Literal compile began **2026-11-16 07:16:11 UTC**, final successful point object **07:17:12.234564 UTC**; final closed-threshold object **07:19:10.103139 UTC**.

**Complete formal result:** q=(256,128,1,16,1) with moving C4 columns/fixed last coordinate is excluded as an actual prescribed projective recurrence profile for EVERY positive m×5 kernel and positive row masses, with arbitrary positive phase gauges. Canonical column masses are (1/6×4,1/3). The closed marginal-strip theorem covers (a,a,a,a,1−4a) for 12288/181825≤a<1/4 and explicitly includes uniform5. No covariance, equal-total or probability-row-mass premise remains. This is a specified-pattern exclusion, not a general five-column period-four theorem or convergence theorem.

The frozen [integer packet](../../../results/5columns/square_profile_8_7_0_4/integer_witness.json), SHA256 `19b35ab3ae89f672b3792cd577e4ab90efa79e7bec74f2153c74ae56e696300d`, has Y=(7,184767,5,−19,6), Z=(262144,1,16,8192,16),20 strictly positive monomial-orbit weights and seven positive RAW square weights. There are no divisors or AMGM terms in this concrete certificate. This all-integer alternative is separate from the old rational packet6586 and its original rational square weights; no equality of packets is claimed.

[IntegerProfile5](../../../lean/5columns/square_profile_8_7_0_4/IntegerProfile5.lean) proves the ENTIRE actual numerator identity by ring for all real seeds, not a sample of seed values or an imported Boolean. Orbit weights are matched by cyclic exponent orbit to the core ordering. Positivity of every weight is checked in Lean. The exact canonical target dot is −108097/202753. The actual input z=(16384,1/16,1,512,1) satisfies Z=16z, and all twenty phase/input coordinate identities are checked against q. The generic weighted-square theorem then discharges the actual full phase exclusion; the explicit inverse-index recurrence statement has no polynomial or mixture premise left.

[IntegerMarginals5](../../../lean/5columns/square_profile_8_7_0_4/IntegerMarginals5.lean) proves the exact unnormalized target sum ΣY_j c_j Z_j/q_j=(12288−181825a)/128. It is nonpositive at the closed threshold and above. At the endpoint it is zero, and the positive monomial part makes EVERY positive row response strictly positive, so the weak-target formal criterion still excludes the profile. This integer threshold is different from the stronger analytic threshold of the older rational6586 vector. No stronger interval is silently transferred between packets. Fresh four-column, merged fixed-pair six-column and local-open-profile variants remain outside this frozen formal chain.

Lean4.35.0 commit `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`; mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`. All final axiom lists are exactly propext, Classical.choice and Quot.sound. No sorry, custom axiom or native_decide appears in the completed sources. Exact symbolic integer/rational arithmetic and real polynomial identities are kernel checked; no floating-point, interval or solver assertion is a proof premise. One thread per module, at most three Agent3 compiler jobs. Parent's independent fresh replay is separate. Sources and canonical drivers are frozen; proof objects and logs remain under .work. Full start/exit history is in [Agent3 provenance](../../../results/general/provenance/AGENT3.md).

There is no solver premise in this formal proof: the exact fixed packet uses5 seed variables,70 quartic monomials,20 orbit weights and7 square terms. Independent exact convolution/625-choice audits check the same identity; Agent4 independently parsed every literal and exponent-to-orbit association.

Replay:

```sh
bash code/5columns/square_profile_8_7_0_4/check_lean.sh
```

[Manifest](../../../results/5columns/square_profile_8_7_0_4/LEAN_SOURCE_MANIFEST.json):15 local Lean modules,20 pinned files, SHA256 `bc3c2114fcc7c07612bf9dda8ba1aabc377af6a3263f241aacd4d41e7cc80cfd`. First compilation exposed a simplifier-name ambiguity and a missing phase-index unfolding; both were fixed, and the final source exits0 with no extra axioms.

## Parent independent fresh rebuild

Recorded **2026-11-16 07:27:43 UTC**. Parent's fresh isolated full replay exited0 at **2026-11-16 07:22:57.528439 UTC**; every frozen file hash matched. Final top axiom lists remained exactly propext, Classical.choice and Quot.sound. [Independent replay metadata](../../../results/5columns/square_profile_8_7_0_4/ROOT_REBUILD.json). Frozen sources, packet and manifest are unchanged.
