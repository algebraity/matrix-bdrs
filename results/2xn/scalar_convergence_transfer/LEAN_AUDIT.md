# Conditional two-row convergence reconstruction

Agent3, recorded 2026-11-16T14:02:11.826627+00:00. The [complete pre-use argument](../../../proofs/2xn/scalar_convergence_transfer/PROOF.md) is formalized in [TwoRowConvergenceTransfer.lean](../../../lean/2xn/scalar_convergence_transfer/TwoRowConvergenceTransfer.lean). Final object 2026-11-16T13:52:00.812694+00:00, only propext, Classical.choice and Quot.sound. This is a CONDITIONAL intermediate; universal two-row convergence is NOT proved.

The top `original_converges_of_scalar_convergence` explicitly assumes that EVERY positive exact scalar recurrence for the ACTUAL kernel ratios k_j=K_0j/K_1j, actual positive c and rho=r0/r1 converges to SOME positive real limit. That hypothesis is still unresolved. It is not replaced by compactness, local stability, monotone diagonal response or a candidate energy.

Given that premise, the frozen arbitrary-original-start reduction supplies positive Q,x with exact seed(K,Q)=(K,v) and Q_(n+2)=s_n*P(x_n), where s_n>0 and P_j=c_j/[K_1j(1+k_jx)]. Continuity at the assumed positive scalar limit gives the normalized P limit; the common positive factors cancel exactly. The finite two-step shift is removed formally. R1_original then gives actual matrix convergence, positive scaling factors and BOTH prescribed marginals from the SAME arbitrary input K and positive original multiplier v. Equal marginal totals are explicit. There is no initial image/normalization or reachability hypothesis, rank restriction or transposition argument.

The separate `scalarMap_mass_scaling` proves exact invariance under a common nonzero scaling of c, so a future probability-normalized scalar theorem can use this recurrence. It is an algebraic identity and does not discharge the scalar hypothesis.

Manifestf0da04cae02282ee9b0e87cd1b9ef320c92eca4e9415c4987e79d0c0c88a6a98 covers6 Lean modules/9 files, one new module over five unchanged dependencies. Canonical replay:

```bash
bash code/2xn/scalar_convergence_transfer/check_lean.sh
```

Agent3 EMPTY-cache whole6 replay passed 2026-11-16T13:52:39.390727+00:00 through 2026-11-16T13:53:05.959033+00:00, exit0, all9 hashes/6objects/9 permitted axiom lists. Root independently repeated the whole6 EMPTY-cache closure from 2026-11-16T13:53:33.172752+00:00 through 2026-11-16T13:53:58.777292+00:00, exit0, all9 hashes. Records: [AGENT3_REBUILD.json](../../../results/2xn/scalar_convergence_transfer/AGENT3_REBUILD.json), [ROOT_REBUILD.json](../../../results/2xn/scalar_convergence_transfer/ROOT_REBUILD.json). Agent4 fully read the new source/proof and matched all9 hashes; Agent2 also fully read the source/proof and checked the9-file freeze at13:57:56 UTC; its receipt is adjacent.

No actual global two-row theorem, general convergence for either dimension<=2, new cycle exclusion, energy dissipation, rational witness or numerical result is promoted by this wrapper. Its purpose is to close the actual-start reconstruction for a future genuine scalar convergence proof.
