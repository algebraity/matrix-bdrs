# Exact literal auxiliary multipliers for periodic direction profiles

Agent3, **2026-11-16 11:57:53 UTC**. The separate [OriginalCycleScalars.lean](../../../lean/general/auxiliary_log_drift/OriginalCycleScalars.lean) compiled at **2026-11-16 11:55:24.635397 UTC** with only propext/Classical.choice/Quot.sound. It extends the fully frozen/rebuilt [elementary KL/product core](../../../proofs/general/auxiliary_log_drift/ELEMENTARY_VERIFICATION.md), without changing any of its17 pinned files. The enlarged [manifest](../../../results/general/auxiliary_log_drift/LEAN_SCALAR_SOURCE_MANIFEST.json) pins17 Lean modules/20 files, SHA256 `3ade606f015f270ccd85d5e01eba15346d1d6c9b31dc7184c0209568d5963fcf`. Replay:

```sh
bash code/general/auxiliary_log_drift/check_cycle_scalars_lean.sh
```

The complete empty-cache17-module replay also passed, with exact process/hash/object evidence recorded below. Parent-independent added-module replay also passed, as recorded below. The only additional imported local proof over the core is the already frozen ProjectiveLift, plus the new scalar module.

The input is the exact positive actual phase sequence x indexed by natural numbers, with x0 the previous direction and x1 the current direction. The actual kernel K/r is positive and the existing scalar phase equations are

`S_K((x_(n+1))^2/x_n) = lambda_n*x_(n+2)`.

All lambda are positive, independently varying. The actual original seed is exactly the frozen `seed K x`: M_ij=K_ij*x1_j and literal initial auxiliary x1/x0. No arbitrary scalar normalization is inserted. The prefix P(N) is exactly product over0<=k<N oflambda_k.

`original_auxiliary_prefix` proves for every n,j the ACTUAL original auxiliary after update n+1 equals

`P(n+1)*x_(n+2),j/x_(n+1),j`.

The proof starts with the literal original update, then uses the already formal actual matrix entries and `step_from_scalings` to carry the current scalar into the next original auxiliary. Its indexn0 is the first original update; no assumed reachability or unknown gauge remains. The finite prefix recurrence P(N+1)=P(N)*lambda_N is exact.

If the positive direction representatives themselves are p-periodic, actual phase equations force lambda_(n+p)=lambda_n: the extrapolated input and right direction agree and one positive output coordinate cancels. This periodicity is derived, not separately assumed. The induction P(n+p)=P(p)*P(n) then yields

`v^(n+p) = P(p)*v^n` for the literal auxiliaries afterupdates n+p+1 andn+1.

`original_auxiliary_cycle_multiplier` proves that vector-coordinate identity for alln,j. `original_auxiliary_cycle_powers` proves exact powers P(p)^k at successive same-phase visits. `original_auxiliary_cycle_strict_growth` proves strict coordinatewise growth at those visits if P(p)>1. It asserts no adjacent-phase coordinatewise monotonicity. The formula works for every finite p; a zero-period or trivial constant case cannot satisfy a strict factor premise.

The finite-cycle core separately proves productlambda>1 for actual nonconstant projective cycles at equal positive marginal totals, with modulo-p and normalized clients. When applying both layers, the finite current phase0 corresponds to this natural profile's x1, and the previous phase to x0; the blocklambda0...lambda(p-1) has the same original update convention. The new scalar identity itself needs no local theorem or equal-total premise beyond the displayed actual equations. The conditional strict-growth theorem retains its explicit product premise.

Scope: arbitrary finite nonempty positive shapes, exact actual original start associated with the displayed periodic profile and all actual updates. Root-dependent actual M/start may be irrational. There is no new cycle-existence result. The compact7 numerical bound P(6)>2^22 and the stronger every-bad-trajectory convergence/drift dichotomy still need their distinct bindings; they are NOT promoted by this scalar module. Local compactness/attraction, stability and actual-input openness are unused.

Metadata: exact real/finite product algebra in Lean4.35.0, same read-only toolchain/mathlib and standard axioms as the core, one compiler thread; no sorry, extra axiom, native-decide or interval oracle. No solver/search variables/assertions or numerical precision. The [events](../../../results/general/auxiliary_log_drift/LEAN_SCALAR_EVENTS.json), peers and independent replay records distinguish concrete compilation from complete dependency coverage.

Agent3 complete isolated17-module replay **PASS**, final top **2026-11-16 11:57:32.758732 UTC**, exit0, all20 frozen files matched. [AGENT3_SCALAR_REBUILD.json](../../../results/general/auxiliary_log_drift/AGENT3_SCALAR_REBUILD.json) records its separate private cache and uniquely named Agent3 log. Parent-independent additional-module replay is recorded below with its exact reused-base scope.

ROOT_SCALAR_RECORD: parent-independent **PASS**, **2026-11-16T12:08:30.068463+00:00–2026-11-16T12:08:36.184858+00:00**, all20 frozen hashes matched3ade606f. Exact method: byte-verified freshly rebuilt15-module elementary core reused, then the two additional modules ProjectiveLift/OriginalCycleScalars independently compiled in a private cache; whole17-module canonical driver not rerun by parent. [ROOT_SCALAR_REBUILD.json](../../../results/general/auxiliary_log_drift/ROOT_SCALAR_REBUILD.json) records the unique root log. Both peer full source/hash audits pass.
