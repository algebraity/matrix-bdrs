# Independent arbitrary-size projective-cycle realization audit

Agent 4. Complete six-section [proof](../../../proofs/general/projective_cycle_realization/PROOF.md)
read at **2026-11-16 07:29 UTC**. Analytic audit **PASS**. No numerical
endpoint or new cycle is supplied; the finite variable-gauge formal
wrapper retains its own status beyond the inherited formal cores.

The positive scalar lift has exactly the recurrence needed to turn
arbitrary positive phase gauges into an exact cumulative-column
recurrence. Its initial values make `M=K diag(x0)` and
`v_initial=x0/x_previous` a valid original initialization. The direct
original row and column updates cancel with the displayed factors at
every time. No permutation, covariance or equal-gauge hypothesis is
introduced. Auxiliary scalar factors can drift while the actual matrix
tail is periodic; the proof states this distinction correctly.

The matrix output is invariant under changing each phase representative
by a positive scalar. Normalizing a fixed column coordinate makes the
representatives periodic with their least projective sequence period;
their positive phase gauges then inherit that period by uniqueness in
the exact phase relation. Conversely, equality of positive matrix
phases forces equality of their next column rays by cancelling one row.
Thus the least matrix-tail period is exactly the least direction-sequence
period. Pairwise distinct phases require the separate stated assumption;
least sequence period alone is not misused for that stronger conclusion.

The normalized-log wrapper yields positive phase gauges by exponentiating
the normalization constant and correctly uses the **new actual input**
`K diag(exp current)`, with start `exp(current-previous)`. It proves
point realization, not openness of actual inputs. The duplicate-column
endpoint argument is valid because every periodic phase is an image
under S: identical columns and equal column masses force their phase
coordinates equal. Adding columns and masses preserves all phase row
denominators, adds the gradient coordinates and preserves the whole
direction sequence and its least period. It does not assume a column
permutation profile.

The theorem is conditional exact algebra with positive equal-total
marginals, arbitrary finite sizes and period at least two. No solver,
variables/assertions, precision or interval-root premise is used in
this audit. A concrete five-column endpoint still requires independent
root existence and phase-separation certification.
