# Agent2 independent compact ten-by-six model and Newton audit

**Status:** PASS, exact finite data and full analytic model/root bridge.
Concrete literal Lean work remains separately tracked.

- Size10×6; period6; ten-state return formulation and thirty shooting controls.
- Fixed K,r,c and centers: exactly the linked JSON packets below. Positive
  rational probability marginals, uniform c=1/6; control radius10^-20.
- Exact audit started **2026-11-16 09:31:17.107548 UTC** and stopped
  **09:31:17.537175 UTC**. Unbounded integer/Fraction arithmetic; no solver,
  solver variables or assertions. No floating-point premise.
- State certificate92e2cd36 is a separate rounded physical model from037d72.

## Immutable inputs

- [Shooting packet](shooting_packet.json):
  `52ee0e8531031ef93a2884839d29973bc8d0351517b44e26747be7138f099b2c`.
- [State certificate](interval_certificate.json):
  `92e2cd36d92ba6fa61fca6c5992c611684689e3bed5428019f264f734cec49a4`.
- [Agent4 center packet](AGENT4_DYADIC_CENTER_PACKET.json):
  `56b324b1441142822031096a77da12105fcccd9958b90d77c43ebebb8c22429b`.
- [Agent4 rounding packet](AGENT4_ROUNDING512_PACKET.json):
  `6d99fce5744df7b594b1cfca532e44a45b205b47aa51632557427d4b284aa5bd`.

## Independent method and conclusions

[verify_packet.py](../../../code/general/periodic_state_multiple_shooting/verify_packet.py),
SHA256 `57eb05c04239aa7a2b60a08b7214b957d39ac95210de9187f9dece3e9277abcc`,
imports no production/exporter/checker module. It reconstructs360 row
and360 column probabilities from posterior masses, plus30 calibration
factors. It contracts the full directional selectors to reconstruct
all900 dyadic Jacobian entries, then every900-entry C/J/E array.
All match the independent Agent4 packets exactly.

It checks every512-bit rounding and Fraction-interval H enclosure,
all coarse64-bit posterior bounds, calibration error<10^-38 and
the physical probability sums. The actual C norm is below64, its
center defect below10^-14. The formal-reuse estimates128,10^-6,
entry error10^-10, variation8000r give
kappa=3378907/2441406250000<1/2 and center displacement<10^-30.
Every phase pair is separated on the entire control cube. Exact
phase0/5 center ratios<10^-38 and root displacement<2*10^-30 put
the shooting state strictly inside the compact state's uniqueness cube.

The generic exporter and Agent4 builder were also read completely.
The former's approximate numerical phase/inverse construction is
guidance: the exact physical/calibration/defect checks supply the
mathematical premises. No numerical inverse or exact center orbit
is assumed. The latter's integer scales, H denominator signs,
selector indices and full entry-error factor match the generic proofs.

Both250-digit state algorithms independently passed; records are
[raw](AGENT2_RAW_REPLAY.json) and
[posterior](AGENT2_POSTERIOR_REPLAY.json), with mpmath1.4.1.
[An independent exact matrix replay](AGENT2_EXACT_MATRIX_CHECK.json)
proves rank6 and45 nonproportional row pairs. Its elimination rank
is checked again by a complete signed six-minor expansion.

The full analytic arguments are
[PROOF.md](../../../proofs/10x6/compact_state_six_cycle/PROOF.md),
[MODEL_IDENTITY.md](../../../proofs/10x6/compact_state_six_cycle/MODEL_IDENTITY.md),
and [ROOT_IDENTITY.md](../../../proofs/10x6/compact_state_six_cycle/ROOT_IDENTITY.md).
They use the generic
[shooting proof](../../../proofs/general/periodic_state_multiple_shooting/JACOBIAN_BOUND.md),
[center estimate](../../../proofs/general/periodic_state_multiple_shooting/GENERIC_CENTER_ENTRY_BOUND.md),
and fully formal
[original realization](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean).
These establish an actual valid-start failure for root-dependent real
M/start; no new stability, old-model identity, rational input or
uniform-row-marginal claim is made.
