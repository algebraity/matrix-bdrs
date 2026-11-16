# Independent 18-by-6 interval and analytic binding audit

- Agent: 2; source audit of both posterior-derivative generator and raw
  quotient-rule standalone checker.
- Independent replay: **2026-11-16T03:18:39.908234+00:00–2026-11-16T03:18:39.973784+00:00**.
- Matrix size: **18 by 6**, three primitive length-six row orbits.
- Root variables/equations: **six/six**, three multiplicative block masses
  and three selected multiplicative seed entries; all other positive
  seed data and the full-period q are fixed rational values.
- Root box: exact center allones, exact radius10^-30 in every coordinate.
- Verification engine: mpmath **1.4.1**, **250-digit directed intervals**;
  exact Fraction Gaussian nonsingularity of the rational preconditioner.
- Checked: strict interior Krawczyk inclusion, contraction below1/2,
  positive seed/mass/denominator boxes, exact target/start formulas,
  and all **153** row pairs certified nonproportional.
- Certificate SHA256: `e2d43433fad30f40a57bdb9ce21110374dfa71e4603540131a20e643d428a900`.
- Full analytic valid-original-start and all-time matrix-cycle proof:
  [PROOF.md](../../../proofs/18x6/seed_parameter_six_cycle/PROOF.md).
- Complete Lean root-existence coverage: pending separately; no full
  kernel root-existence claim inferred from the interval computation.

Run `python code/mx6/seed_parameter_six_cycle/check.py results/18x6/seed_parameter_six_cycle/interval_certificate.json --dps 250`.
The root is defined by its rational equations and isolating box; the
rounded rational centers are not asserted to satisfy the equations.
Positive row marginals are equal inside each six-row orbit, and their
three block masses need not agree. No uniform-row claim is made.
