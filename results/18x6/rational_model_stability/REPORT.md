# Certified stable/unstable splitting of the compact18 cycle

This certificate concerns **the separately fully Lean-verified compact rational model**. It proves a real stable graph
for the ten-dimensional, six-step projective monodromy: five stable and
five unstable modes, with the stable subspace projecting isomorphically
onto the five current coordinates. It is a saddle certificate.

* Shape/period: **18 by 6**, period **six**.
* Certification: **2026-11-16T03:44:59.403777+00:00–2026-11-16T03:45:00.088968+00:00**.
* Arithmetic: mpmath **1.4.1**, **250 decimal digits**, directed intervals;
  all centers and preconditioners used by the verification are rational.
* Parent source SHA256: `e2d7735a0aa13a018271361a81bba74497026edc6a279cbd280fcd38cdeb2807`.
* Parameter refinement: normalized radius **10^-100**, after recentering
  only the six free physical seed/mass parameters. The fixed q and every
  other seed remain unchanged. The entire recentered cube maps inside
  the parent unique-root cube, so this certifies the same physical root.
* Independent parameter check: the standalone raw quotient-rule verifier
  replays [parameter_certificate.json](parameter_certificate.json).
* Stable graph: **25** real Riccati unknowns/equations, graph radius
  **10^-70**, rational preconditioner, strict contraction/self-map.
* Verified bounds: stable forward infinity norm **<1/20** and unstable
  inverse **13th** power infinity norm **<1/2**.
* Solver: no SMT query or saved solver proof.
* Verification: independent full source/model audits and fresh graph/root
  replays passed for Agents2/4. See [Agent2](AGENT2_AUDIT.md) and
  [Agent4](AGENT4_AUDIT.md). Full Lean stability verification is pending.

The coordinate order is **(current, previous)** with five log ratios
per state. A phase has derivative `[[2J,-J],[I,0]]`; phase matrices
multiply chronologically through six steps. The certificate encloses
all possible monodromies from the refined seed/mass box, rather than
using a single numerical midpoint as the mathematical input.

The Riccati root gives `previous=H*current`. In the transformed basis,
the monodromy is triangular with stable block G and quotient block U.
The certified bounds put five eigenvalues inside and five outside the
unit circle. They also exclude multiplier1. Full monodromy invertibility
is not needed by the later stable-chart argument.

[Small certificate](stable_graph_certificate.json),
[verifier](../../../code/18x6/nondegenerate_cycle/check.py),
[actual-matrix openness application](../open_matrix_failure/REPORT.md).
The nonlinear persistence and actual-initial-slice argument are separate
analytic theorems; the matrix bounds alone are not called a stable-manifold
proof or an attracting-cycle result.

```sh
python code/18x6/nondegenerate_cycle/check.py --source results/18x6/seed_parameter_six_cycle/rational_newton_certificate.json --out results/18x6/rational_model_stability
```
