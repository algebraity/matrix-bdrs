# Complete half-line polynomial positivity for phase separators

Agent3, 2026-11-16 UTC. Complete analytic derivation before calibration
or solver use. Agent2 supplied the convenient fixed-knot normalization.
This describes a complete positivity model for a CHOSEN finite phase
combination, not an exclusion of every temporal word or period.
Specialized Lean/query binding remains pending. No solver is used.

## 1. Every nonnegative half-line polynomial is a two-term norm

Let P be a real polynomial. Then

    P(k)>=0 for every k>0
      iff P(k)=A(k)^2+k*B(k)^2 for real polynomials A,B. (1)

The reverse implication is immediate. For the forward implication,
P=0 uses A=B=0. Otherwise its leading coefficient is positive,
and every strictly positive real root has even multiplicity: factoring
at that root and using continuity would reverse the sign locally if
the multiplicity were odd.

Use real factorization, obtained by grouping conjugate roots in the
complex fundamental theorem of algebra. Apart from the positive
leading constant, the factors are positive-root even powers, powers
of k, factors k+a for a>0, and monic conjugate quadratics
(k-u)^2+v^2 with v>0. Each belongs to the form in (1):

* an even root power is already a square;
* k=0^2+k*1^2;
* k+a=(sqrt(a))^2+k*1^2;
* if R=sqrt(u^2+v^2)>|u|, then
  (k-u)^2+v^2=(k-R)^2+k*[sqrt(2*(R-u))]^2.

The positive leading constant is a square as well. The exact identity

    (A^2+kB^2)*(C^2+kD^2)
      =(AC-kBD)^2+k*(AD+BC)^2                         (2)

closes this class under finite products. It proves (1), including
zeros at k=0, repeated positive roots and negative real roots of
either parity. No strict positivity or numerical root test is used.

If deg P<=D, then one may take

    deg A<=floor(D/2), deg B<=floor((D-1)/2),           (3)

with the usual zero-polynomial exception. Indeed the highest degrees
of A^2 and kB^2 have different parity and positive leading coefficient,
so no highest-degree cancellation can occur in their sum.

## 2. Finite positive-semidefinite Gram formulation

For D=5 use z(k)=(1,k,k^2)^T. Condition (1) is equivalent to
the existence of two real symmetric positive-semidefinite matrices
U,V of size three such that

    P(k)=z(k)^T U z(k)+k*z(k)^T V z(k).                (4)

In the forward direction the coefficients of A and B in (3) give
rank-one Gram matrices. Conversely positive-semidefiniteness makes
each quadratic form nonnegative at every real vector z(k), which
proves half-line positivity. Thus the Gram model neither strengthens
nor weakens (1). Allowing full Gram ranks is harmless.

If P(k)=sum_(j=0)^5 p_j*k^j, coefficient matching is LINEAR:

    p0=U00,
    p1=2U01+V00,
    p2=U11+2U02+2V01,
    p3=2U12+V11+2V02,
    p4=U22+2V12,
    p5=V22.                                         (5)

Lower degrees are included by setting their missing coefficients to
zero. For D=4 one may equivalently use U of size three and V of
size two, with z1=(1,k) in the second term. The same construction
with the degree bounds (3) covers arbitrary finite D.

For a real symmetric three-by-three matrix, positive-semidefiniteness
can be checked by nonnegativity of ALL principal minors, not merely
the leading ones. To see sufficiency, their sums give the nonnegative
coefficients of det(tI+U). A negative real eigenvalue would make that
polynomial vanish at a positive t, impossible because its leading
coefficient is one and all coefficients are nonnegative. Symmetry
gives real eigenvalues, so all are nonnegative. Necessity follows
by restriction to principal subspaces. Exact rational LDL or another
exact PSD certificate is also legitimate; unchecked floating-point
eigenvalues are not.

## 3. Excluding the zero polynomial by one linear normalization

The phase multipliers being nonzero is NOT enough: their response
combination can be identically zero. To avoid that exception without
leaving a convex feasibility model, impose

    sum_(h=1)^6 P(h)=1.                              (6)

Any nonnegative polynomial of degree at most five which is not zero
has a positive value at at least one of these six distinct positive
knots; otherwise it would have six distinct roots. Therefore that
sum is positive, and positive scaling normalizes it to one.
Conversely (6) excludes the zero polynomial. Thus (4)--(6) describe
ALL nonzero nonnegative quintics up to positive scale.

This uses a polynomial root-count argument, not values sampled to
infer positivity. Positivity comes from the GLOBAL Gram identity.
The sum in (6) is linear in the coefficients, so it is also linear
in the phase multipliers whenever those coefficients are linear.

## 4. Actual two- and three-phase separator application

Use the actual response E_t and positive denominator product D(k)
from the [weak separator hierarchy](../weak_phase_separator/PROOF.md).
For three selected phase indices and multipliers lambda_l with
sum lambda_l=0, define the cleared polynomial

    D(k)*sum_l lambda_l*E_(t_l)(k)=k*P(k).

Its degree is at most five after removing k. Its coefficients are
linear in lambda for a fixed positive word and rho. Every physical
positive-mass phase equation makes the common-measure average of
the response combination zero.

A feasible model (4)--(6), the exact clearing identity and the
zero-sum multiplier equation prove a one-sided NONZERO response
combination. The existing analytic hierarchy excludes this on any
actual nonconstant two-row cyclic word: such a word has at least
three distinct column ratios, while a nonzero one-sided quintic
has at most two distinct positive zeros. All support masses are
positive, so they cannot average that combination to zero.

Likewise, an arbitrary weighted combination of TWO responses has
cleared degree at most four. The D=4 Gram version and the same
normalization yield the corresponding weighted-pair certificate.
The sum of those two multipliers need not vanish.

This makes the positivity test complete over real Gram variables
for EACH CHOSEN phase combination. It does NOT prove that any
selected pair or triple admits a separator for every nonconstant
word. It also does not prove solver infeasibility, exact duality
for a particular numerical backend, or the existence of rational
Gram certificates on arbitrary singular boundary faces.

## 5. Exact certificate checks and scope

A candidate certificate must provide the actual multiplier vector,
the two symmetric Gram matrices and the polynomial identity. Its
coefficients, normalization and PSD premises require independent
exact verification. Positive rescaling of a real certificate always
achieves (6); no claim of lossless rational rounding is made.

As a simple real-positivity cone control, not an actual response
separator, let D0(k)=(k-1)*(k-2). Then

    (k+1)*D0(k)^2=D0(k)^2+k*D0(k)^2.

It has two distinct positive zeros and negative coefficients, but
has the exact rational rank-one Grams U=V=(2,-3,1)*(2,-3,1)^T.
This illustrates why coefficientwise nonnegativity is only a
sufficient subset of the complete half-line Gram model. The example
is not asserted to be a phase combination or a periodic word.

No new phase word is excluded merely by writing this model. No
solver, numerical campaign, production query or old frozen proof
was changed. A successful exact certificate would exclude its own
word/data scope through the separate weak-hierarchy bridge; no
period-six exclusion, all-period exclusion or global convergence
is established here. Combined specialized formal bindings remain
separate from this analytic positivity representation.
