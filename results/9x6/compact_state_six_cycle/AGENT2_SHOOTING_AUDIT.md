# Agent2 compact nine-by-six exact model and Newton audit

**PASS.** Exact independent audit started **2026-11-16 09:43:28.701934
UTC** and stopped **09:43:29.050942 UTC**. Shape9×6, period6,
thirty shooting controls, radius10^-20. Fixed positive rational K/r,
probability marginals and uniform c6. No SMT solver, solver assertions,
floating-point or interval-library premise is used by these finite
checks. Concrete Lean closure is separately tracked.

Immutable inputs:

- [Shooting](shooting_packet.json):
  `9d9561b216af1b1f9e9e202d0d339760d7847778a7f6093540f1a72d7d94fbba`.
- [Compact state](interval_certificate.json):
  `5e8b5fd28587fbc0b1664c2f59bcb273a52d1bab192e9ce609b47d744a7ff492`.
- [Independent center](AGENT4_DYADIC_CENTER_PACKET.json):
  `19e42bbc526e8e34c76618678159712d7ff4d28d4681e280194f95f51981e95f`.
- [Independent rounding](AGENT4_ROUNDING512_PACKET.json):
  `e8e5e319bdb8fc722474e32f13a538ca1ff558c574195106c0d14b6edad0eb60`.

[verify_packet_norm.py](../../../code/general/periodic_state_multiple_shooting/verify_packet_norm.py),
SHA256 `0d4fb4142d752ce679eea2cefa146352c183637c60b9413c8cd15f77b6840c84`,
is a new norm-parameterized copy of the previously audited independent
selector/Fraction-interval verifier; the frozen compact10 source57eb
was not edited. It imports no exporter or other checker.

All324 row posteriors,324 column posteriors and30 calibrations were
rebuilt from physical posterior masses. Every900-entry C/J/E array
matches the independent packets using full directional selectors.
All512-bit probabilities/H intervals,64-bit approximation bounds,
probability sums and30 calibration bounds pass exactly. The actual
C norm is below256, center defect below10^-14, and generic entry
error4delta+252epsilon below10^-10. Full30-column Newton factor gives
kappa17265631/9765625000000<1/2 with displacement<10^-30. The root
control error is<2*10^-30. Every phase pair is separated on the
whole cube; all ten phase0/5 ratios are within10^-38 of the SAME
compact state centers, giving strict containment in its uniqueness
cube. See [the full exact replay](AGENT2_SHOOTING_PACKET_AUDIT.json).

Both250-digit state algorithms independently passed:
[raw](AGENT2_RAW_REPLAY.json) and
[posterior](AGENT2_POSTERIOR_REPLAY.json), mpmath1.4.1.
[Exact elimination plus full minor expansion](AGENT2_EXACT_MATRIX_CHECK.json)
prove rank6 and36 nonproportional row pairs for K; positive column
recentering preserves both for actual M.

The full arguments are
[PROOF](../../../proofs/9x6/compact_state_six_cycle/PROOF.md),
[MODEL_IDENTITY](../../../proofs/9x6/compact_state_six_cycle/MODEL_IDENTITY.md)
and [ROOT_IDENTITY](../../../proofs/9x6/compact_state_six_cycle/ROOT_IDENTITY.md).
They prove actual positive root-dependent M/start, all original
updates and least-period-six nonconvergence. No rational actual
input/start, old7018 root identity or stability transfer is asserted.
