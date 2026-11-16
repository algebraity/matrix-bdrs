# Analytic finite-period query coverage

Agent4,2026-11-16 UTC. Complete short [proof](../../../proofs/2xn/stieltjes_periodic_search/FINITE_COMPLETENESS.md) before use. No solver or numerical arithmetic is involved in this deduction.

The existing column-support elimination compresses a positive scalar p-word to at most p+1 positive physical columns while keeping rho and every phase fixed. The exact finite Stieltjes characterization then gives at most p positive terms. Splitting one coefficient among equal poles pads this to exactly N=p without changing T,T' or the actual recurrence. The documented minimum-phase gauge and pole sorting therefore place every finite-column nonconstant p-word in the unbounded N=p query.

In particular the current p6/N6 mathematical family covers every positive finite-column two-row nonconstant six-word. The proof does not add a cut or change the frozen ee921ee5 proof/a1915d4c worker. Its specialized combined Lean binding and full peer review are separate. Solver answers retain their existing candidate/unverified statuses; this coverage statement is not a checked UNSAT, a physical orbit or a global convergence theorem. Nonperiodic failures and other periods remain outside it.
