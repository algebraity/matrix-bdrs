# Independent full analytic audit

Agent4, **2026-11-16 08:19 UTC**: **PASS** after reading every section
of [PROOF.md](../../../proofs/mxn/three_row_permutation_profiles/PROOF.md).
The theorem covers positive m-by-n kernels with m<=3, or at most three
proportional row classes, and a finite-permutation-generated actual
phase profile with Pc=c. All periods and arbitrary finite permutations
are included. Specialized Lean for this synthesis remains pending.

Euler summation correctly makes the positive phase gauges common under
Pc=c, without equal marginal totals. The reciprocal orbit mean g is
positive and P-fixed. The exact column change
`K'=K diag(1/g), q'=g q, h'=h/g, z'=g z` preserves the actual phase
equations and least period, and normalizes the reciprocal mean to one.
The averaging projection on the reciprocal cyclic span has range
exactly the fixed constant line. Its orthogonal complement has dimension
at most two and no fixed vector. The finite real orthogonal action is
therefore period at most two or one genuine rotation plane. The latter
has the same exact order as the nonconstant profile, giving three
independent actual kernel rows when the period is at least three.

The row space is diag(c)W. This is invariant under P because Pc=c;
it need not equal W when different literal coordinate orbits have
different column masses. The inverse of K^T gives the row coefficient
sequences, and moving inverse rotation to each row gives the denominator
sequences, both with the same one-harmonic temporal form. No claim that
z belongs to either row space is needed. Injectivity is correctly
limited to exactly three independent actual rows.

For every period p>=5 the complete product identity multiplied by X^2
is a polynomial of degree at most four. Its p distinct roots force the
polynomial to vanish, by the stated elementary factor/degree induction.
The leading harmonic product is zero, and the strictly positive
constant product then makes both row sequences constant. This covers
nonprime periods and nontransitive permutations, without a spatial
Fourier theorem.

For period four, positivity and opposite reciprocal sums give the same
affine reciprocal formula as the separately audited 3x4 proof. Symmetry
of K^T diag(gamma)K yields a c-weighted skew pairing equal to zero.
Pc=c makes permutation orthogonal for that weighted product. The
actual extrapolation has negative contribution on every nonconstant
literal coordinate orbit: each repeats a four-pattern, and its column
mass is a single positive constant. Hence contributions cannot cancel.
Fixed orbits contribute zero. The exhaustive rational sign argument
includes all zero and equality boundaries.

The formal no-period-two/no-period-three interfaces close the remaining
small periods with arbitrary positive phase gauges. Exact positive row
coalescence preserves S on all inputs, giving the class-count result.
The conclusion is not an unrestricted three-row convergence theorem,
an all-rank-three result for redundant rows, or a constraint on arbitrary
non-permutation profiles. It does not assert that four row classes
suffice.

No numerical or SMT search was used for this audit; solver variables,
assertions and interval precision are not applicable. Finite four/six
harmonic checkers have their own exact replay records. This broader
all-period and P-invariant-marginal wrapper is analytically audited
separately from those narrower formal or finite components.
