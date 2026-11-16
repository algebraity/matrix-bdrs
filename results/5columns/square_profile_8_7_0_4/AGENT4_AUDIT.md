# Independent literal weighted-square profile audit

Agent 4. Full seven-section application proof and matching report read
**2026-11-16 07:12 UTC**. Analytic scope/source audit **PASS**.
The [independent direct625 auditor](../../../code/5columns/square_profile_8_7_0_4/independent_audit.py)
first passed **07:09:30.022687–07:09:30.038880 UTC**. Its final expanded
replay, including the exact marginal threshold and integer corollary,
passed **07:12:09.012905–07:12:09.031689 UTC**. See
[AGENT4_REPLAY.json](AGENT4_REPLAY.json) for all exact hashes and counts.
The frozen packet SHA256 remains
`658671464fa46d2d6a085ff0ef6c8255953256c302391d26f60b8f146d49feac`.

## 1. Data and polynomial identity

The profile `(256,128,1,16,1)`, the actual extrapolated input z,
positive scale `Z=16z`, canonical marginal and normalized posterior
target all match exactly. The source separator search used Z3 5.4.1,
53 real variables and 69 assertions at
**07:05:31.974367–07:05:33.518877 UTC**. This is a feasible linear
separator query; it is not a SAT answer for a BDRS cycle or an unchecked
UNSAT proof. This audit uses no solver (zero solver variables/assertions)
and only unbounded Fraction arithmetic, without interval approximation.

All 625 choices of one column per denominator independently reconstruct
the cleared quartic coefficient: multiply the four selected Z entries
and the sum of their four separator coordinates. This differs from the
root checker's sparse convolution. Direct expansion of the nine saved
positive monomial orbits and seven positive weighted square sums then
matches **all 70 coefficients**, including zeros. No catalogue or search
code is imported.

The polynomial has 52 positive, 8 zero and 10 negative coefficients.
The exact weighted-square identity compensates the negative coefficients;
a coefficientwise positivity or one-central-exception test is not being
substituted. All seed weights and positive divisors match the saved
identity. The positive central monomial weight proves strict positivity
on positive seeds, including after restricting the fixed coordinate to
zero while retaining four positive moving coordinates.

## 2. Actual-kernel and marginal/size scope

The full actual four-phase equations, Euler summation, common phase
gauge and rotated posterior average supply one positive convex mixture
of row responses. Kernel covariance is not assumed. Strict row-response
positivity contradicts the exact target pairing `-1`, so the fixed
profile is excluded for all positive row counts and positive row masses.

The stronger marginal threshold also checks exactly. With
`S=198657/2048`, `Y=y4` and moving pairing W, the identity
`W+2Y=-(S+2)` yields

`a_star=Y/(6Y+S+2)`.

The fraction printed in the proof matches direct rational arithmetic;
`1/24<a_star<1/23` and the target numerator is zero exactly at a_star.
The strict positive central monomial allows this equality case. Hence
the same literal certificate covers `a_star≤a<1/4` for
`c=(a,a,a,a,1-4a)`, including the simpler `1/23≤a<1/4` interval and
uniform five-column masses.

The fresh four-column argument has its own positive target
`(131072,1,2048,65536)/198657`, uniform marginal and actual-phase
average; its separator pairing is negative. Restricting the identity
to fixed seed coordinate zero is legitimate, and no zero column mass
is used in the new problem. For six columns with two fixed direction
entries one, adding their kernel columns and positive marginal masses
preserves every relevant row denominator and adds their inferred
gradients. This excludes every positive split of the fixed total mass,
including uniform six columns. The two old fixed kernel columns need
not be proportional.

## 3. Local profile openness and a separate integer vector

Adding one half of the all-ones vector preserves a strict negative
target and adds `2 product L_i` to the cleared polynomial. Every
coefficient of that product is positive. With the seven square weights
fixed, the twenty residual monomial-orbit coefficients become strictly
positive and remain so in a local positive q/invariant-c neighborhood.
This is profile exclusion openness, not openness of actual-matrix
convergence or a universal period-four result.

The independently derived [integer corollary](../../../proofs/5columns/square_profile_8_7_0_4/INTEGER_SEPARATOR.md)
uses the coordinatewise ceiling
`E=(7,184767,5,-19,6)`. Its exact target is `-108097/202753`. Every
increment lies strictly in `(0,1)`; the same seven square weights leave
all seventy residual monomial coefficients strictly positive, verified
in the final replay. It gives another explicit small separator and the
same qualitative local-neighborhood argument, leaving the original
rational packet unchanged.

The full analytic proofs and exact data checks are complete. Specialized
Lean weighted-square positivity and literal binding remain pending.
No interval of t between this isolated t=128 point and the earlier
proved tail is claimed, and no periodic positive matrix is constructed.
