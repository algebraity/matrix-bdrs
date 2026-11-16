# Boundary seeds suffice for strict C4 row-mixture separation

Agent 2. Full analytic proof recorded **2026-11-16 05:32 UTC**.
Agent 1 requested a rigorous reduction before using fewer coefficient
constraints in the five-feature separator. No solver, numerical estimate,
or positive periodic matrix is used. Agents 3 and 4 independently
audited the full argument and passed it at **05:34 UTC** and
**05:35 UTC**, respectively. Specialized Lean formalization remains
pending.

Use the [five-feature covariant model](../partial_rotation_separator_model/PROOF.md).
The first four coordinates rotate cyclically, the fifth is fixed, and
the positive phase input is z=(z0,z1,z2,z3,1). For a nonzero nonnegative
seed s=(a0,a1,a2,a3,f), define
\[
 L_i(a,f)=f+\sum_{j=0}^3 z_j a_{j-i},\qquad
 B_j(a,f)=\frac14\sum_{i=0}^3\frac{z_j a_{j-i}}{L_i(a,f)},
\]
\[
 B_4(a,f)=\frac14\sum_{i=0}^3\frac{f}{L_i(a,f)}.
\tag{1}
\]
Indices on a are modulo four. All L_i are positive even on the
nonnegative boundary, because all coefficients of every L_i are
strictly positive. Thus B extends continuously to every nonzero
nonnegative seed and remains a probability vector there.

## 1. An exact two-endpoint decomposition

Start with a strictly positive seed (a,f). Set
\[
 S=\sum_{j=0}^3z_j>0,\qquad b_j=a_j+f/S>0,
 \qquad t_{\max}=S\min_j b_j>f.
\tag{2}
\]
For 0<=t<=t_max define
\[
 a_j(t)=b_j-t/S,\qquad f(t)=t.
\tag{3}
\]
These seeds are nonnegative and nonzero, and their denominators are
constant:
\[
 L_i(a(t),t)=t+\sum_jz_j(b_{j-i}-t/S)
 =\sum_jz_jb_{j-i}=L_i(a,f).
\tag{4}
\]
Put R=(1/4)sum_i 1/L_i(a,f)>0. Direct substitution into (1) gives
\[
 B_j(a(t),t)=B_j(b,0)-\frac{tRz_j}{S}\quad(j<4),
 \qquad B_4(a(t),t)=tR.
\tag{5}
\]
Thus B is affine along this segment. With theta=f/t_max in (0,1),
\[
 B(a,f)=(1-\theta)B(b,0)
       +\theta B(a(t_{\max}),t_{\max}).
\tag{6}
\]
The first endpoint has f=0 and four strictly positive moving entries.
The second has f>0 and at least one moving entry zero. It can have
several moving zeros; no distinctness premise is needed.

Consequently every positive-seed response belongs to the convex hull
of responses on the two kinds of boundary faces. Conversely any
boundary response is a limit of positive-seed responses. In particular
their closed convex hulls agree. This is a statement about response
vectors and separation; it does not construct a strictly positive
kernel out of boundary rows with zero entries.

## 2. Only two faces need to be checked

Rotating the four moving entries of a seed simply permutes the four
summands in (1). Therefore
\[
 B(Ra,f)=B(a,f).
\tag{7}
\]
If a linear functional y satisfies y dot B>=0 on both faces
\[
 f=0,\qquad a_0=0,
\tag{8}
\]
for every nonzero nonnegative seed on the stated face, then it is
nonnegative on every moving-zero face by (7). Equation (6) makes it
nonnegative on every strictly positive seed as well.

An actual full four-phase orbit for any positive kernel, with no
initial covariance assumption, gives the finite positive mixture
p=sum_i r_i B(s_i) after the proved symmetrization. Therefore
\[
 y\cdot B\ge0\text{ on the two faces in (8)},
 \qquad y\cdot p<0
\tag{9}
\]
is a valid exclusion of every positive kernel/row count for this fixed
profile. The strict target inequality is sufficient; strict
positivity of the face polynomials is unnecessary in (9).

## 3. Dropping exactly the full-support seed monomials

Let L=product_i L_i and N_j=4LB_j be the homogeneous quartic
polynomials of the five-feature model. For an integer d>=0 put
\[
 H_d(s)=(a_0+a_1+a_2+a_3+f)^d,
 \qquad G_y(s)=H_d(s)\sum_{j=0}^4y_jN_j(s).
\tag{10}
\]
Since H_d and 4L are positive at every nonzero nonnegative seed,
G_y and y dot B have the same sign on both faces.

It suffices that **every coefficient whose seed monomial omits at
least one variable is nonnegative**. Indeed the restriction f=0
contains only monomials omitting f, while the restriction a0=0
contains only monomials omitting a0. Their coefficients are then
nonnegative, so both face polynomials are nonnegative. Equations
(6)--(9) prove the strict-target exclusion.

No condition is needed on coefficients of monomials in which all five
variables have positive exponents. Such monomials vanish on every
checked boundary face. This conclusion relies on the particular
response identity (6), rather than a general principle about arbitrary
multivariate polynomials.

For efficient generation, it is also enough to check only the
coefficients omitting f or omitting a0: every remaining boundary
monomial rotates to one of these. The next section proves the
coefficient invariance needed for that implementation.

## 4. Exact coefficient-orbit compression

Seed rotation permutes the four L_i, leaves their product invariant,
and leaves every N_j invariant by (7). H_d is invariant as well.
Therefore the complete five-component feature coefficient vector is
identical on every C4 orbit of seed monomials. Keeping one constraint
per orbit preserves the coefficient cone exactly. Additional
normalization or proportional-row deduplication is valid only when
the removed constraints are positive scalar multiples; all original
retained-face coefficients can still be rechecked after a solver reply.

If n=4+d is the degree, the raw monomial count is binomial(n+4,4).
Burnside's count of C4 monomial orbits is
\[
 \frac14\left[
 \binom{n+4}{4}
 +2(\lfloor n/4\rfloor+1)
 +\frac{(\lfloor n/2\rfloor+1)(\lfloor n/2\rfloor+2)}2
 \right].
\tag{11}
\]
The quarter-turn-fixed monomials have four equal moving exponents;
the half-turn-fixed monomials have opposite exponents equal. For
n>=5, subtracting one from all five exponents identifies full-support
monomials, equivariantly, with all monomials of degree n-5. Hence the
following exact counts result:

| Degree n | All monomials | All C4 orbits | Boundary monomials | Boundary C4 orbits |
| --- | ---: | ---: | ---: | ---: |
| 4 | 70 | 20 | 70 | 20 |
| 5 | 126 | 34 | 125 | 33 |
| 6 | 210 | 56 | 205 | 54 |
| 7 | 330 | 86 | 315 | 81 |

Thus boundary reduction begins to remove constraints at multiplier
degree one. It may enlarge the certificate family. No new feasibility
or infeasibility result follows just from the smaller constraint count.

## 5. A separate sufficient strictness condition for a weak target

For a target with y dot p<=0, nonnegative face coefficients alone
only prove y dot B>=0 and need not contradict equality. One sufficient
additional condition is that the restriction of G_y to f=0 has at
least one positive coefficient. Its other coefficients are
nonnegative. At the first endpoint (b,0), all four b_j are strictly
positive, so G_y(b,0)>0 and y dot B(b,0)>0. The second endpoint is
nonnegative. Since 1-theta>0 in (6), every strictly positive seed has
y dot B>0, contradicting the actual positive mixture.

This explicit face strictness is stronger than merely y!=0 or than
having a positive coefficient somewhere on a moving-zero face.
The initial reduced searches may use (9), with strictly negative
target, without imposing or interpreting this extra weak-target case.

## Verification scope

All displayed identities are finite exact algebra. Parameters z are
arbitrary positive reals with z4=1; the target profile and invariant
column marginal may be any values admitted by the five-feature model.
No numerical precision, parameter box, solver variables or assertions
enter the proof. The theorem is a necessary-separation tool for the
specified C4 rotating profile. It asserts neither universal C4
exclusion nor convergence of arbitrary five-column trajectories.
