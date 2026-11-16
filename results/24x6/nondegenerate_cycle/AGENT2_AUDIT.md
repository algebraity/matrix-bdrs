# Independent Agent 2 audit of the 24-by-6 robustness certificate

Current frozen source replay:

- Exact monodromy reconstructed: **2026-11-16 01:23:40.386684 UTC**.
- Directed-interval stable graph PASS: **2026-11-16 01:23:40.511151 UTC**.
- Modular nondegeneracy replay started: **2026-11-16 01:23:40.595899 UTC**.
- Modular replay PASS: **2026-11-16 01:23:40.627920 UTC**.
- Environment: Python 3.14; mpmath **1.4.1**; directed interval context
  **120 decimal digits**. Exact monodromy uses unbounded rational arithmetic.

Read both checker sources and inspected the certificate inputs and bounds.
The following semantic checks pass:

1. The phase Jacobians differentiate the log Sinkhorn map on the
   correct final-coordinate-zero gauge. State order in the checker
   is **current, then previous**. The initial phase is current
   \(R^{-1}q\), previous \(R^{-2}q\), matching the actual input
   after a log-column translation.
2. Rational monodromy multiplication is in chronological derivative
   order. Modulo the trial-division-checked prime 65521 all input
   and intermediate denominators inverted by the computation are
   nonzero. The replay matches \(\det(I-A)=21996\) and
   \(\det A=46798\) in that field.
3. The Riccati derivative is exactly \(E\mapsto UE-EG\), with the
   implemented row-major indexing. Interval arithmetic encloses
   this derivative throughout the rational radius-\(10^{-60}\) box.
4. The preconditioned residual and derivative bounds imply a true
   contraction self-map. Invertibility of the square preconditioner
   follows from \(\|I-CDF\|<1\), so its fixed point solves the
   original Riccati equation.
5. The inverse enclosure uses the correctly ordered residual
   \(I-UC_u\); the Neumann formula gives
   \(U^{-1}=C_u(I-(I-UC_u))^{-1}\). The entrywise norm error bound
   and twelve interval products enclose the true inverse power.
6. Strict \(\|G\|_\infty<1/20\) and
   \(\|U^{-12}\|_\infty<1/2\) give five stable and five unstable
   modes. An explicit adapted norm and convergent Sylvester series
   supply an invariant direct-sum splitting; the coordinate plane
   in the triangular form is not silently assumed invariant.
7. The stable graph is \(\{(x,Hx)\}\) in current-first order,
   hence \(\{(Hx,x)\}\) in the general theorem's previous-first
   order. Its projection onto the current direction is exactly
   the identity, proving rank five.

The [full analytic application](../../../proofs/24x6/open_matrix_failure/PROOF.md)
binds these checks to actual-input robustness through the
[self-contained stable-chart theorem](../../../proofs/general/cycle_persistence_transversality/PROOF.md).
Agent 4 independently audited that analytic theorem at
**2026-11-16 01:23:19 UTC** and agreed on the coordinate conversion.

Source SHA-256 values are recorded in
[agent2_source_fingerprints.json](agent2_source_fingerprints.json).
This audit certifies the mathematical meaning of the finite checks;
it is not a Lean formalization of their interval implementation or
of the nonlinear persistence theorem. Full Lean certification of
the robustness result remains pending.
