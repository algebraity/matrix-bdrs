# Agent3 analytic audit of the compact ten-row model

Full source review recorded **2026-11-16 09:37:07 UTC**. Read all three complete analytic texts, with the generic original realization, Newton and shooting bounds already independently Lean-compiled. Semantic audit **PASS**. The nine new concrete Lean modules have individually compiled; the full canonical replay is running before source freeze.

The exact fixed physical data are the separate compact rational kernel and marginals92e2cd36, with ten rows, six columns, positive probability r and uniform c=1/6. Shooting52ee0e85 uses six positive rational direction centers and thirty free phase multipliers. All actual row denominators factor through exact positive row probabilities; actual gradients factor through the corresponding column probabilities; the calibration prefactor gives precisely the actual normalized next direction. It does not assume that the rounded centers solve any phase equation. Current, previous and next selectors use the intended cyclic /5 indexing, with column5 fixed at one.

The complete formal variant uses the safe8000r ENTRY bound, not the sharper analytic400r. With N128, S1e−6, e0=1e−10 per entry and radius1e−20, the required thirty-column factor gives κ=3378907/2441406250000<1/2. The finite C/Jhat/E identities, P512/H probability intervals and calibration errors are exact; no numerical inverse or directed-interval existence is assumed by the shooting proof. The Banach solver contraction supplies a true root and differs from attraction of the BDRS return map.

The actual-original construction M=Kdiag(phase0), v=phase0/phase5 follows the already complete generic current-first realization. All six normalized directions are separated throughout the cube; equality of actual matrix phases would identify their positive right factors and contradict that separation. Least matrix-tail period six and nonconvergence follow, while the auxiliary scalar itself need not be periodic.

The independently audited analytic rank6 and ten row-direction distinctions follow under positive column scaling but are not yet explicit conclusions of the base Lean top. Likewise the stronger displacement<2e−30 and the92e2 state-root identity remain separate formal tasks: the generic formal existence theorem itself returns the root in its stated radius1e−20 cube. The analytic identity correctly uses the stronger Banach displacement and strict inclusion into the same-physical-model uniqueness box; equal K/r alone is not used. No identity to the earlier037d72 model, hyperbolicity, attraction, stability or openness transfer is asserted.

Root existence, exact physical model and all-time original nonconvergence arguments are sound. No new solver run is used by this audit. Exact integer/real symbolic verification, period6, shape10×6, thirty phase controls and the full relative cube are the relevant metadata. The full canonical command is `bash code/10x6/compact_state_six_cycle/check_lean.sh`; its final source manifest and independent replay status are separate records.

Read fingerprints:

- [PROOF.md](../../../proofs/10x6/compact_state_six_cycle/PROOF.md): `43b5d5252dad003295e94eddd1fc406b635815bcf089803b557c46e4410881bf`.
- [MODEL_IDENTITY.md](../../../proofs/10x6/compact_state_six_cycle/MODEL_IDENTITY.md): `afa050a5c5e4c92e26bcbb1889d45c1a9221111868a187954b5a71dfd4fcee3e`.
- [ROOT_IDENTITY.md](../../../proofs/10x6/compact_state_six_cycle/ROOT_IDENTITY.md): `8b5e8efb78f6924fa3237d26773d080b15b66f476f7e6ddcab87e5b8b6da78d4`.
