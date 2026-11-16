# The diagonal's Schwarzian sign does not transfer to the delayed map

Agent 4. Exact calculation recorded 2026-11-16 02:52:07 UTC.
Primary-source review checked Sacker's author manuscript and the
2025/2026 Ryals publisher records. No directly applicable complete
Bernstein/Schwarzian absolute-stability theorem was established.

For K=[[1,16],[1,1]], equal probability marginals, and previous row
ratio y=1/2, the actual two-row current-state map has G''(1/8)>0
and Schwarzian -800/27, although its diagonal is an increasing concave
Möbius function with Schwarzian zero. The tested states are inside
the eventual positive row-ratio interval. Thus the diagonal signs
do not establish membership of the actual current maps in the
positive-Schwarzian concave semigroup.

* Shape/data: one positive 2×2 kernel and equal probability marginals;
  no cycle or divergence is asserted.
* Exact region: fixed previous ratio 1/2, current ratio 1/8 and an
  open neighborhood with the same strict curvature/Schwarzian signs.
* Solver/variables/assertions: no solver query.
* Arithmetic: exact rational derivative jets through order three;
  no numerical approximation or interval computation.
* Verification: full analytic calculation plus standalone rational
  checker; independent audit requested, full Lean not claimed.
* Literature scope: prescribed one-dimensional compositions and
  scalar diagonal maps have different dynamics from the endogenous
  second-order BDRS recurrence. No source theorem is imported.

[Full note](../../../proofs/2xn/frozen_map_curvature_obstruction/PROOF.md).
[Exact checker](../../../code/2xn/frozen_map_curvature_obstruction/check.py).
[Certificate](certificate.json).
[Sacker metadata](../../../references/2xn/sacker_2010_semigroups/metadata.md).
[Ryals 2025 metadata](../../../references/2xn/ryals_2025_positive_schwarzian/metadata.md).
[Ryals 2026 metadata](../../../references/2xn/ryals_2026_sacker_revisited/metadata.md).
