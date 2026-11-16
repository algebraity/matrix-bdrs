# Shared-measure Hermite constraints and total positivity

Agent3, 2026-11-16 UTC. Complete derivation before finite calibration.
This supplies necessary multiphase constraints of every positive
two-row scalar word. It does not exclude period six, prove global
convergence, or change a production query. Specialized Lean binding
of this combined hierarchy remains pending.

## 1. One Stieltjes function for every phase

Let the physical positive column ratios be k_j, their positive masses
c_j, R=sum c_j, and rho>0. Put s_j=1/k_j>0 and

    Q(x)=sum_j c_j/(x+s_j),
    D(x)=sum_j c_j/(x+s_j)^2=-Q'(x),     x>0.

The exact actual transition from previous y and current x to next z
is the zero of the common-measure response

    sum_j c_j*(1+k_j*y)*(k_j*z-rho)/(1+k_j*x)^2=0.

For a positive reciprocal pole s, direct polynomial division gives

    (s+y)*(z-rho*s)/(s+x)^2
      =-rho+A/(s+x)+B/(s+x)^2,
    A=z-rho*y+2*rho*x,
    B=(y-x)*(z+rho*x).

Consequently the exact transition is equivalent to

    A*Q(x)+B*D(x)=rho*R.                              (1)

No division by y-x or z-x occurs. For a p-word use its actual
cyclic previous, current and next values at each phase, and put
q_i=Q(x_i), d_i=D(x_i). Every phase satisfies (1) for ONE common
Q. Equal knots must have equal q and d; they are not independent
interpolation values. Positivity gives q_i>0, d_i>0 and
q_i-x_i*d_i>0. Equation (1) is linear in q_i,d_i when the word
and rho are fixed. The mass may be normalized to R=1 because a
common positive mass scale leaves the actual scalar map unchanged.

## 2. Two Hermite/Loewner kernels

For any positive observation knots x,y define

    G0(x,y)=sum_j c_j/[(x+s_j)*(y+s_j)],
    G1(x,y)=sum_j c_j*s_j/[(x+s_j)*(y+s_j)].

Exact subtraction of the finite fractions gives, when x!=y,

    G0(x,y)=[Q(x)-Q(y)]/(y-x),
    G1(x,y)=[x*Q(x)-y*Q(y)]/(x-y).                    (2)

Their continuous diagonal values are

    G0(x,x)=D(x),
    G1(x,x)=Q(x)-x*D(x).                              (3)

Thus all entries at the phase knots are explicit linear expressions
in q_i,d_i, with only fixed knot differences in the denominators.
The exact finite sum formulas include equal row/column knots without
forming 0/0. For any real coefficients v_a, finite expansion gives

    sum_(a,b) v_a*Gnu(x_a,x_b)*v_b
      =sum_j c_j*s_j^nu*[sum_a v_a/(x_a+s_j)]^2>=0,
    nu=0 or 1.

In particular both principal Hermite matrices are positive semidefinite.
The stronger cross-minor statements below do not follow merely from
positive semidefiniteness of an arbitrary matrix.

## 3. Exact determinant identity for every ordered cross-minor

Choose r positive row knots x_1<...<x_r and r positive column knots
y_1<...<y_r. The two lists may overlap. Let
V(x)=product_(a<b)(x_b-x_a), and define V(y) similarly.
For each subset I of r physical columns, enumerate its pole values
in the same chosen column order and let
V(s_I)=product_(i<j in I)(s_j-s_i). Then finite determinant expansion
gives the exact identity

    det[Gnu(x_a,y_b)]_(a,b=1..r)
      = V(x)*V(y) * sum_(I, |I|=r)
          [(product_(j in I) c_j*s_j^nu)*V(s_I)^2
           / product_(a=1..r, j in I)
                 (x_a+s_j)*(y_a+s_j)],               (4)
    nu=0 or 1.

Here is a self-contained derivation. The Cauchy determinant is

    det[1/(x_a+s_j)]_(a,j=1..r)
      =V(x)*V(s)/product_(a,j)(x_a+s_j).

Multiplying its determinant expansion by all denominators gives a
polynomial alternating separately in x and s. It is divisible by
both Vandermonde products. Its total degree equals their combined
degree r(r-1), so the remaining factor is a constant. Multiplying by
x_r+s_r and setting x_r=-s_r reduces that constant to the one for
r-1: the factors involving the last row and column cancel, including
their signs. The case r=1 has constant one, proving the formula.
Repeated pole values follow either by the same polynomial identity
or continuity.

Finally expand the determinant of the finite product
C_x*diag(c_j*s_j^nu)*C_y^T. Terms using a repeated selected column
cancel by antisymmetry. Grouping the distinct selections by their
unordered subsets gives one product of the two Cauchy determinants
per subset. This is (4). It uses finite algebra only.

Every summand in (4) is nonnegative, independently of the chosen
enumeration of physical columns. If d is the number of DISTINCT
pole values, at least one summand is positive precisely when d>=r.
Thus every ordered r-by-r cross-minor is strictly positive for
d>=r and zero for d<r. The latter also follows from the feature
matrix rank bound. Repeated column ratios are therefore included.

For example, the two-by-two formula is

    (x2-x1)*(y2-y1) * sum_(i<j)
       [c_i*c_j*(s_i*s_j)^nu*(s_j-s_i)^2
        / product_(a=1,2; l=i,j)(x_a+s_l)*(y_a+s_l)].

It controls arbitrary ordered cross-minors, including ones with
disjoint row and column knot sets; it is not limited to principal
two-by-two determinants.

## 4. Strict third-order constraints for a nonconstant cyclic word

A nonconstant actual scalar cyclic word must have at least THREE
distinct physical column ratios. With a single ratio the scalar
map is constant. With exactly two ratios the positive matrix has
at most two proportional column classes, and the existing fully
formal [all-start convergence theorem](../../../lean/mxn/two_column_directions/VERIFICATION.md)
applies. To check the connection, realize the scalar word by the
exact positive profile q_j(x)=c_j/(1+k_j*x), seed K*diag(q(x0)),
and start q(x0)/q(x_(p-1)), as in the
[original scalar realization proof](../row_ratio_reduction/PROOF.md).
Two distinct ratios make the profile curve projectively injective;
the nonconstant word then gives a nonconstant periodic matrix tail,
contradicting convergence. Positive column scaling of the seed
does not increase its number of proportional column classes.
If needed choose row masses with total R and ratio rho; all
hypotheses of that convergence theorem are then satisfied.

Therefore ANY nonconstant positive scalar p-word in this physical
class has d>=3. For any three ordered DISTINCT knots selected from
its phase values, and any three ordered distinct column knots
selected from its phase values, BOTH third-order cross-minors in
(4) are strictly positive. The same statement holds for all first-
and second-order minors. If fewer than three distinct phase values
are present, no three distinct phase knots are asserted to exist;
the lower-order statements and shared Hermite equations still hold.
No least-period or pairwise-distinct-phase assumption is inserted.

This uses column-class count, not ordinary matrix rank. A two-row
matrix has rank at most two even when it has many distinct column
ratios. Nothing here extends the theorem to arbitrary rank-two
matrices with more physical rows.

## 5. Finite-model scope and the remaining problem

At DISTINCT phase knots, (1)--(3) and strict ordered minors through
order three form necessary rational constraints on just q_i,d_i,
the temporal word and rho. Use symmetry G(x,y)=G(y,x) to orient
each distinct pair with positive larger-minus-smaller denominator.
After positively clearing those differences the constraints are
polynomial. Repeated phase
values instead share q,d and use the exact diagonal values in (3).
They bind all phases to the SAME positive measure and retain
arbitrary positive rho; no fixed-rho specialization is needed.

Common positive scaling of all scalar states and all reciprocal
poles by lambda sends Q to Q/lambda and D to D/lambda^2.
Equation (1) and every determinant sign are preserved. Thus the
documented minimum-phase normalization is compatible with these
constraints. Neither a support-size cutoff nor a positive mass floor
is assumed.

Only NECESSITY is established. No converse interpolation theorem,
semidefinite feasibility certificate, all-period exclusion, period-six
exclusion, or global two-row convergence follows from this derivation.
The positive Stieltjes search has the separately proved constructive
finite-measure realization, so any of its nonconstant cyclic words
also obey these necessary constraints; no solver benefit is asserted.
No solver, numerical campaign or production query was changed.
