# Repeated timed checks do not resume the current tactic search

Agent4, 2026-11-16 UTC. **The current native-tactic checks start their
search again on every call. The current bare `SolverFor("QF_NRA")`
retry loops also remain on a tactic-backed nonincremental path.**
Keeping one Python solver object and its assertions does not preserve
the NLSAT branch/cell search through a timeout.

This finding follows from the installed bindings/API documentation and
the matching official Z3 source. No production query was checked, stopped,
restarted or changed during this audit. Parent owns every process and
decides any future scheduling change. The distinction does not affect
the exact polynomial meaning of any query or turn UNKNOWN into UNSAT.

## Installed version and primary provenance

The loaded package reports **5.4.1.0**. Its Python implementation is
byte-identical to official tag `z3-5.4.1`, commit
`145c0c51570a357cc558ce898ce77573ba9d4fbf`. Its local C API header
also explicitly documents the tactic solver's from-scratch behavior.
The loaded shared library, local binding and API header hashes are in
the [source/path receipt](AGENT4_SOURCE_CHECK.json), which passed at
16:15:20.684410–16:15:20.771659 UTC. The binary itself has not been
reproducibly rebuilt by Agent4; the finding is supported by its matching
installed API contract and official version implementation.

[Reference metadata](../../../references/general/z3_5_4_1_solver_resume/metadata.md)
contains the source and licensing record. Exact MIT-licensed source
snapshots preserve their copyright notices and upstream Git blob IDs.
No empirical production-search timing experiment supports the conclusion.

## Native `Then(...).solver()` path

Installed `Tactic.solver()` calls `Z3_mk_solver_from_tactic`. Both its
docstring and the C API contract say each check is solved from scratch.
The tagged [API constructor](https://github.com/Z3Prover/z3/blob/145c0c51570a357cc558ce898ce77573ba9d4fbf/src/api/api_solver.cpp)
creates the tactic-to-solver factory.

In [tactic2solver.cpp](../../../references/general/z3_5_4_1_solver_resume/source/src/solver/tactic2solver.cpp),
`check_sat_core2` resets the result, cleans the tactic, allocates a NEW
goal and fills it from `m_assertions` plus current assumptions. It then
invokes the tactics and cleans them again. Saved last-goal formulas or
statistics are not a continuation of the prior branch search; the next
call again starts from `m_assertions`.

More directly,
[nlsat_tactic.cpp](../../../references/general/z3_5_4_1_solver_resume/source/src/nlsat/tactic/nlsat_tactic.cpp)
puts an `nlsat::solver` inside its `imp` structure. Every tactic invocation
constructs `imp local_imp(...)` on the stack. That object and its solver
are destroyed on return or exception. Its arithmetic branch/cell state
and learned search constraints are therefore not resumed by the next
`check()` on the outer Python object. Parameters and the AST context
can persist; they are not that search state.

## `SolverFor("QF_NRA")`, including `solve_eqs=False`

The installed `SolverFor` calls `Z3_mk_solver_for_logic`. The tagged API
uses the strategic factory. In
[smt_strategic_solver.cpp](../../../references/general/z3_5_4_1_solver_resume/source/src/tactic/portfolio/smt_strategic_solver.cpp),
QF_NRA selects the qfnra tactic and constructs a combined solver with
a tactic-backed solver1 and a separate solver2.

The actual branch logic in
[combined_solver.cpp](../../../references/general/z3_5_4_1_solver_resume/source/src/solver/combined_solver.cpp)
starts with `m_inc_mode=false`. A bare `check()` marks that checking has
occurred, but does not itself switch modes, even when another bare
check follows. Push/pop, assertions added after checking, assumptions,
or `ignore_solver1=true` can select the incremental path. The installed
parameter help confirms the default `ignore_solver1=false`.

The current audited loops use bare checks and add no assertions, push,
pop, assumptions, reset or parameter change inside their timeout retry
loop. They consequently continue to solver1, which is the same
from-scratch tactic wrapper described above. Setting `solve_eqs=False`
changes a preprocessing parameter; it does not select solver2 or make
NLSAT's local search object persistent. The logic-specific
[qfnra portfolio](../../../references/general/z3_5_4_1_solver_resume/source/src/tactic/smtlogics/qfnra_tactic.cpp)
does not alter this outer lifetime result.

The inspected paths cover the original twenty-process campaign worker,
the recurrence-only comparisons, the positive Stieltjes worker and
both immutable-input backend drivers. Their exact source hashes and
bare-check loop locations are pinned in the receipt. This finding is
about those paths. It is NOT a universal statement that every Z3
incremental backend discards every learned fact after every timeout.

## What elapsed time and repeated seeds mean

The API creates a new scoped timeout for every call. The drivers retry
timeout answers using the same query and seed. Thus hours of elapsed
worker time can be a series of fresh fifteen-minute searches; they
are not evidence of uninterrupted advancement through one NLSAT tree.
The existing report phrase that timeout checks resume on the same
solver object is literally about object identity and should not be
read as internal search continuation.

This audit does NOT prove that every retry visits bit-for-bit identical
states. Wall-clock cancellation, persistent AST allocation/caches,
memory-probe portfolio selection and other implementation details can
change execution. Repetition of substantial work is a material risk;
an exact count of duplicated branches is not established. UNKNOWN and
OOM retain their original unverified meanings.

Future separately audited runs could use one uninterrupted check with
an adequate timeout, or explicitly diversified fresh attempts with
honest per-attempt timing. Merely increasing an outer wall-clock loop
while keeping short same-seed checks does not supply checkpoint/resume.
Changing to an incremental SMT backend would be a backend change with
different behavior and performance, not an automatic drop-in proof of
continuation. No such change is made by this report.

## Verification boundary

The [static auditor](../../../code/general/z3_timeout_resume_audit/check.py)
checks the upstream blob identities, installed binding identity and
version, default parameter help, production-loop ASTs and source hashes.
It creates a solver only to read parameter help and calls **zero solver
checks**. No live-worker status or production source is mutated.
The local source and implementation contracts establish the lifetime
finding; the script is reproducibility support, not an independent
formal verification of the compiled Z3 binary or any SAT/UNSAT answer.
