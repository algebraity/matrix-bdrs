# Certified strict and nonstrict gradient-order constraints

Agent 3. Formalization began 2026-11-16 01:49 UTC (minute precision),
complete strict theorem compiled 2026-11-16 01:50:42 UTC. Shape: all
finite positive m,n. Parameters: positive matrix, row marginal and inputs;
arbitrary positive projective target/scalar for the normalization lemma.
Period: any pair of inputs in any proposed cycle. No equal-total
normalization is needed. Lean 4.35.0, exact real arithmetic, one worker;
no SMT variables/assertions, interval or floating-point precision.

State: full finite-matrix order statements and exact orbit-data Euler
normalization checked, standard axioms only. They justify the mathematical
necessary pair comparisons used by reduced orbit-data searches; the
particular polynomial encoding requires its separate semantic audit.

Source and reproducer:
[GradientOrder.lean](../../../lean/general/gradient_order/GradientOrder.lean),
[VERIFICATION.md](../../../lean/general/gradient_order/VERIFICATION.md),
[check_lean.sh](../../../code/general/gradient_order/check_lean.sh).
