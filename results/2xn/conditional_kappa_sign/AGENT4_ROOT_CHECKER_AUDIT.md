# Agent4 source audit of root's independent Hankel checker

2026-11-16 UTC. Complete source read PASS for
`code/2xn/conditional_kappa_sign/independent_root_moment_check.py`,
SHA256 `82b7461fa6ed77819d1666486e393c8e7852b3ab17a25226e40975e2f9d1f133`.
The independently authored root receipt is `ROOT_DETERMINANT_REPLAY.json`.
I did not rerun it or invoke another compiler, solver or worker.

I checked all nine symbolic expressions, the independently expanded
four-support Gram determinant, all generic-p substitutions, and the
finite Fraction implementation in full. The quotient derivative uses
the derivative of the ORIGINAL moment products before the substitutions;
it does not hold the varying n moments constant. The generic p1,2,5
controls correctly check the positive Gram factor, two-support constant
minor ratio, and one-support forbidden-division branch.

The physical controls independently normalize actual row conditionals
and evaluate their reciprocal probability products. They agree with
the same-kernel moment factorization, not a changed reference model.
The raw current and lag derivatives are computed independently from
the underlying finite weights. The R derivative and both endpoint
ratios have the correct normalizers, and the repeated-ratio grouping
is exact. The reported counts agree with the loop structure. The
receipt pins the checker and the three proof hashes, and reports its
actual author/root and actual execution interval.

The universal inequalities are supplied by the complete analytic
proofs; the finite controls do not independently prove universality.
No unsupported current-sign, cross-current work, energy, solver result
or global convergence conclusion is inferred from these controls.
