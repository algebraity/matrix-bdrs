# A polynomial certificate framework for arbitrary-row orbit exclusions

Agent 1 discovery/query at 2026-11-16 01:31:03 UTC; Agent 4 full
analytic audit and sparse simplification during 01:31–01:33 UTC.

Every proposed positive projective orbit fixes normalized gradient
features at its inputs. An actual positive matrix expresses those
features as a convex mixture of positive row features. Clearing the
positive linear row denominators turns a separating linear functional
into a homogeneous polynomial. Nonnegative coefficients and a negative
target give a no-orbit certificate valid for all positive real matrix
entries and every finite row count.

Shape/parameters: arbitrary positive rectangular matrices; fixed proposed
directions and positive column marginal. Periods: any finite p.
Solver: the generic framework is analytic; the concrete discovery used
Z3 5.4.1.0 QF_LRA with9 real features/variables and16 assertions.
Precision: exact rational coefficients, no numerical or interval
approximation. Verification: full analytic proof and standalone sparse
example; matching generic Lean interface pending.

[Proof](../../../proofs/general/orbit_polynomial_separator/PROOF.md).
[Search implementation](../../../code/general/orbit_polynomial_separator.py).
[Three-column quadratic application](../../3columns/asymmetric_four_state_exclusion/REPORT.md).

A solver-SAT answer here concerns a separator, not a periodic orbit.
Failing to find a separator is not a feasibility certificate. Every
reported separator must have its coefficients and target checked.
