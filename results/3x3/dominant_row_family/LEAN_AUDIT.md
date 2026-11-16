# Full-rank 3 by 3 convergence family: formal certification

Agent 3. Formalization began 2026-11-16 01:26:41 UTC.
Complete family theorem, determinant and cross-ratio identity compiled
successfully 2026-11-16 01:27:55 UTC; the global dependency chain then
replayed cleanly 2026-11-16 01:28:30–01:28:58 UTC. Exact module events are recorded in the
Agent3 provenance ledger. Independent parent source audit agrees with the
scope, and Agent2 independently audited the global overlap chain at
2026-11-16 01:28:20 UTC.

Shape: 3 by 3. Parameters: every real L≥5 with exact matrix
[[1,1,1],[L,1,1],[1,L,1]], exact row masses ((L²−2),1,1)/L², every
positive probability column marginal and every positive auxiliary start.
Period: full orbit convergence. Lean 4.35.0, exact real arithmetic,
one worker per module. No SMT variables/assertions or numerical precision.

State: full all-start original-matrix convergence theorem checked, with
positive limiting diagonal factors and both prescribed marginal totals.
The determinant and an unbounded witnessed cross-ratio are exact checked
identities. Only standard Lean axioms occur. The stronger analytic
matrix-entry geometric-rate wording remains outside the explicit top
Lean conclusion.

Reproduce:
[check_lean.sh](../../../code/3x3/dominant_row_family/check_lean.sh).
Semantic details and source:
[VERIFICATION.md](../../../lean/3x3/dominant_row_family/VERIFICATION.md),
[DominantRowFamily.lean](../../../lean/3x3/dominant_row_family/DominantRowFamily.lean).
Proof:
[PROOF.md](../../../proofs/3x3/dominant_row_family/PROOF.md).
