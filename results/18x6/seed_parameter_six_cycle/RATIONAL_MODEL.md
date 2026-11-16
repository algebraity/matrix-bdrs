# Independent audit of the second rational-Newton 18-row model

- Recorded: **2026-11-16 03:31 UTC**.
- Agent: 1 compact exact data; 2 full model/checker audit;
  Agent 4 independent analytic bound audit.
- Shape: **18 by 6**, three full six-row orbits.
- Exact parameters: [rational_newton_certificate.json](rational_newton_certificate.json),
  SHA256 `e2d7735a0aa13a018271361a81bba74497026edc6a279cbd280fcd38cdeb2807`.
- Six variables/equalities, normalized radius **10^-20** about ones.
- Precision: exact Fraction arithmetic; no interval or floating-point premise.
- Independent raw-quotient checker replay: **03:28:44.719619–03:28:44.858556 UTC**.
- Independent posterior-covariance Jacobian replay:
  **03:30:38.540536–03:30:38.683927 UTC**, all rational bounds pass.
- Finite bounds: preconditioner norm≤2^25, center Jacobian defect and
  displacement<10^-30; all153row pairs separated on the rational box.
- Formal verification: **complete Lean root existence and actual original
  nonconvergence compiled at 04:10:28 UTC on 2026-11-16; the strengthened
  distinct-row top compiled at 04:10:43 UTC**, with only standard axioms.
  Agent 2 independently audited the full source semantics and exact data.

[The complete second-model proof](../../../proofs/18x6/seed_parameter_six_cycle/RATIONAL_MODEL.md)
combines exact finite rational checks with the universal derivative bound
in a complete Lean proof of a positive root and actual original six-phase
nonconvergence. The top theorem also proves all 18 actual row directions
are distinct; it assumes no external root or interval certificate.
The rounded fixed data define a nearby second model, not the original
250-digit interval root. Its parameter root is not asserted rational.

Formal sources: [Root18](../../../lean/18x6/seed_parameter_six_cycle/Root18.lean),
[DistinctCounterexample18](../../../lean/18x6/seed_parameter_six_cycle/DistinctCounterexample18.lean).
See [Agent 2's independent semantic audit](AGENT2_LEAN_AUDIT.md).
Conditioning and nonlinear actual-input robustness retain separate
verification statuses.
