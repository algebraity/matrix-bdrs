# Exact coordinate-pair contraction in the complementary family

The [seven-section proof](../../../proofs/3x3/circulant_cycle_convergence/TRANSVERSE_CONTRACTION_AND_FIXED_LABEL_CONVERGENCE.md),
SHA256 `6b9e65e895c46379358bc436108d881e49217ac49d08b689cbfbae7c58f4aa6a`,
was written by Agent4 before use on 2026-11-17 UTC. For the actual
uniform-target map of `K=J-aI`, every `a in [0,1]`, it proves a quarter
contraction of the smaller-coordinate log gap and an exact scalar
envelope for **any chosen coordinate pair**, uniformly in the third
input. The smaller-pair estimate gives a common norm contraction of
`5/6` on each block with a fixed largest output label. The same proof
derives convergence under eventual constancy of that label.

Full independent mathematical and physical-scope reviews pass:
[Agent2](AGENT2_TRANSVERSE_FIXED_LABEL_AUDIT.json),
[Agent3](AGENT3_TRANSVERSE_FIXED_LABEL_AUDIT.json), and
[root](ROOT_TRANSVERSE_FIXED_LABEL_AUDIT.json), the last recorded at
06:04:35 UTC. The proof is analytic; no solver, finite orbit,
numerical estimate, interval control or specialized compiler was used.

The later [whole-family proof](../../../proofs/3x3/symmetric_complement_convergence/PROOF.md)
uses the any-pair envelope to construct an invariant contracting pair
tube through all subsequent label switches. Its full global conclusion
requires that additional norm, five-state and compact-limit argument.
The component here supplies neither a general three-column theorem nor
a specialized Lean certification.
