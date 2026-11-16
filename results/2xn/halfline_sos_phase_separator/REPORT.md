# Exact positivity cone for a chosen phase separator

The complete [five-section proof](../../../proofs/2xn/halfline_sos_phase_separator/PROOF.md)
shows that a real polynomial nonnegative on the positive half-line
has the form `A^2+k*B^2`. A quintic therefore has exactly the full
two-3-by-3-positive-semidefinite-Gram model and linear coefficient
matching given there. This model is complete over real variables for
the positivity of a CHOSEN phase combination. It does not assert
that every word has a suitable combination.

For a zero-sum combination of three physical phase responses, the
cleared polynomial divided by k has degree at most five. For two
arbitrarily weighted responses, the cleared polynomial has degree at
most four. The separately audited
[weak phase hierarchy](../../../proofs/2xn/weak_phase_separator/PROOF.md)
excludes a nonzero one-sided combination on an actual nonconstant
cyclic word, using its at least three distinct physical ratios.
An identically zero polynomial must be excluded: the linear
normalization `sum(P(1),...,P(6))=1` does precisely that after
positive scaling. Positivity comes from the global Gram identity,
not from a sampling inference.

The [standalone exact checker](../../../code/2xn/halfline_sos_phase_separator/check.py)
passed on 2026-11-16 at 16:13:14.779001–16:13:14.806836 UTC.
It checks 28 algebraic controls, 20 norm-product identities, 392
original principal minors, and 27 exact rational normalizations.
The full-rank Gram case, zero polynomial, degree bounds and a
matrix whose leading minors miss a negative principal minor are
included. Arithmetic is unbounded exact integers and Fractions;
there is no floating-point or numerical root inference. See the
[receipt](exact_check.json).

The control polynomial `(k+1)*(k-1)^2*(k-2)^2` has two positive
zeros and negative coefficients, with exact rational rank-one
Grams. It illustrates that coefficientwise nonnegativity is a
proper sufficient subset of the complete positivity cone. It is
not asserted to be an actual response combination or a cycle.

The matrix shape is two rows with arbitrary finite positive
columns. The symbolic scope is any finite actual cyclic period,
with a chosen pair or triple and fixed positive word/rho. There is
no particular parameter box or feasible word. No solver was used:
zero solver variables, zero assertions, no search process and no
SAT/UNSAT result. No production query was changed. Independent
frozen-source audits and specialized Lean/query binding are separate;
no rational rounding on singular Gram faces, universal separator
existence, all-period exclusion or global convergence is claimed.
