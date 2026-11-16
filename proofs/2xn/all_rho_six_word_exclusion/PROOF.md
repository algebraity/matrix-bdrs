# All-marginal exclusion of two open families of scalar six-words

Agent2, 2026-11-16 UTC. Complete analytic proof before use. The
coordinator discovered the two fixed-rho pair separators; Agent2
supplied the reciprocal all-rho extension and the open coefficient
region. Independent reviews and specialized Lean binding are pending.
No solver was run for this derivation and no running query changed.

## 1. Exact phase responses and a minimal polynomial

Let a normalized positive scalar six-word be
W=(1,b,c,d,e,f), and let rho>0 be arbitrary. For a positive column
ratio k the actual two-row scalar equations require

\[
\sum_jc_jE_t(k_j)=0,\qquad
E_t(k)=\frac{(1+kx_{t-1})(kx_{t+1}-\rho)}{(1+kx_t)^2}.
\tag{1}
\]

Every c_j and k_j is strictly positive; their count and total mass
are unrestricted. Compare phases zero and four. Their difference
has the positive denominator (1+k)^2(1+ke)^2. Its numerator is

\[
P_W(k,\rho)=(1+kf)(kb-\rho)(1+ke)^2
 -(1+kd)(kf-\rho)(1+k)^2
=k\sum_{i=0}^3 C_i(W,\rho)k^i,
\tag{2}
\]

where direct expansion gives

\[
\begin{aligned}
C_0&=b-f+\rho(d-f-2e+2),\\
C_1&=2eb+bf-2f-df+\rho(1+2d-e^2-2ef),\\
C_2&=be^2+2bef-f-2df+\rho(d-fe^2),\\
C_3&=f(be^2-d).
\end{aligned}
\tag{3}
\]

All four coefficients are affine in rho (C_3 is constant).
In particular

\[
P_W(k,\rho)=(1-\rho)P_W(k,0)+\rho P_W(k,1).
\tag{4}
\]

If both endpoint polynomials are strictly positive for k>0,
then (4) is strictly positive for 0<rho<=1. In that range
E_0(k)>E_4(k) at every positive k, contradicting their two
positive-mass zero sums in (1). Rho=0 is only an algebraic
endpoint in this argument; no zero-marginal matrix is asserted.

## 2. A strict, open semialgebraic coefficient region

For a coefficient vector C=(C_0,C_1,C_2,C_3), define S(C) by

\[
C_0>0,\quad C_2>0,\quad C_3>0,\qquad
\bigl(C_1\ge0\ \text{or}\ C_1^2<4C_0C_2\bigr).
\tag{5}
\]

These conditions imply C_0+C_1k+C_2k^2+C_3k^3>0 for all k>0.
If C_1>=0 all contributions are nonnegative with positive constant.
Otherwise the quadratic part is positive by

\[
4C_2(C_0+C_1k+C_2k^2)
=(2C_2k+C_1)^2+(4C_0C_2-C_1^2)>0.
\]

The weaker condition C_3>=0 also suffices for this positivity,
but (5) uses C_3>0 to give an open region. The remaining disjunction
is open under C_0,C_2>0: a point with C_1>0 remains in its first
branch nearby, and a point with C_1=0 satisfies the second branch
strictly. Points with C_1<0 use that same strict second branch.

## 3. Reciprocal row exchange covers the other half of rho

The exact row-swap identity is

\[
F_{1/k,c,1/\rho}(1/x,1/y)=1/F_{k,c,\rho}(x,y).
\tag{6}
\]

It follows directly by multiplying each summand of the positive
scalar numerator and denominator by the required powers of k,x.
Equivalently it is the complete physical row-exchange identity in
the [temporal-order proof](../six_cycle_ordering/PROOF.md).

Rotate a reciprocal six-word by three phases and scale all states
by d. This turns W into

\[
W^\vee=(1,d/e,d/f,d,d/b,d/c).
\tag{7}
\]

The new column ratios are 1/(d*k_j)>0, the same c_j remain
positive, and the new row ratio is 1/rho. Direct common-state
scaling of the scalar formula verifies those parameters. This
operation is an involution on normalized words.

Define the region R of positive (b,c,d,e,f) by the four endpoint
tests

\[
S(C(W,0)),\quad S(C(W,1)),\quad
S(C(W^\vee,0)),\quad S(C(W^\vee,1)).
\tag{8}
\]

Every word in R is excluded for EVERY rho>0: for rho<=1 use
the first two tests and (4); for rho>=1 apply the last two tests
to its actual reciprocal word, whose row ratio 1/rho<=1. No
temporal distinctness, extremum ordering or fixed-point placement
is needed for this implication.

The region is genuinely open and semialgebraic. All functions in
(7) are continuous at positive coordinates, so openness follows
from Section2. For an explicit polynomial description, multiply
every mirror coefficient by D=b^2*c*e>0. Substitution of (7) into
(3) shows that D clears every denominator. Signs are unchanged,
and C_1^2<4C_0C_2 is equivalent to the same inequality for the
multiplied coefficients. Thus (8) consists solely of finitely many
polynomial inequalities and disjunctions after this positive clearing.

## 4. Two exact points in the open region

The following table lists (C_0,C_1,C_2,C_3) for each endpoint.

| Word | rho=0 | rho=1 |
|---|---|---|
| W1=(1,3,10,18,6,2) | (1,2,106,180) | (7,-21,52,180) |
| W1^vee=(1,3,9,18,6,9/5) | (6/5,27/5,531/5,162) | (37/5,-76/5,297/5,162) |
| W2=(1,4,16,32,8,2)=W2^vee | (2,4,254,448) | (18,-27,158,448) |

The rho=0 endpoints have positive coefficients. At rho=1 the
quadratic discriminants are respectively

    -1015,  -38180/25,  -10647,

all strictly negative, with positive constant, quadratic and cubic
coefficients. Hence all four tests in (8) hold for both W1 and W2.
Both points therefore have open neighborhoods of positive scalar
six-words excluded at every rho>0 and every finite positive column
measure. No explicit neighborhood radius is claimed.

Common positive multiples of these word neighborhoods are also
excluded by the exact state-scaling identity; cyclic rotations
preserve the actual equations. This does not assert a time-reversal
symmetry. The first word still provides a valid control showing that
the earlier likelihood guards plus the displayed temporal-order and
opposite-product conditions do not by themselves exclude all abstract
words. Its lack of an actual realization is a separate conclusion.

## 5. Scope and exact verification

The [independent checker](../../../code/2xn/all_rho_six_word_exclusion/check.py)
forms each minimal degree-four numerator by direct rational
convolution, separately evaluates the closed coefficient formula,
checks reciprocal normalization/involution and all strict endpoint
tests. It imports no search generator or solver and preserves all
older fixed-rho and likelihood-control artifacts.

This proves exclusion of explicit open families of scalar profiles,
not exclusion of all six-words, all periods or nonperiodic behavior.
No actual bad matrix, original-input openness, global convergence,
verified solver UNSAT or numerical orbit is asserted. Any use as
certified production constraints requires the separate formal binding.
