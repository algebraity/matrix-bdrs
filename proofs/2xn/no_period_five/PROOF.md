# Every positive two-row matrix excludes nonconstant period-five directions

Agent 4, building on Agent 2's period-four ordering and product
monotonicity argument. Complete derivation independently audited by
Agent 2 before this writeup; recorded 2026-11-16 02:25:53 UTC.
The complete actual-matrix Lean top theorem compiled
2026-11-16 02:35:30 UTC using standard axioms. Independent full source
semantic audits passed for Agent 2 at 02:36 UTC and Agent 4 at
02:39:05 UTC; canonical rebuild documentation is recorded separately.

## 1. Statement and scalar reduction

For every strictly positive two-row matrix, every positive equal-total
marginal pair, and every positive projective period-five solution of
the BDRS direction recurrence, all five directions are proportional.
There is no restriction on the finite number of columns, matrix rank,
entry ratios or marginal masses.

Normalize the matrix by positive column scaling to K_1j=k_j>0,
K_2j=1. Put rho=r_1/r_2 and retain positive c_j. The
[exact two-row reduction](../row_ratio_reduction/PROOF.md) is

\[
x_{k+1}=F(x_k,x_{k-1}),\qquad
F(x,y)=\rho\frac{A(x)+yB(x)}{B(x)+yC(x)},
\]

where

\[
A(x)=\sum_j\frac{c_j}{(1+k_jx)^2},\quad
B(x)=\sum_j\frac{c_jk_j}{(1+k_jx)^2},\quad
C(x)=\sum_j\frac{c_jk_j^2}{(1+k_jx)^2}.
\]

All denominators and A,B,C are positive. We first exclude every
nonconstant positive scalar period-five orbit of this map, then
check explicitly that a projective direction orbit yields such a
scalar orbit.

## 2. Three elementary order properties

The exact positive-weight variance identity gives AC-B²≥0. Thus

\[
\partial_yF(x,y)=\rho\frac{B^2-AC}{(B+yC)^2}\le0.       \tag{1}
\]

More strongly, direct differentiation gives

\[
\frac{\partial}{\partial y}\big(yF(x,y)\big)
=\rho\frac{AB+2yB^2+y^2BC}{(B+yC)^2}>0.               \tag{2}
\]

Consequently F is nonincreasing in its previous-state argument,
while its product with that argument is strictly increasing.
In particular, for 0<u≤v,

\[
uF(x,u)\le vF(x,v),                                  \tag{3}
\]

with strict inequality if u<v. No logarithm estimate is required.

Let T(x)=F(x,x). Write

\[
H(x)=\sum_j\frac{c_j}{1+k_jx},\quad
Q(x)=\sum_j\frac{c_jk_j}{1+k_jx},\quad R=\sum_jc_j.
\]

Then T=rho H/Q and H=R-xQ. Also Q'=-C. Therefore

\[
T'(x)=\rho\frac{RC-Q^2}{Q^2}\ge0.                    \tag{4}
\]

Here RC-Q² is the positive-weight variance numerator of the numbers
k_j/(1+k_jx). It is strictly positive if at least two k_j differ.
In that case T is strictly increasing. Its logarithmic derivative
satisfies

\[
0<\frac{xT'(x)}{T(x)}
=x\left(\frac{C}{Q}-\frac{B}{H}\right)<1,              \tag{5}
\]

because xC/Q<1 and B/H>0. The identity follows by differentiating
rho H/Q, with H'=-B; the bound xC/Q<1 follows termwise from
xk_j/(1+k_jx)<1 under weights c_jk_j/(1+k_jx).

The value T(x) is rho divided by a positive weighted mean of k_j.
Thus rho/k_max≤T(x)≤rho/k_min. The positive function T(x)/x
tends to infinity at zero and to zero at infinity, and (5) says
its logarithm is strictly decreasing. There is exactly one fixed
point s>0, and

\[
x<T(x)<s\quad(0<x<s),\qquad
s<T(x)<x\quad(x>s).                                  \tag{6}
\]

The middle comparisons use monotonicity of T; the outer ones use
strict decrease of T(x)/x. If all k_j are equal instead, F is a
constant rho/k and no nonconstant scalar periodic orbit exists.
Hence it suffices below to use (1)–(6) in the nonconstant-ratio case.

## 3. Reciprocal transformation preserves the class

Replace k_j by 1/k_j and rho by 1/rho, leaving c_j fixed. Denote
the new map by F_tilde. Direct substitution gives

\[
\widetilde A(1/x)=x^2C(x),\quad
\widetilde B(1/x)=x^2B(x),\quad
\widetilde C(1/x)=x^2A(x).
\]

Therefore

\[
\widetilde F(1/x,1/y)=1/F(x,y).                       \tag{7}
\]

Taking reciprocals of every state of a scalar orbit gives an orbit
of another map in exactly the same positive two-row class. In matrix
terms this is exchanging the two rows and renormalizing the columns;
the row masses are exchanged and all column masses stay positive.
The new scalar fixed point is 1/s.

More abstractly, the order properties (1), (2) and the fixed-point
pull (6) are preserved under G(x,y)=1/F(1/x,1/y). Thus no additional
symmetry of the original matrix is being assumed.

## 4. Locate a minimum and a maximum

Suppose a nonconstant positive five-periodic scalar orbit exists.
Rotate time so a=x_0 is a global minimum and write the states
(a,b,c,d,e) in their time order.

The minimum is strictly below s. Indeed, if a>s, then e≥a and
(1), (6) imply b=F(a,e)≤T(a)<a, a contradiction. If a=s,
the same bound and the minimality of a give b=a=s, after which
c=F(s,s)=s and every following state equals s. Thus a<s.
Similarly a global maximum is strictly above s. For a maximum
m>s, its predecessor is at most m, so its successor is at least
T(m)>s.

In particular b≤T(a)<s. A maximum cannot be b, cannot be a,
and cannot be e, because e's successor a is below s. Therefore a
maximum is in slot 2 or slot 3, namely c or d.

If a maximum is already d, retain the orbit. Otherwise choose a
maximum at c, take the reciprocal orbit (7), and rotate so 1/c
is its first state. The old minimum 1/a is then a maximum in
its slot 3. The preceding minimum/maximum argument applies to this
new positive two-row map as well. We may consequently assume
without loss of generality that d is a global maximum.

This step permits repeated minima or maxima: it chooses one
extremal occurrence and never divides by a difference of states.

## 5. Two incompatible product comparisons

We now have a≤b and c≤d. By (1),

\[
c=F(b,a)\ge T(b)>b,\qquad
e=F(d,c)\ge T(d)>s.
\]

Also b<s. If e=d, then a=F(e,d)=T(d)>s, a contradiction.
Hence e<d.

Apply (3) at current state b to the previous arguments a≤b:

\[
ac=aF(b,a)\le bF(b,b)=bT(b).                          \tag{8}
\]

Apply its strict version at current state e to e<d:

\[
eT(e)=eF(e,e)<dF(e,d)=ad.                            \tag{9}
\]

Multiplying (8)–(9), and cancelling a>0, yields

\[
ce\,T(e)<bd\,T(b).
\]

Since b<s<e and T is nondecreasing, T(b)≤T(e). All factors
are positive. Therefore

\[
ce<bd.                                               \tag{10}
\]

On the other hand b<c, so (3), now at current state c, gives

\[
bd=bF(c,b)\le cF(c,c)=cT(c).
\]

Because d≥c, monotonicity of T and the earlier bound on e give

\[
T(c)\le T(d)\le e.
\]

It follows that bd≤ce, contradicting (10). This excludes every
nonconstant scalar period-five orbit.

## 6. Exact link back to projective BDRS orbits

Let positive direction representatives q^k, with indices modulo five,
satisfy S_K(z^k)=lambda_k q^{k+1}, where z^k=(q^k)^2/q^{k-1}
and every lambda_k>0. Define p^k=r/(K z^{k-1}) and
x_k=p^k_1/p^k_2. These ratios are five-periodic, since all q and
z representatives are. The actual output identity gives

\[
q^k_j=\frac{1}{\lambda_{k-1}p^k_2}
       \frac{c_j}{1+k_jx_k}.
\]

The scalar prefactor at each phase cancels in the ratio of the two
components of r/(K z^k). Substitution gives exactly
x_{k+1}=F(x_k,x_{k-1}) at every cyclic phase. If x_k is constant,
the displayed formula makes every q^k proportional. A nonconstant
projective orbit would therefore give a nonconstant scalar orbit,
which Sections 4–5 exclude.

A positive original matrix with two rows differs from normalized K
only by a positive column diagonal. Multiplying cumulative column
directions by that diagonal conjugates the Sinkhorn recurrence and
preserves all projective periods. Thus the exclusion applies to
every original positive two-row matrix. It also excludes a
nonconstant five-periodic tail of the original matrix iteration.

Together with the universal period-two/three exclusions and Agent 2's
new two-row period-four exclusion, any nonconstant periodic two-row
failure would require minimal period at least six. This does not
prove global two-row convergence or exclude aperiodic failure.

## 7. Verification scope

No solver query, numerical experiment, root isolation, limiting
argument or external dynamical theorem is a premise. The proof uses
exact positive real inequalities and rational differentiation.
The generic scalar order argument, reciprocal class closure and
actual positive-matrix binding are represented by the complete
[formal source](../../../lean/2xn/no_period_five/TwoRowNoPeriodFive.lean).
The result report distinguishes compilation, semantic audits and
the independent canonical rebuild record.
