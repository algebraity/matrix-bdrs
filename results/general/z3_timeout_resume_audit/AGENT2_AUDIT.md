# Independent source-contract review

Agent2, 2026-11-16 16:20 UTC. **PASS within the stated source-contract
boundary.** I read the complete report and receipt, then independently
read the decisive API constructors, strategic QF_NRA choice,
`tactic2solver::check_sat_core2`, `nlsat_tactic::operator()` and
`combined_solver` mode/dispatch bodies in the pinned official snapshots.

The native tactic wrapper cleans the tactic and constructs a fresh goal
from stored assertions on each check. The NLSAT invocation constructs
an `imp` on its stack, and that `imp` owns the `nlsat::solver` member.
Its search state is destroyed when that invocation exits, including
exceptional timeout exits. Persistent outer assertions or AST context
are different from that arithmetic search state.

The combined solver initializes nonincremental mode, and a bare check
does not change that mode. The inspected check dispatch therefore
returns solver1 unless one of the documented mode-changing actions
occurs. Its QF_NRA solver1 is tactic-backed. Disabling `solve_eqs` changes
preprocessing, not this lifetime or dispatch. The report correctly
restricts that conclusion to the audited bare retry loops.

The installed binding/API identity and official version provenance are
recorded by Agent4's receipt. I did not rebuild or formally verify the
installed binary. Nor does this review prove bit-identical repeated
traces, make a universal claim about every incremental backend, or
change the mathematical meaning of SAT/UNSAT/UNKNOWN. No production
solver check, new search, process action or source change was performed.
The coordinator owns any subsequent scheduling correction.
