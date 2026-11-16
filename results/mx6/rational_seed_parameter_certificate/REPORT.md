# A rational-only route to seed-root existence

- Agent: 1 constants/certificate proposal; 2 independent analytic audit.
- Recorded: **2026-11-16 03:26 UTC**.
- Shape: six-column positive orbit-response constructions, all finite row counts.
- Parameters: six independent multiplicative linear seed/mass controls,
  fixed positive input and target, center weights summing at most2.
- Parameter box: radius r≤1/2 about the all-ones control vector.
- Root equations: six rational equalities.
- Solver/version: no solver or interval library premise in the theorem;
  concrete exact rational arithmetic may check finite certificate data.
- Precision: exact rationals plus universal real derivative estimates.
- Verification: complete generic Lean root theorem, independently audited.
  The concrete compact 18-row application also has a complete formal
  root-existence and original-algorithm proof, compiled **04:10:28 UTC**
  on 2026-11-16; its distinct-row top compiled **04:10:43 UTC**.

[The proof](../../../proofs/mx6/rational_seed_parameter_certificate/PROOF.md)
establishes posterior first derivatives≤4, second derivatives≤16,
and Hessian entries of the six-equation response map≤64 on[1/2,3/2]^6.
Its Jacobian therefore changes in induced infinity norm by at most2304r.
Exact rational center residual/Jacobian and a rational preconditioner
suffice to prove a contraction root when
S+2304Nr<1/2 and d<r/4. No directed floating-point interval
calculation is required for this sufficient condition.

Section 5 provides a stronger direct first-derivative proof with
Jacobian-variation bound240r, bypassing second derivatives. The
same conservative certificate inequalities remain sufficient.
The [rounded18 rational data](../../18x6/seed_parameter_six_cycle/rational_newton_certificate.json)
and [exact checker](../../../code/mx6/seed_parameter_six_cycle/rational_newton.py)
are a second parameter model, distinct from the original interval box.

Update **2026-11-16 03:55:19 UTC**: the complete nine-module generic Newton
root theorem is now Lean-compiled with standard axioms and independently
semantic-audited. It uses60r entry/360r induced variation, so the
conservative2304r finite certificate remains sufficient.

Update **2026-11-16 04:12 UTC**: all concrete 18-row model-to-F0/J0
identities and exact bounds now compile. The
[unconditional distinct-row top](../../../lean/18x6/seed_parameter_six_cycle/DistinctCounterexample18.lean)
returns the same positive root with actual six-phase nonconvergence and
18 nonproportional rows, with no external numerical assumption. See the
[independent complete source audit](../../18x6/seed_parameter_six_cycle/AGENT2_LEAN_AUDIT.md).
