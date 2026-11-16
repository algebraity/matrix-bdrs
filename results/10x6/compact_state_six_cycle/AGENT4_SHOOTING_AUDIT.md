# Agent4 independent compact ten-by-six data audit

Recorded2026-11-16 09:29 UTC. **PASS** for the fixed-rational model,
both directed state-root replays, and the exact thirty-variable shooting
and integer-rounding calibration. This is a separate compact model from
the earlier037d72c3 ten-by-six input.

The state certificate SHA256 is
`92e2cd36d92ba6fa61fca6c5992c611684689e3bed5428019f264f734cec49a4`;
the shooting packet is
`52ee0e8531031ef93a2884839d29973bc8d0351517b44e26747be7138f099b2c`.
The positive normalized K and probability r agree exactly between the two
packets. All six column masses equal1/6. K/r are fixed rationals; the
actual input and start still depend on the proved real state root.

The raw forward quotient derivative checker passed at250 decimal digits
09:26:18.642687–.983713 UTC. The independent posterior/log-monodromy
checker passed09:26:18.649993–.891187 UTC. Both establish a strict
contraction/self-map in the ten-dimensional multiplicative pair cube of
radius1e-20 and all15 current-phase separations. See
[AGENT4_RAW_REPLAY.json](AGENT4_RAW_REPLAY.json) and
[AGENT4_POSTERIOR_REPLAY.json](AGENT4_POSTERIOR_REPLAY.json).
Their current-first original realization is covered by the separately
fully audited generic theorem; this replay is not dynamical-attraction
or stability certification.

The new [independent exact packet auditor](../../../code/general/periodic_state_multiple_shooting/independent_packet_audit.py)
imports no production model, exporter, search module or other checker.
It reconstructs every actual row and column posterior from the fixed
physical K/r and the six rational phase centers. All720 p/w entries,
30 normalized-output calibrations, normalization identities and center
defect less than1e-38 agree exactly with the shooting packet. It builds
the full900-entry dyadic center derivative Jhat at Ahat=1, the full
900-entry residual I−C Jhat and all integer scalings. C has infinity
norm below57, hence below the formal bound128; the center dyadic defect
is below1e-6.

The additional immutable packets are:

- [AGENT4_DYADIC_CENTER_PACKET.json](AGENT4_DYADIC_CENTER_PACKET.json), SHA
  `56b324b1441142822031096a77da12105fcccd9958b90d77c43ebebb8c22429b`;
- [AGENT4_ROUNDING512_PACKET.json](AGENT4_ROUNDING512_PACKET.json), SHA
  `6d99fce5744df7b594b1cfca532e44a45b205b47aa51632557427d4b284aa5bd`.

The P512 packet clears each positive K row and each phase input by a
positive integer scale, rounds the exact row posteriors to512 bits and
forms integer mass-weighted H sums. Every H lower endpoint is positive.
Signed integer interval products give all p/w64 errors at most2^-48 and
all30 A intervals within1±1e-38. The companion proof
[POSTERIOR_ROUNDING_BOUND.md](../../../proofs/general/periodic_state_multiple_shooting/POSTERIOR_ROUNDING_BOUND.md)
applies with ten rows and six columns; no huge exact gradient denominator
is needed for these finite comparisons.

The selector-generic center-entry bound is
`4*1e-38 + 280*2^-48 < 1e-10`. With dimension30, Jacobian-entry variation
8000r, Cnorm128, dyadic defect1e-6, radius1e-20 and center displacement
1e-30, the correctly dimensioned contraction is
`3378907/2441406250000 < 1/2`. The strict self-map inequality holds.
All15 phase pairs remain separated on the entire thirty-control cube.
Full exact audit/export passed09:27:26.243384–.584804 UTC; see
[AGENT4_SHOOTING_PACKET_REPLAY.json](AGENT4_SHOOTING_PACKET_REPLAY.json).
Solver variables/assertions0; arithmetic is unbounded integers/Fractions.

The checked finite data satisfy the generic analytic Newton prerequisites.
Complete model/root application and concrete Lean binding are separate
records. No same-root identity with the ten-state certificate or older
037d72c3 model, stability, openness, rational-start or integer-input claim
is presumed. All earlier five-column packets and scripts remain unchanged.

The later [complete analytic audit](AGENT4_ANALYTIC_AUDIT.md) separately
checks the model/root application and the quantitative identity with the
compact92e2 ten-state root. The [formal source audit](AGENT4_LEAN_AUDIT.md)
checks the unconditional literal Lean counterexample, keeping that
same-root identity outside its base formal scope.
