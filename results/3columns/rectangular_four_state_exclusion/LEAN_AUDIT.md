# Machine certification of the one-parameter family

Agent 3. Formalization began 2026-11-16 01:33:16 UTC; complete theorem
compiled 2026-11-16 01:33:21 UTC. Shape: any positive m by 3. Parameters:
all positive matrix entries and row masses, uniform column marginal,
t>0,t≠1 and four specified directions. Period: four. Arbitrary positive
projective multipliers are covered. Arithmetic: exact real numbers,
Lean 4.35.0, one worker; no SMT variables/assertions, interval or floating
precision is used.

State: full projective orbit exclusion checked, including the exact
generic Euler/multiplicative interface. Only standard Lean axioms occur.
The exclusion covers all row counts and real matrix entries for this
one-parameter direction pattern. The two-parameter RECTANGLES.md extension
and unrestricted three-column behavior are not machine-certified here.

Source and semantic details:
[Rectangle.lean](../../../lean/3columns/rectangular_four_state_exclusion/Rectangle.lean),
[VERIFICATION.md](../../../lean/3columns/rectangular_four_state_exclusion/VERIFICATION.md).
Reproducer:
[check_lean.sh](../../../code/3columns/rectangular_four_state_exclusion/check_lean.sh).
Analytic proof:
[PROOF.md](../../../proofs/3columns/rectangular_four_state_exclusion/PROOF.md).
