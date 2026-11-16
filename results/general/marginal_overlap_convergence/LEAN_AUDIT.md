# Marginal overlap: complete formal convergence theorem

Agent 3. Formal work began 2026-11-16 01:19:35 UTC. The complete original
matrix theorem compiled **2026-11-16 01:26:44 UTC**. Independent semantic
audit and root's canonical source rebuild are distinct evidence.

Shape: all finite positive m,n. Parameters: all positive K,r,c and every
positive original auxiliary start, equal arbitrary marginal total, plus a
positive matrix of row-pair cross-ratio upper bounds B with
Σ_i r_i/(Σ_l r_l B_li)>2/3. Period: full orbit convergence, all periods.
Lean 4.35.0, exact real arithmetic, one worker per module; no SMT solver,
variables/assertions, interval or floating-point precision.

Formal status: complete machine-checked global convergence under the
stated condition, including actual BDRS initialization coverage, positive
diagonal scaling factors for the limit and both marginals. All needed
finite-matrix probabilities, derivatives, overlap bounds, oscillation
contraction, fixed-point existence and recurrence-to-matrix steps are in
the checked dependency chain. Only standard Lean axioms occur.

The scalar two-step geometric error bound is formalized. The final theorem
does not separately state the analytic geometric matrix-entry rate.
This limitation does not affect its global convergence conclusion.

Semantic details and exact reproducer:
[VERIFICATION.md](../../../lean/general/marginal_overlap_convergence/VERIFICATION.md),
[check_lean.sh](../../../code/general/marginal_overlap_convergence/check_lean.sh).
Top source:
[GlobalConvergence.lean](../../../lean/general/marginal_overlap_convergence/GlobalConvergence.lean).
Analytic proof:
[PROOF.md](../../../proofs/general/marginal_overlap_convergence/PROOF.md).
