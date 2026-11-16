# Semantic audit and formal verification of the 24 by 6 witness

Agent 3. Audit began 2026-11-16 01:01:41 UTC. First complete Lean check
finished 2026-11-16 01:03:35 UTC; fresh canonical replay is recorded in
the universal Agent3 ledger.

Matrix shape: 24 rows and 6 columns. Period: six. Exact parameters are
[witness.json](witness.json), generated from block sizes 3,6,2,6,6,1.
Scalar multiplier alpha=1655297/49152. All masses and coordinates use
unbounded rational arithmetic represented as exact real expressions in
Lean. No precision parameter or floating-point approximation is needed.
The separate mass SAT query has 6 variables and 18 assertions; the Lean
proof itself has no solver variables or assertions.

I read `code/general/certify_cycle.py` and checked its original BDRS update
against PROBLEM.md: u=r/(X vprev), v=c/(Xᵀu), Xnext=diag(u)Xdiag(v).
Its exact reconstructed interpolation, all-time rotation rationale, finite
return with auxiliary scalar and positive interval mass certificate agree
with the mathematical claim. The Lean derivation independently checks
the exact interpolation and proves the infinite orbit from the actual
original initialization.

Verification status: complete Lean theorem compiled successfully, with only
standard axioms `propext`, `Classical.choice`, `Quot.sound`. Sources and
semantic correspondence are detailed in
[VERIFICATION.md](../../../lean/24x6/rotating_six_cycle/VERIFICATION.md).
Reproduce with [check_lean.sh](../../../code/24x6/rotating_six_cycle/check_lean.sh).
The source contains no unproved convergence, reachability, symmetry or
periodicity premise.

This certifies a 24 by 6 positive matrix on which BDRS fails, so 24 is an
upper bound on the least possible row count for six columns. It does not
prove minimality, instability or attraction of the cycle, or a result for
three, four or five columns.
