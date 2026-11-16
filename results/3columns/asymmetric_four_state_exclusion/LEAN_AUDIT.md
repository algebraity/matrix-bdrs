# Complete irregular four-state exclusion

Agent 3. Formal work began 2026-11-16 01:51:50 UTC. The complete
actual-Sinkhorn theorem checked successfully 2026-11-16 01:52:18 UTC; exact stop event is in
the Agent3 ledger. Shape: every positive m by 3. Parameters: the exact
q,c data in certificate.json, all positive matrix entries, row masses
and projective phase scalars. Period: four. Lean 4.35.0, exact real
arithmetic, one worker; no SMT variables/assertions or numerical precision.

State: full actual-orbit exclusion, including both scaling identities,
exact normalized gradient targets, positive row total and component
comparison. Only standard Lean axioms occur. It makes no unrestricted
period-four or convergence claim.

Source and semantics:
[Asymmetric.lean](../../../lean/3columns/asymmetric_four_state_exclusion/Asymmetric.lean),
[VERIFICATION.md](../../../lean/3columns/asymmetric_four_state_exclusion/VERIFICATION.md).
Reproduce:
[check_lean.sh](../../../code/3columns/asymmetric_four_state_exclusion/check_lean.sh).
