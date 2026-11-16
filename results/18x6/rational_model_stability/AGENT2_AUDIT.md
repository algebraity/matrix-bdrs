# Agent 2 independent 18-row stability audit

- Shape: 18 by 6; period six.
- Source/model audit: full stability and parameter-refinement source read,
  followed by independent 250-digit directed interval replays on
  **2026-11-16 03:47:31–03:47:32 UTC**.
- Exact same-model audit: **2026-11-16T04:04:17.699715+00:00–2026-11-16T04:04:17.709224+00:00**.
- Method: directed mpmath intervals for root/graph bounds; unbounded exact
  Fraction arithmetic for model identity, cube containment and stored bounds.
- Search variables/assertions: no search; six root controls and 25 Riccati
  graph coordinates are checked by the existing contraction certificates.
- Verification: **PASS**. Complete Lean stability and nonlinear persistence
  are separate from this audit.

The refined packet changes only the six free physical seed/mass coordinates.
Its fixed q, all uncontrolled seed entries, the positive column factor,
target, alpha and original auxiliary start match the source model exactly.
For each free coordinate, old t equals the stored positive center times
new t. The entire refined radius-10^-100 cube lies strictly inside the
old unique-root cube. Consequently its exact root is the same physical
source root, rather than a nearby rounded model.

The current-first monodromy formula, normalized log derivative, Riccati
residual and derivative were checked against the analytic recurrence.
The graph has the form previous=H current and therefore identity current
projection. The directed bounds prove ||G||_infinity<1/20 and
||U^-13||_infinity<1/2. These give five contracting graph modes and five
expanding quotient modes in an equivalent norm. They supply the hypotheses
of the [analytic actual-input application](../../../proofs/18x6/open_matrix_failure/PROOF.md).
They do not assert an attracting cycle or an open set of bad starts.

Pinned packet hashes:

- Source: `e2d7735a0aa13a018271361a81bba74497026edc6a279cbd280fcd38cdeb2807`.
- Refined root: `b065ec177ec712c0913c5051c1adae9dfbd8dba8526bc2e81b61d9c2c6363b0c`.
- Stable graph: `5a6e2213203a728b36eb3c4aab21bc44bbe423b550415cd7211cff4f47748250`.

Reproducers:
[stable graph checker](../../../code/18x6/nondegenerate_cycle/check.py),
[independent quotient root checker](../../../code/mx6/seed_parameter_six_cycle/check.py).
The full physical model and its distinct status from the other 18-row
model are retained throughout.
