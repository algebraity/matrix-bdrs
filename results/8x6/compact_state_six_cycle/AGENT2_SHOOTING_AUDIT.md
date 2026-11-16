# Agent2 compact eight-by-six independent exact audit

**PASS.** Exact audit **2026-11-16 10:14:05.038083–10:14:05.324317
UTC**; shape8×6, period6, thirty shooting controls, radius10^-20.
Unbounded integers/Fractions, no SMT solver, assertion count,
floating-point or interval-library premise for the finite Newton
checks. Concrete literal Lean closure is separately tracked.

Immutable source packets:

- [Shooting](shooting_packet.json):
  `a925d8c4eea2d9cc14e4d185a72880ae1b0f34020de88e57af1645f52d398bf9`.
- [Compact state](interval_certificate.json):
  `c254b3dfad84efccec8aa817f4d9cb634dff663bed56e29e4a43ae2e5c8fa35a`.
- [Agent4 center](AGENT4_DYADIC_CENTER_PACKET.json):
  `3831ba5b6a340477f2afa8c35116c70b1f517308c4bb9e17339056e0db1e0945`.
- [Agent4 rounding](AGENT4_ROUNDING512_PACKET.json):
  `fe45c5717b9481baa1be5fe5a83bf39efe768f1e91e89dae896e94e260e9c1d5`.

[verify_packet_norm.py](../../../code/general/periodic_state_multiple_shooting/verify_packet_norm.py),
unchanged SHA0d4fb414, independently reconstructs288 p,288 w,30 A,
every900-entry C/J/E array and all P512/H bounds. Physical
probability/calibration identities, dyadic errors and exact center
defect pass. N256, entry4delta+224epsilon<10^-10 and full30-column
factor give kappa17265631/9765625000000<1/2, center displacement
<10^-30 and root displacement<2*10^-30. All fifteen phase pairs
are separated; every phase0/5 center ratio is within10^-38 of the
SAMEc254 ten-state centers, giving strict uniqueness-cube containment.

Both250-digit state algorithms independently pass:
[raw](AGENT2_RAW_REPLAY.json), **10:14:05.071137–10:14:05.383665 UTC**,
and [posterior](AGENT2_POSTERIOR_REPLAY.json),
**10:14:05.086812–10:14:05.320106 UTC**, mpmath1.4.1.
[Exact fixed-matrix replay](AGENT2_EXACT_MATRIX_CHECK.json),
**10:14:05.050131–10:14:05.095438 UTC**, proves rank6/all28 row pairs.

Full texts are
[PROOF](../../../proofs/8x6/compact_state_six_cycle/PROOF.md),
[MODEL_IDENTITY](../../../proofs/8x6/compact_state_six_cycle/MODEL_IDENTITY.md)
and [ROOT_IDENTITY](../../../proofs/8x6/compact_state_six_cycle/ROOT_IDENTITY.md),
sent to Agents3/4 before final promotion. They imply actual valid-start
least-period-six failure with real root-dependent M/start and fixed
rational probability marginals/uniformc6, not rational actual input,
stability or original9f98 root identity.

Separate whole-cube
[reciprocal-rank check](AGENT2_PHASE_RANK_CHECK.json) and
[conic-extension prerequisites](AGENT2_CONIC_EXTENSION_CHECK.json)
also passed at10:14:05, certifying rank6, all six plane-exclusion
minors, explicit extension mass/margins and source contrast<2^204.
Their application/analytic scopes are separately recorded.
