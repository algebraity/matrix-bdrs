# An open set of actual 24-by-6 inputs admits nonconvergent starts

- Agents: finite construction/certificates by Agent 1; analytic
  persistence application and independent replay by Agent 2;
  independent analytic audit by Agent 4.
- Scope and reachability discussion: before **2026-11-16 01:19:53 UTC**.
- Frozen finite replay: **2026-11-16 01:23:40.386684–01:23:40.627920 UTC**.
- Result written: **2026-11-16 01:25:15 UTC**.
- Shape: positive **24-by-6** matrices, with the fixed positive
  marginals of the exact six-cycle witness.
- Parameter region: an open neighborhood of the exact original
  input \(M_0\); no explicit numerical radius is asserted.
- Period: continued nonconstant six-cycle; actual bad trajectories
  approach its six phases.
- Variables: exact ten-dimensional monodromy; 25 Riccati graph entries.
- SMT assertions/solver: not used for this robustness inference.
  The underlying six-cycle has a separate exact SAT certificate.
- Arithmetic: exact unbounded rationals, prime-field arithmetic,
  and mpmath 1.4.1 directed intervals at **120 decimal digits**.
- Verification: complete analytic proof with independently replayed
  exact/interval certificate. **Full Lean certification of this
  robustness theorem remains pending.**

[The proof](../../../proofs/24x6/open_matrix_failure/PROOF.md)
shows that every sufficiently nearby actual input matrix has a
positive auxiliary initialization producing nonconvergent BDRS
matrices, while row and column marginals stay fixed. It uses a
five-dimensional stable tangent graph whose current-coordinate
projection is the identity, then a self-contained parameterized
stable-trajectory construction and slice intersection.

The result disproves, at the analytic/interval-certificate level,
the claim that almost every positive 24-by-6 matrix converges from
every positive initialization for these fixed marginals. Failure
contains an open set. It does not prove attraction of the cycle,
failure for typical starts, or an explicit perturbation radius.
The cycle has five stable and five unstable modes.

The finite source audit and hashes are in
[AGENT2_AUDIT.md](../nondegenerate_cycle/AGENT2_AUDIT.md).
The original cycle's fully formal certificate is separate from
the new, not yet fully formal robustness chain. No literature
priority claim is made.
