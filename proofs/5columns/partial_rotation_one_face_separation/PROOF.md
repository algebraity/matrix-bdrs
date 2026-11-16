# One boundary face suffices when the separator's fiber slope is known

Agent4. Complete analytic derivation recorded **2026-11-16 05:39 UTC**.
Agents2 and4 independently derived this refinement. It builds on the
frozen [two-face reduction](../partial_rotation_boundary_reduction/PROOF.md)
and [five-feature orbit model](../partial_rotation_separator_model/PROOF.md).
No solver or external theorem is used. Agent2's complete independent
[analytic/source audit](../../../results/5columns/partial_rotation_one_face_separation/AGENT2_AUDIT.md)
passed at **2026-11-16 05:41 UTC**. New Lean formalization is pending.
This is a candidate separation tool,
not a new periodic-matrix result or a universal C4 exclusion.

Fix z0,z1,z2,z3>0 and fixed input z4=1. All notation below concerns
one four-row orbit of a five-entry seed, with the first four entries
rotating and the last fixed.

## 1. The exact slope of a linear functional

For a strictly positive seed (a0,a1,a2,a3,f), put

\[
S=\sum_{j<4}z_j,\qquad b_j=a_j+f/S,\qquad
t_{\max}=S\min_{j<4}b_j>f>0.
\]

On the nonnegative segment a_j(t)=b_j−t/S, fixed entry t,
0≤t≤t_max, all four positive row denominators stay constant.
Writing R=(1/4)sum_i1/L_i>0, the response satisfies

\[
B_j(t)=B_j(0)-tRz_j/S\ (j<4),\qquad B_4(t)=tR.
\tag{1}
\]

For any y∈R5, define the scalar

\[
C_y=y_4-\frac1S\sum_{j<4}y_jz_j.
\tag{2}
\]

Taking the linear functional of (1) proves the exact identity

\[
\boxed{y\cdot B(t)=y\cdot B(0)+tR C_y.}
\tag{3}
\]

Its sign is controlled by a single linear expression in y:

\[
S C_y=S y_4-\sum_{j<4}z_jy_j.
\tag{4}
\]

Since S>0, the signs in (2) and (4) agree. No derivative, approximation
or nonzero contrast assumption enters this calculation.

## 2. Two sufficient one-face tests for a strict target

The two cases below are separate valid sufficient conditions.

**Increasing case.** Suppose C_y≥0 and y dot B≥0 for every nonzero
nonnegative seed on the fixed-zero face f=0. For an arbitrary strictly
positive seed, its endpoint at t=0 has four positive moving entries.
Equation (3), evaluated at t=f, gives y dot B(f)≥y dot B(0)≥0.

**Decreasing case.** Suppose C_y≤0 and y dot B≥0 for every nonzero
nonnegative seed on one moving-zero face, say a0=0. Rotating a seed
permutes its four orbit rows without changing its response, so the
same bound holds on every moving-zero face. The endpoint at t_max
has at least one moving zero and fixed entry t_max>0. Equation (3)
therefore gives y dot B(f)≥y dot B(t_max)≥0.

In either case, if y dot p<0 for the prescribed target, no positive
finite row-mixture can equal p. The proved symmetrization model extends
the contradiction to every positive kernel and every positive row
count realizing the full prescribed C4 orbit, without an original
kernel covariance assumption.

Only one face is needed in each sign branch. The claim is sufficient
for separation; it does not assert that nonnegative polynomial
coefficients characterize every nonnegative face polynomial.

## 3. A strict slope supplies the strictness needed for a weak target

There is a useful stronger conclusion for interior seeds.

If C_y>0 in the increasing case, then fR C_y>0 in (3). Thus
y dot B(f)>0 for **every** strictly positive seed, even if the
fixed-zero face polynomial is identically zero.

If C_y<0 in the decreasing case, then

\[
y\cdot B(f)-y\cdot B(t_{\max})
=(f-t_{\max})R C_y>0,
\]

because f<t_max and R>0. Again every strictly positive seed has
y dot B(f)>0, including cases where the endpoint has several moving
zeros or all moving entries zero.

Consequently **y dot p≤0** already excludes every positive row mixture
in either strict-slope branch. No additional positive face coefficient
is required. This relies on strict positivity of the original seed,
which puts it strictly between the two endpoints. At C_y=0 one may
use the separate strict-face condition in the two-face theorem, but
the present slope argument alone gives no strictness.

## 4. Exact polynomial and linear formulations

Let L be the product of the four positive row denominators and let
N_j=4L B_j. For an integer d≥0, set

\[
G_y(s)=\left(\sum_{j=0}^4s_j\right)^d\sum_{j=0}^4y_jN_j(s).
\tag{5}
\]

Its sign equals that of y dot B at every nonzero nonnegative seed.
For the increasing case it suffices to require nonnegative coefficients
only for the restriction f=0. For the decreasing case it suffices to
require nonnegative coefficients only for the restriction a0=0.
Seed rotation supplies the other moving-zero faces. Every polynomial
coefficient is linear in y; so is (4).

For rational fixed z and target, each branch is therefore an exact
linear-arithmetic certificate model. A strict slope can be normalized
as S C_y≥1 or S C_y≤−1 respectively, since positive scaling of y
preserves all homogeneous coefficient inequalities and a weak target
condition. A strict target can similarly be normalized as y dot p≤−1.
Any valid solver reply still needs its exact retained-face coefficient,
slope and target replay and the matching formal semantic theorem.

## 5. Coefficient counts before further algebraic deduplication

Put n=4+d. The fixed-zero face has four moving variables. The number
F(n) of C4 monomial orbits is

\[
F(n)=\frac14\left[
\binom{n+3}{3}+2\mathbf1_{4\mid n}
+\mathbf1_{2\mid n}(n/2+1)\right].
\tag{6}
\]

The quarter-turn fixes a monomial only when all four exponents are
equal. The half-turn fixes it when opposite exponents agree, giving
n/2+1 choices for even n. Counting these fixed monomials proves (6),
or they can be enumerated directly.

For the moving-zero family, let M(n) count complete C4 orbits with
at least one moving exponent zero. The two-face theorem's boundary
orbit count includes M(n) and also the fixed-zero monomials with all
four moving exponents positive. Subtracting one from those four
positive exponents identifies the latter with four-variable monomials
of degree n−4, equivariantly. Thus

\[
M(n)=\text{boundary-orbits}(n)-F(n-4).
\tag{7}
\]

Every orbit counted by M(n) has a representative on a0=0. The resulting
counts are

| Total degree n | Fixed-zero face C4 orbits F(n) | Moving-zero family C4 orbits M(n) |
| --- | ---: | ---: |
| 4 | 10 | 19 |
| 5 | 14 | 32 |
| 6 | 22 | 51 |
| 7 | 30 | 76 |

Individual feature coefficient vectors agree on each complete C4 seed
monomial orbit, by the two-face theorem. These are monomial-orbit
constraint counts; accidental zero or positive-proportional feature
rows may permit additional exact deduplication. No independent-rank
claim is made.

The [exact checker](../../../code/5columns/partial_rotation_one_face_separation/check.py)
enumerates these finite monomial classes and verifies the response,
fiber and slope identities on specified exact rational data, including
tie and pure-fixed endpoints. The general proof is the algebra above;
finite examples are not used to infer a universal identity.

## 6. The increasing branch has an exact four-feature projection

There is a useful further reduction for the increasing branch. Set

\[
\widetilde p_j=p_j+p_4z_j/S\quad(j<4).
\tag{8}
\]

It is a positive probability vector. Equation (1) gives the exact
response identity

\[
B_j(a,f)+B_4(a,f)z_j/S=B_j(b,0).
\tag{9}
\]

Thus every positive mixture equaling p must express tilde-p as a
positive mixture of the four moving response coordinates of fixed-zero
seeds. This is a necessary projection condition. The converse is not
asserted: lifting back also needs the available fixed-response interval
along each fiber, whose endpoint can impose additional restrictions.

For a separator with C_y≥0 replace only its fixed coordinate by

\[
y'_4=\sum_{j<4}y_jz_j/S,\qquad y'_j=y_j\ (j<4).
\]

The fixed-zero polynomial is unchanged, the new slope is zero, and

\[
y'\cdot p=y\cdot p-p_4C_y
=\sum_{j<4}y_j\widetilde p_j.
\tag{10}
\]

Consequently a strictly negative target in the increasing branch
stays strictly negative after setting the slope to zero. It can be
searched using four moving weights and the effective target (8).
If the original target is merely nonpositive but C_y>0, positivity
of p4 makes (10) strictly negative, so that case also reduces to
the strict-target zero-slope formulation.

The decreasing branch cannot be removed by this argument: increasing
its fixed coordinate to zero the negative slope can increase its
target dot and destroy separation. No equivalence of the entire
five-feature feasibility problem with its four-feature projection is
claimed. Agent2 independently observed and supplied this projection
simplification while auditing the two-case derivation.

This corollary changes the certificate search space, not the numerical
status of any matrix or the known minimum failing shape. General
C4 rotating existence, periods four/five in five columns, and uniform
failure at the requested small row counts remain unresolved here.
