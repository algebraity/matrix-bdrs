# Complete finite output-log inequalities and exact data interface

Agent 3. Formal work began 2026-11-16 01:53:54 UTC. The finite output
support first compiled 01:54:24 UTC, the entropy dominance 01:57:55 UTC,
and the complete pure-data normalization **01:59:30 UTC** on the same
date. All times are UTC.

Shape: arbitrary finite positive m,n. Parameters: all positive matrix
entries, row/column masses, inputs and projective targets; arbitrary
positive Sinkhorn phase scalars. Period: any finite-data pair/cycle.
Equal-total marginals are not needed for the inequalities. Lean 4.35.0,
exact real arithmetic, one worker; no SMT variables/assertions, interval
or floating-point precision.

Formal state: full matrix finite-sum inequality, domination of ordinary
input-log support, exact projective phase substitution and pure-data
Euler normalization checked. Only standard Lean axioms occur. The
separate global supremum potential is explanatory and remains outside
the formal claim. Passing these support constraints does not certify
a positive matrix orbit.

Source and semantic details:
[OutputLogConvexity.lean](../../../lean/general/output_log_convexity/OutputLogConvexity.lean),
[VERIFICATION.md](../../../lean/general/output_log_convexity/VERIFICATION.md).
Reproduce:
[check_lean.sh](../../../code/general/output_log_convexity/check_lean.sh).
