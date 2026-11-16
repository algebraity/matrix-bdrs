# Weak separators involving two or three scalar phases

Coordinator, 2026-11-16 UTC. Complete analytic derivation before use.
This extends Agent4's pair-difference crossing argument. Independent
review and a specialized Lean binding remain separate. No running
query is changed and no global convergence theorem is asserted.

## 1. Actual positive scalar cycles and distinct column classes

Let rho>0, k_j>0 and c_j>0 be finite physical two-row data. Suppose
a positive scalar word x_t, indexed cyclically modulo p, satisfies
the exact recurrence in the
[row reduction](../row_ratio_reduction/PROOF.md). Define

    E_t(k)=(1+k*x_(t-1))*(k*x_(t+1)-rho)/(1+k*x_t)^2.

Every denominator is positive and every actual phase obeys

    sum_j c_j*E_t(k_j)=0.                              (1)

Let d be the number of DISTINCT values among the k_j. Equal values
may be grouped by adding their positive masses. If d=1, the scalar
map is the constant rho/k, so a cyclic word is constant. Otherwise
the scalar realization below has its required two distinct ratios.
If the word is nonconstant, then d>=3. Indeed, d=2 gives two proportional
column classes of the normalized kernel with columns (k_j,1).
The [complete two-column-class convergence theorem](../../mxn/two_column_directions/PROOF.md)
excludes a nonconstant positive periodic profile: the
[scalar realization](../scalar_cycle_realization/PROOF.md) produces
a valid original input/start, and positive column recentering
preserves its column classes. Thus a nonconstant scalar cycle would
contradict that already proved all-start convergence theorem.
This argument uses its full positive-pair realization, not a
convergence assumption on an unrelated original initial slice.

## 2. Clearing a finite combination without losing repeated states

For a positive integer r, select r phase indices t_1,...,t_r and
real coefficients lambda_l.
Repeated indices or repeated current-state values are permitted.
Put

    L(k)=sum_l lambda_l*E_(t_l)(k),
    D(k)=product_l (1+k*x_(t_l))^2,
    P(k)=sum_l lambda_l*(1+k*x_(t_l-1))
                     *(k*x_(t_l+1)-rho)
                     *product_(h!=l) (1+k*x_(t_h))^2.

Then D(k)>0 for k>0 and P(k)=D(k)*L(k). This identity remains
valid if denominator factors coincide: the displayed product
retains their multiplicities. Each summand has degree at most2r,
so deg P<=2r whenever P is nonzero. At zero,

    P(0)=-rho*sum_l lambda_l.                          (2)

Consequently, if the coefficients sum to zero, P(k)=k*Q(k) for
a polynomial Q of degree at most2r-1. No division by a state
difference, distinct-state assumption or root approximation occurs.

Linearity and (1) give the exact finite weighted identity

    sum_j c_j*L(k_j)=0.                               (3)

If P is nonnegative throughout k>0, then every L(k_j)>=0;
strictly positive c_j and (3) force P(k_j)=0 at EVERY physical
column ratio. The same conclusion follows for a nonpositive P
by replacing it with -P. Thus a one-sided P has at least d
distinct positive zeros, unless it is identically zero.

## 3. The elementary root count and the general hierarchy

A nonzero real polynomial which is one-sided on the positive axis
has even multiplicity at each positive zero. To verify this, factor
it at such a zero a as (k-a)^m*G(k), with G(a)!=0. Continuity makes
G have one nonzero sign near a. Odd m would then reverse the sign
of the polynomial across a, inside the positive axis. Hence m is
even. Repeated polynomial division by its distinct real linear
factors shows that q distinct positive zeros require degree>=2q.
This also proves that a nonzero constant has no such zeros.

Apply this count to the P of Section2. If it is nonzero and
one-sided, then (3) and the d distinct physical ratios require

    2d<=deg P<=2r.                                   (4)

Therefore a one-sided nonzero combination of r phases is impossible
whenever r<d. If sum lambda_l=0, factor k as above. For k>0,
Q has the same sign and the same positive zeros as P, so instead

    2d<=deg Q<=2r-1.                                 (5)

This is impossible whenever r<=d. The zero-polynomial case is
explicitly exempt: nonzero multipliers can yield an identically
zero combination, and no contradiction is inferred then.

## 4. Consequences for every nonconstant two-row cyclic word

Section1 gives d>=3, without restricting the number of physical
columns or the period. Equations(4)-(5) therefore imply:

* Any linear combination of at most TWO phase responses must be
  identically zero or take both positive and negative values on
  the positive axis.
* Any linear combination of at most THREE phase responses whose
  coefficients sum to zero must likewise be identically zero or
  take both positive and negative values on the positive axis.

These statements permit zeros of a nonzero separator. They are
stronger than requiring strict positivity at every k. The special
pair difference E_i-E_j has degree at most3 after its factor k
is removed; it has at most one positive zero if one-sided. Agent4's
separate pair-difference proof thus does not need the d>=3 input,
whereas the weighted-pair and zero-sum-triple consequences above
use the already proved two-column-class theorem.

These are necessary conditions on an assumed ACTUAL finite positive
cycle. They do not show that remaining scalar words have a positive
matrix realization, exclude every period, prove aperiodic convergence,
or supply a solver verdict. Testing one-sidedness for finitely many
chosen combinations also does not quantify over all multipliers.
No floating-point arithmetic, solver proof, external theorem or
numerical experiment is a premise of this analytic argument.
