# Agent 2 independent audit of the lower-cross-ratio 18-row model

- Shape: 18 by 6; three full six-row blocks.
- Period: exact least six in the actual matrix tail.
- Fixed parameters: the saved rational q/centers/preconditioner and six
  multiplicative controls in radius10^-30 about one.
- Independent root replay: **2026-11-16 04:29:03.081605–.151686 UTC**.
- Interval implementation: mpmath **1.4.1**, **250 directed decimal digits**.
- Variables/equations: six; no new solver query in this audit.
- Root verification: strict Krawczyk inclusion, contraction less than
  one half, exact preconditioner nonsingularity, positivity, and all
  **153** actual row pairs separated: **PASS**.
- Independent exact data/conditioning audit:
  **04:29:03.015488–.197442 UTC**, unbounded Fraction arithmetic.
- All q→d/e/z/alpha/target/start identities and **4590** oriented
  four-entry seed-box cross-ratio bounds: **PASS**, each less than2^66.

[The complete actual-start application](../../../proofs/18x6/lower_crossratio_six_cycle/PROOF.md)
binds the exact root to positive probability marginals, valid original
initialization, six distinct original matrix phases and nonconvergence.
The root is a positive real point in the certified cube; its entries
are not asserted to equal the rational centers.

Pinned interval certificate SHA256:
`f2ebac486c2f31b3fa777830341122b82d7adc11722a8a2d172022149a635c07`.
Pinned exact cross-ratio certificate SHA256:
`87d29160f08eeeb93facd6edf9f9548438460e98ee79f0ebc2ffc2b12b91df63`.

This model is separate from the frozen compact18 Lean-certified model
and from the earlier18 interval model. Their root-existence/stability
certificates are not transferred. The present concrete root remains
interval-certified, with a full audited analytic original-start proof.
