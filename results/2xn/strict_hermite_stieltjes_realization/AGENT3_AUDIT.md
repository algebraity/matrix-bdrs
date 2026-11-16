# Agent3 strict Hermite-to-Stieltjes realization audit

**PASS full six-section analytic proof and complete exact checker.**
I read the [constructive proof](../../../proofs/2xn/strict_hermite_stieltjes_realization/PROOF.md)
and independently checked the pencil identities, positive mass,
strict/singular scope, physical phase equations and rational-witness
argument. The [fresh exact replay](AGENT3_EXACT_REPLAY.json) uses the
unchanged standalone checker with a separate output path. No solver,
compiler, feasibility search or numerical eigensolver was run.

The explicit Schur square makes A positive definite. The shared
Loewner identities give G1_ji+x_i*G0_ji=q_j on and off the diagonal;
the zeroth component is r_i+x_i*q_i=R. Thus (A+x_i*B)e_i=v at
every knot. The SAME inverse pencil gives both q_i and d_i, rather
than separate interpolants. All inverses used exist by strict
positive definiteness.

Conjugating by the positive symmetric B square root yields an SPD
matrix with a finite orthonormal eigenbasis and strictly positive
eigenvalues. Squared vector components give nonnegative residues;
zero residues may be discarded and equal poles combined. The exact
total is v^T*B^{-1}*v=R because v=B*e0. Thus no mass normalization
gap, signed residue, zero pole, infinite pole or infinite measure
is hidden in the construction. Rational data yield algebraic
physical parameters; rational physical kernel entries are not claimed.

The rich-measure strict necessity follows from the degree bound for
the numerator of a linear combination of 1 and the m distinct Cauchy
features. A nonzero numerator of degree at most m cannot vanish at
m+1 distinct positive support poles. The zero-numerator case forces
every coefficient zero by the distinct negative poles. Recovering
the same Gram data from the constructed measure also confirms the
stated support-rank consequence.

For a fixed word and rho, the two strict matrix inequalities and
the exact phase equations indeed form an affine LMI witness model.
Repeated current knots share one q,d pair. Any feasible strict
solution constructs the SAME positive finite measure at every phase,
and the existing original scalar-cycle realization supplies a valid
positive actual input and start. For rational word,rho,R, rational
points are dense in the rational affine solution space; openness
of SPD therefore permits an exact rational premise certificate.

This is a SUFFICIENT strict witness construction. Strict infeasibility
does not exclude lower-support singular measures. No feasible
nonconstant cyclic word, verified SAT result, all-period exclusion,
global convergence or actual counterexample is supplied by this
proof or its four noncyclic calibration fixtures. Combined specialized
Lean and literal solver bindings remain pending.
