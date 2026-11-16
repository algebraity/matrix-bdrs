# Full certification of combined marginal overlap

Agent 3. Formal work began 2026-11-16 01:35 UTC (minute precision).
The complete original-matrix theorem compiled
**2026-11-16 01:42:27 UTC**, standard axioms only.

Shape: all finite positive m,n. Parameters: every positive matrix,
positive equal-total marginals and auxiliary start, together with valid
positive row-spread and column-ratio bounds satisfying the explicit
combined κ<1/3 condition. Period: full orbit convergence, all periods.
Lean 4.35.0, exact real arithmetic, one worker per module. No SMT
variables/assertions, interval or floating-point precision is assumed.

Status: complete machine-checked convergence of the actual original
matrix iteration to an explicitly positive diagonal scaling with both
prescribed marginals. Uniform image/input boxes, column probability
bounds, posterior factorization, two overlaps, closed-subset fixed point,
unrestricted initial prefix and matrix reconstruction are all proved.
The formal top conclusion does not separately state an entrywise
geometric rate; this remains a distinction from the stronger analytic
rate wording.

Independent semantic audit and canonical root replay are distinct checks.
Semantics and reproducer:
[VERIFICATION.md](../../../lean/general/column_overlap_convergence/VERIFICATION.md),
[check_lean.sh](../../../code/general/column_overlap_convergence/check_lean.sh).
Top source:
[CombinedConvergence.lean](../../../lean/general/column_overlap_convergence/CombinedConvergence.lean).
