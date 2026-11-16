# Agent4 independent prelaunch audit

Full builder `b27684cb9937946b155e0ea588b14f0531bc3af53fe8a6746711bf05161e843d`,
before-use proof `09ba1fab5e26e70e7e679797d96c06f1caeb007f00c9f2964e2e7fadbfdcd888`,
strict constructive realization proof, immutable input and complete
previously audited backend source read: **PASS**, 2026-11-16 UTC.

The six temporal states retain the stated strict order after simultaneous
knot reordering. Each divided-difference equation has a nonzero positive
knot difference, and the symmetric G1 off-diagonal formula has the correct
sign. The two lower-triangular factors have positive diagonals and arbitrary
real off-diagonals, hence enforce genuine positive definiteness. The six
beta variables also have arbitrary sign. Their defining equations and
the Hermite phase equations are exact and cubic or lower.

The 88 real variables and 100 assertions consist of 19 positivity clauses,
five ordering clauses, 15 divided differences, 49 Cholesky identities,
six beta identities and six phase equations. The independent auditor checks
this inventory, the exact set of positive variables, builder-to-file byte
equality, commutative rational polynomial roundtrip and backend AST forwarding.
It calls no solver check.

[Native prelaunch receipt](AGENT4_PRELAUNCH.json) passed at
15:42:01.494786–15:42:01.780207 UTC. Two independent noncyclic seven-pole
fixtures with unequal positive masses, new strict words and rho=1/3 or 17
pass all 94 nonphase clauses. All square-root factors are evaluated through
exact symbolic square reduction from positive rational LDL pivots; no
floating eigenvalue or radical approximation is used. Only the six expected
noncyclic phase equations fail. The waiting worker's two absolute source
hash keys match the frozen input and backend.

[No-elimination prelaunch receipt](AGENT4_NOELIM_PRELAUNCH.json) passed at
15:42:28.040670–15:42:28.123501 UTC. It uses the same exact input, seed 17
and backend file with `solve_eqs=False`; all 100 assertions are again
forwarded unchanged. Parent alone opens gates and owns workers.

After launch, parent identified a display-only caveat in the frozen backend:
its recorded `tactic_pipeline` string always names native CNF tactics,
including for the no-elimination branch. The actual branch, explicit
`backend='smt_no_elimination'`, source hash and checked assertion forwarding
identify `SolverFor` with `solve_eqs=False`. Parent recorded this separately
in the no-elimination launch gate. No running source was edited.

This is a sufficient strict witness model. An exact feasible point has
a positive finite physical realization by the separately audited analytic
construction. Any SAT still needs independent physical/original binding;
UNSAT without a checked proof remains unverified and covers only this
strict model. Singular data, repeated extrema, other periods and general
two-row convergence are not excluded by an UNSAT here. No earlier source,
query or solver process was modified by this audit.
