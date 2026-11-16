# Wide-range numerical row-deletion guidance

Root, 2026-11-16 UTC. This before-use specification changes a numerical
correction strategy, not the physical periodic equations or a theorem.
All previous frozen helpers and certificates remain unchanged.

The existing dimension-generic row-deletion evaluator represents a
positive kernel, exact fixed positive column marginals, prescribed
removed row masses, and a normalized positive conditional distribution
on the retained rows. It returns the same current-first six-step
log-state residual and its complete state/mass/kernel Jacobian.
The prior full analytic and independent raw-Jacobian audits remain
applicable to that unchanged evaluator.

The new compact seven-by-five example has an absolute log-state
coordinate greater than 1024. The previous correction routines reject
every proposed iterate whose largest absolute coordinate is at least
1024. This artificial guidance guard cannot be used for continuing this
point. The new wrapper accepts an explicit finite positive bound,
default 8192, and records it. Reaching that bound is a failed finite
branch, never a mathematical exclusion.

At a full-row-rank numerical Jacobian J, the new correction uses the
previously independently audited thin QR minimum-norm solver:
`J^T=QR`, `R^T y=F`, `delta=Qy`. This satisfies `J delta=F` in exact
arithmetic and minimizes the Euclidean norm of delta. The caller
subtracts a damped delta and accepts only a strict residual decrease.
Numerical rank or a small residual is not a rank enclosure or a root
certificate. Coordinate, phase-gap, iteration and backtracking bounds
remain heuristic stopping guards.

The endpoint rounding and exact row/marginal normalization produce a
NEW rational physical model. Its fixed-data state correction must use
the same wide-range wrapper; leaving the old 1024 guard in that final
step would still reject this new example's scale. Candidate emission is
conditional on successful fixed-model recorrection and remains explicitly
approximate. Independent interval root inclusion, all phase separations
and valid original initialization are required before any endpoint can
be reported as a counterexample.

The new module delegates the actual evaluator, kernel reconstruction,
weights and fixed-model residual to their unchanged audited sources.
It introduces no row-copy theorem, model identity, dimension lower
bound, convergence result or solver assertion. Finite runs and raw
numerical traces stay in ignored `.work`; source/hash audit receipts
may be recorded beside this specification's result report.
