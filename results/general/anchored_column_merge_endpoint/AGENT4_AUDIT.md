# Agent4 full anchored endpoint and residual-bound audit

Recorded **2026-11-16T10:51:41.762148+00:00**. Complete read of all four sections of
[PROOF.md](../../../proofs/general/anchored_column_merge_endpoint/PROOF.md),
SHA256 `3c62f864c866ef3aca833eebfe1bc17a1ca8ab19eafe02f6acdcfea2f7a85200`: **PASS**. This is an analytic audit and an exact
constant check, with no new endpoint, root solver or exclusion query.

For every positive input, the proposed normalized weights really sum to
one and express D_h/D_g as a positive weighted mean of the physical
ratios K_ih/K_ig. Monotonicity of log therefore gives the claimed
input-independent omitted-image bound delta. At a six-return trial,
both returned components are actual images; their coordinate residual
bounds consequently control the two initial omitted coordinates by
delta+e. The actual first image has bound delta without an e term.

The targets are specified on the retained coordinates plus a common
zero anchor. Their difference ranges contain zero. Adding the omitted
coordinate enlarges each range by at most its absolute value. This
proves A<=A0+2delta+5e and B<=B0+2delta+6e, including all coordinate
error contributions. Applying the previously fully audited return
sharpening to the ACTUAL first image uses E=0 and E5<=2e; it gives
20A+8B+2e. Exact substitution independently regenerates coefficients
(20,8,56,150), and shifting to the zero-filled target center adds
(0,0,1,1). The previous initial vector also satisfies the final bound.
See [AGENT4_CONSTANT_CHECK.json](AGENT4_CONSTANT_CHECK.json).

At the exact duplicate-column/equal-mass endpoint every periodic
phase has q_h=q_g=1. Summing those physical columns and marginals
preserves all row denominators and the normalized output coordinates.
The inverse operation is the already proved positive column split.
The reduced anchor change y_j-y_h, the equal-half endpoint masses and
the row normalization are all correct. The omitted target coordinate
has no incompatible old value imposed on it. At exact gap/residual
zero, all three complete reduced directions are indeed prescribed.

The source and gauge discussion matches the complete
[anchored-guidance source audit](../anchored_column_guidance/AGENT4_AUDIT.md):
55 variables/17 equations at12x5, all9 retained anchors and the entire
six-return system. Kernel/marginal data stay fixed during each map
evaluation. The final rational-data correction RELEASES those anchors;
a subsequently certified point carries no exact target-preservation
claim without a separate check.

All constants are uniform only subject to the displayed delta/e and
target premises. A printed numerical residual is not certified, delta
can vary along a physical search path, and no kernel/mass compactness,
periodic existence, failed-search exclusion or smaller-shape theorem
follows. The result remains an analytic conditional bound; specialized
Lean coverage is separate. Precision is exact integer/range algebra,
period6, arbitrary positive m-by-n data with n>=3; no solver and zero
new solver variables/assertions.
