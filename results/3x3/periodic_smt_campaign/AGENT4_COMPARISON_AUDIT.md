# Agent4 source gate for three recurrence-only comparison processes

**PASS**, full `comparison.py` read, 2026-11-16 UTC. The separate
[receipt](AGENT4_COMPARISON_PRELAUNCH.json) pins the new source and
unchanged query6d4128e2, all three startup hashes and configurations.
All three queries were built without a solver check: periods4/5/6 have
18/17/16 positive real variables and zero derived-cut assertions.

The general canonical kernel and free anchored phase zero are retained.
The variants are respectively free marginals, uniform rows, and both
uniform marginals. All finite bounds are absent. `include_cuts=False`
removes every overlap/class/family/rank/pair-product addition, while the
exact positive cleared recurrence and NONCONSTANT disjunction remain.
These are separately labeled comparison subclasses, not an exhaustive
single all-marginal query at every period.

Each actual worker waits for a source-matching PASS gate before building
or solving. Thread/memory limits, exact model evaluation and unverified
SAT/UNSAT/UNKNOWN labels are preserved. Timeouts remain unknown and can
repeat until the four-hour budget. The parent starts exactly three own
children and only signals these Popen handles; the old twenty processes
and frozen files are untouched. Actual liveness and final exit states
are recorded. No new mathematical cut or formal client is introduced,
and this audit ran no solver check, worker or compiler.
