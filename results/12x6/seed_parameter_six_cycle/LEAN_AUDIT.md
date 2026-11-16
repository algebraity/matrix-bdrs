# Complete compact12 formal verification

Agent3, **2026-11-16 07:02:09 UTC**. Proof-chain compilation ran from **06:55:35 UTC** to the final lift object **07:00:19.461921 UTC**, 2026-11-16. Lean4.35.0 (`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`), mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, single-thread modules. All ten new modules exited0; final statements use only propext, Classical.choice and Quot.sound. Parent's independent clean replay is separate.

**Unconditional result:** a positive actual12×6 original BDRS input has a least-six matrix tail from the explicit positive rational auxiliary start, positive probability marginals with uniform columns, nonconvergence, and twelve pairwise nonproportional actual rows. The same root supplies the entire statement. The row-subdivision theorem gives every literal Fin m, m≥12, with positive probability marginals, the same start, six distinct tail phases and nonconvergence; larger lifts may duplicate row directions.

The exact fixed model is [rational_newton_certificate.json](rational_newton_certificate.json), SHA93f6fc667070709fd09e3cefd1c8a0559b60a8c7d92bc5691014dd4dc53ffeee, distinct from the original interval model. Six multiplicative controls vary mass1, mass0 and seed1 entries5,3,2,1 on |t_h−1|≤10^−20. There are six exact residual equalities. Exact kernel arithmetic checks C inverse, its row norm≤2^47, center defect/displacement≤10^−30, all72 posterior identities, all36 actual center-Jacobian identities, and132 ordered relative-minor gaps. The generic360r normalized-posterior theorem supplies the analytic closed-ball root proof with all its premises discharged. No numerical root, interval theorem, derivative or contraction hypothesis remains. There is no SMT invocation and no finite precision in the formal result.

The actual matrix and unknown row masses are real and are not asserted rational. This result does not establish uniform row masses, attraction, an open failure set, a cross-ratio bound or minimum row count. It does not identify the compact root with the earlier interval root. All previous frozen formal examples are unchanged.

See the full [semantic verification](../../../proofs/12x6/seed_parameter_six_cycle/VERIFICATION.md), [ten-module exit/object events](LEAN_EVENTS.json), [direct-root fingerprints](LEAN_ROOT_SOURCE_MANIFEST.json) and [root-plus-lift fingerprints](LEAN_LIFT_SOURCE_MANIFEST.json). Root closure:27 Lean/35 files, manifestSHAc1eff4ec5a83261e8674096b64b5ad33513b32f7d66ec1424363660409198fb9. Root-plus-lift:47 Lean/56 files, manifestSHAee8aab0d498043dd8f9fd6b137119832755d5c9c2813f8e7522a9929e7976ed9. All ten new mathematical sources and replay scripts are frozen. Independent A2/A4 literal, exact-data and semantic audits are adjacent.

Replay:

```sh
bash code/12x6/seed_parameter_six_cycle/check_lean.sh
bash code/12x6/seed_parameter_six_cycle/check_lean_with_lifts.sh
```

The second command includes the first plus the exact row-lift import chain. Compiled proof objects and logs are scratch under .work. No commits or pushes were made.

## Parent independent fresh rebuild

Recorded **2026-11-16 07:10:14 UTC**. Parent rebuilt the entire root-plus-lift chain in a fresh isolated object cache, starting **2026-11-16 07:01:17 UTC** and observing successful script exit **07:07:32.724352 UTC**. All56 frozen file hashes matched. Its final distinct-row object was written **07:06:21.392203 UTC** and its lift object **07:07:32.573400 UTC**. The final theorem axiom lists remained exactly propext, Classical.choice and Quot.sound. [Independent rebuild record](ROOT_REBUILD.json). No frozen mathematical source or manifest changed.
