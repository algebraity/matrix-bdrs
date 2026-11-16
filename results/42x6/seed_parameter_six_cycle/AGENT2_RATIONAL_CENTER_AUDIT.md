# Agent 2 independent exact compact-model center audit

- Shape: 42 by 6; period six.
- Audit interval: **2026-11-16T04:18:18.162868+00:00–2026-11-16T04:18:18.221842+00:00**.
- Parameters: the saved compact rational model and its six multiplicative
  controls; the center control vector is exactly one.
- Arithmetic: unbounded exact Fraction arithmetic, no floating point.
- Variables/assertions: no new search; six residual entries and 36 partial
  derivatives compared against saved exact arrays.
- Verification: **PASS** for every F0/J0/C entry and source/controls binding.
  Complete concrete Lean composition has its separately tracked status.

The independent formula normalizes seed-times-z on each ACTUAL orbit row.
It differentiates that normalized posterior by its covariance identity,
then sums with the actual weight divided by the orbit length. It does not
import the raw quotient center-system implementation or include private
zero-mass padded rows. Thus it independently checks the values to which
the padded formal model must be equated. All four requested compact
models share precisely the same J0 and C, as separately checked.

The [private padded-model Lean identity](../../../lean/mx6/rational_seed_parameter_certificate/PaddedOrbitModel.lean)
was read in full and independently audited: its positive posteriors are
well defined at every padded shift, its dummy center masses are exactly
zero, and its exact finite sum identity removes all dummy terms. The
final actual BDRS matrix and marginals retain only the positive Sigma rows.

Pinned compact certificate SHA256:
`52c88cf7a72a0f26cec655aeb1c34f9c74bf0e717a866a11e2501364ec42afd4`.
Saved center array SHA256:
`a3f5fdb22c40169b365a88347ce060d4ab472a0ab10c3dccdaca0deb78d29a96`.
The compact rational model is distinct from the earlier interval-source
root and from the compact18 proper-block padding model.


## Complete literal and source-composition audit

Exact source parsing passed **2026-11-16T04:21:17.857322+00:00–2026-11-16T04:21:17.906125+00:00**.
The q, periods, radius, padded seed centers, weight centers, seed/mass
controls, saved input z and target all match the compact model packet.
All **252** private posterior entries were
independently normalized and matched exactly, including dummy shifts.
Every saved residual, Jacobian and preconditioner entry agrees with the
model; the shared D*C=I identity was independently checked in Fraction.

The complete NormalizedNewton42, CenterIdentity42, CenterPacket42
and CertifiedRoot42 source composition was read. The normalized model
equals the actual positive orbit residual, the center identities identify
the correct six equations and all 36 derivatives, and the unconditional
root theorem discharges every finite hypothesis of ModelRoot. The final
counterexample uses the same root and retains **42 actual
rows**. Its private calculation has 42 padded rows;
the dummy terms contribute zero and are not BDRS rows.

This semantic audit passes independently of the compilation outcome,
which has its own formal verification record. The current root top
certifies actual nonconvergence and distinct matrix phases; row-pair
nonproportionality has the separate exact certificate until included in
a further formal top. Source fingerprints are pinned in the
[requested-shape manifest](../../mx6/rational_seed_parameter_certificate/AGENT2_REQUESTED_SHAPES_MANIFEST.json).
