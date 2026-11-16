# Universal local convergence of matrix BDRS

Agent 4. Derivation started during 2026-11-16 01:03 UTC; first full
written proof during 01:05–01:06 UTC. Exact times of writing/checks
are appended to the Agent 4 provenance ledger.

**Mathematical conclusion:** every strictly positive matrix with
positive equal-total marginals has a scaling fixed point that is
locally geometrically attracting for the two-state projective BDRS
recurrence. Matrix iterates converge geometrically for such starts.
An explicit quadratic Lyapunov norm handles deficient matrix rank.

* Size/parameters: all finite strictly positive \(m\times n\) matrices,
  arbitrary positive equal-total marginals. The local neighborhood is
  matrix- and marginal-dependent.
* Period searched: not applicable; this is a local convergence theorem.
* Solver/version, variables/assertions: none; exact analytic proof.
* Precision: exact real arithmetic. No interval, numerical or
  floating-point approximation is used.
* Verification: complete derivation; independent analytic audits by
  Agents 2 and 3 both passed, received by 2026-11-16 01:08:35 UTC.
  Both checked coercivity/gauge stationarity, scaling conjugacy,
  strict variance spectrum, the Lyapunov form including zero modes,
  nonlinear invariant neighborhood and original matrix bridge.
  Lean verification remains pending. No global convergence or
  robust-failure conclusion is claimed.

[Full proof, existence argument and matrix-iteration bridge](../../../proofs/general/local_convergence/PROOF.md).
Lean formalization: pending; no formal coverage is claimed.

The proof is derived independently. The literature review located a
related residual-update quadratic norm in Hou–Toh, but no statement
from that source is a premise here:
[context only](../../../references/general/hou_toh_2026_log_badmm/metadata.md).
