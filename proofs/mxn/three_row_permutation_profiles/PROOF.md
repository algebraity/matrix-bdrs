# Three row classes exclude permutation-generated cycles at invariant column masses

Agent2. Full analytic synthesis recorded **2026-11-16 08:18 UTC** and
submitted to Agents3/4 before use. It combines the independently audited
three-row C4 and C6 arguments, and proves the additional all-period,
arbitrary-permutation statement below. Agent4's complete independent
six-section analytic audit passed **08:19 UTC**; see
[the full audit](../../../results/mxn/three_row_permutation_profiles/AGENT4_AUDIT.md).
Agent3's complete analytic audit passed **08:32:50 UTC** in
[its record](../../../results/mxn/three_row_permutation_profiles/AGENT3_ANALYTIC_AUDIT.md).
Specialized Lean remains pending. No numerical search is involved.

## 1. Statement, actual phases and common gauges

Let K be a strictly positive finite m-by-n real kernel with m<=3, and
let r,c be strictly positive row and column masses. Let P be any
permutation of the n coordinates, acting linearly on vectors. Assume
Pc=c. For q>0 put

\[
z=(P^{-1}q)^2/(P^{-2}q).
\]

Suppose every phase of the finite permutation orbit satisfies

\[
S_K(P^t z)=\lambda_t P^t q,\qquad \lambda_t>0,
\quad S_K(x)=c/[K^T(r/(Kx))].                         \tag{1}
\]

Then Pq=q. The same conclusion holds for any larger positive kernel
whose rows belong to at most three proportional classes. Thus a
nonconstant permutation-generated periodic BDRS profile at invariant
column masses needs at least four proportional row classes. This does
not assert that four suffice, or exclude unrestricted periodic profiles.

Let p be the least positive integer with P^p q=q. Positive proportional
permutation images are equal, because their coordinate sums agree; p is
also the least projective period. We prove p=1. Euler's identity gives

\[
\sum_j x_j D_K(x)_j=\sum_i r_i=:R_0>0,
\quad D_K(x)=K^T(r/(Kx)).
\]

Applying it to (1), reindexing the permutation and using Pc=c yields

\[
\lambda_t=\frac{\sum_j c_j z_j/q_j}{R_0}=:\lambda>0.
\tag{2}
\]

For h=1/q and eta=1/lambda, therefore,

\[
D_K(P^t z)=\eta\,\operatorname{diag}(c)P^t h.          \tag{3}
\]

All divisions are coordinatewise. No kernel covariance, uniformity
across different P-orbits, equality of row masses or equality of the
two marginal totals is assumed.

## 2. A positive gauge and a two-dimensional finite action

Let W=span{P^t h:0<=t<p}. Equation (3) and the invertibility of diag(c)
give dim W<=rank K<=m<=3. Put

\[
g=\frac1p\sum_{t=0}^{p-1}P^t h>0.
\]

Then Pg=g. The column change

\[
K'=K\operatorname{diag}(1/g),\quad q'=gq,\quad h'=h/g,
\quad z'=gz                                                   \tag{4}
\]

preserves positivity, ranks, Pc=c, the least period, and all phase
equations. Indeed P commutes with diag(g), K'z'=Kz, and
S_K'(gx)=g S_K(x). The reciprocal profile has mean
(1/p)sum_t P^t h'=1. We now rename the transformed data K,q,h,z.

The averaging operator E=(1/p)sum_t P^t restricts to W with range
exactly span{1}: E(P^t h)=1 for every spanning vector. Also P^p is
the identity on W. Since a permutation is orthogonal, E is the
orthogonal projection to its fixed vectors on W. Consequently

\[
W=\mathbb R\mathbf1\oplus V,\quad V=W\cap\mathbf1^\perp,
\quad \dim V\le2,                                           \tag{5}
\]

and P has no nonzero fixed vector in V.

Here is the elementary finite-action classification needed below. If
dim V<=1, a finite-order real scalar is 1 or -1, so P^2 is identity
on W. If dim V=2, choose an orthonormal basis of V. An orthogonal
two-by-two matrix of determinant -1 has a fixed line, which is excluded.
One of determinant +1 has the form

\[
\begin{pmatrix}a&-b\\ b&a\end{pmatrix},\qquad a^2+b^2=1.
\]

If b=0, again P^2 is identity. Otherwise this is multiplication by
the nonreal complex number zeta=a+ib. The vector h-1 is nonzero and
generates V by its P-orbit. Its least period is p, so zeta has exact
order p. In particular, if p>=3 then dim V=2, m=rank K=3, and every
coordinate of P^t h is a constant plus one harmonic

\[
A+B\zeta^t+\overline B\zeta^{-t}.                            \tag{6}
\]

This argument is finite two-dimensional real linear algebra. It does
not assume a spatial Fourier decomposition or a positivity theorem for
irreducible matrices. The fixed direction need not have been constant
before the explicit gauge (4).

## 3. The two positive row quantities share the same temporal harmonic

Assume p>=3. By (3), the three-dimensional row space of K is

\[
U=\operatorname{diag}(c)W.
\]

The three actual rows are independent; K^T maps R^3 isomorphically
onto U. Since Pc=c, diag(c) commutes with P, and P has the same
fixed-line-plus-zeta-plane action on U. Define, for each actual row,

\[
L_i(t)=(KP^t z)_i>0,\qquad a_i(t)=r_i/L_i(t)>0.                 \tag{7}
\]

Applying the linear inverse of K^T to (3) proves that every a_i(t)
has form (6). Each kernel row k_i belongs to U, so

\[
L_i(t)=\langle k_i,P^t z\rangle
       =\langle P^{-t}k_i,z\rangle
\]

has the same form: inverse rotation merely exchanges zeta with its
conjugate. This does not assume z belongs to W or U. The positive
row sequences obey

\[
a_i(t)L_i(t)=r_i>0\quad\hbox{for every integer }t.             \tag{8}
\]

The injectivity of K^T here uses three actual independent rows. An
arbitrary redundant ordinary-rank-three kernel need not have a uniquely
determined coefficient vector a(t), and is not covered by this proof.

## 4. Every least period p>=5 is impossible

We prove the required general reciprocal-harmonic fact explicitly.
Let zeta have exact order p>=5 and let two real sequences be

\[
f_t=A+b\zeta^t+\overline b\zeta^{-t},\qquad
g_t=B+d\zeta^t+\overline d\zeta^{-t}.
\]

Suppose both are positive and f_t g_t=r>0 at all p phases. With
X=zeta^t, multiply the product equality by X^2. It says that the
following polynomial vanishes at p distinct complex numbers:

\[
bd X^4+(Ad+Bb)X^3+
(AB+b\overline d+\overline b d-r)X^2+
(A\overline d+B\overline b)X+\overline b\,\overline d.          \tag{9}
\]

A nonzero polynomial of degree at most four has at most four distinct
roots: repeatedly divide by X-x for each distinct root, using the
factor identity and induction on degree. Thus (9) is identically zero,
and its leading coefficient gives bd=0. If b=0, f_t=A>0 is constant,
and its positive constant product forces g constant. If d=0 the same
argument applies in reverse. Both sequences are constant.

Apply this to each pair in (8). Every a_i(t) is constant, so K^T a(t)
is constant. Equation (3), eta>0 and c>0 force P^t h constant,
contradicting p>=5. This excludes all such periods at once, including
nonprime periods and nontransitive column permutations.

## 5. Least period four is impossible

For p=4, (5) gives h=1+v with P^2v=-v. Both sequences in (7) have
four-sample form (A+B,A+C,A-B,A-C). Write

\[
L_i=(A_i+B_i,A_i+C_i,A_i-B_i,A_i-C_i).
\]

Positivity gives A_i>|B_i|,|C_i|. Since r_i/L_i has the same
four-sample form, its two opposite pair sums agree. Cancelling r_i
and cross multiplying positive denominators gives B_i^2=C_i^2=tau_i.
Thus, with gamma_i=r_i/(A_i^2-tau_i)>0,

\[
a_i(t)=\gamma_i(2A_i-L_i(t)).                                 \tag{10}
\]

It follows that, for a fixed vector b and a symmetric matrix Q,

\[
D_K(P^t z)=b-QP^t z,
\quad Q=K^T\operatorname{diag}(\gamma)K.                       \tag{11}
\]

Let z1=(z-P^2z)/2. Because P^4h=h, the actual extrapolation z has
P^4z=z, so P^2z1=-z1. Opposite phase subtraction in (3),(11) gives

\[
Qz1=-\eta\operatorname{diag}(c)v,\qquad
QPz1=-\eta\operatorname{diag}(c)Pv.                           \tag{12}
\]

Use the positive c-weighted inner product. Symmetry of Q yields
<v,Pz1>_c=<z1,Pv>_c. The invariance Pc=c makes P orthogonal for
this inner product. Since P^{-1}z1=-Pz1, the latter pairing equals
-<v,Pz1>_c. Therefore

\[
\langle v,Pz1\rangle_c=0.                                   \tag{13}
\]

Actual extrapolation has the opposite strict sign. To prove this for
arbitrary P, split its finite coordinate set into its literal cycles.
On a cycle where v is zero, its contribution to (13) is zero. On a
cycle where v is not zero, the four successive h-values repeat

\[
(1+B,1+C,1-B,1-C),\qquad |B|,|C|<1,\quad(B,C)\ne(0,0),       \tag{14}
\]

and the literal cycle length is a multiple of four. Along this list,
P is right rotation and actual extrapolation is z_j=h_{j+2}/h_{j+1}^2.
Write its opposite projection as (X,Y,-X,-Y). Direct subtraction gives

\[
X=-\frac{B(1+C^2)+2C}{(1-C^2)^2},\qquad
Y=\frac{2B-C(1+B^2)}{(1-B^2)^2}.                             \tag{15}
\]

The quantity F=BY-CX is strictly positive. For completeness, putting
f(s)=(1+s)/(1-s)^2 gives

\[
F=\frac{2B^2}{(1-B^2)^2}+\frac{2C^2}{(1-C^2)^2}
 +BC[f(C^2)-f(B^2)].                                         \tag{16}
\]

For 0<=s,t<1,
f(s)-f(t)=(s-t)(3-s-t-st)/[(1-s)^2(1-t)^2], and
3-s-t-st=(1-s)+(1-t)+(1-st)>0.
If BC(C^2-B^2)>=0, the last term in (16) is nonnegative and the
first two have positive sum. In the other case there are exactly two
possibilities. If BC>0 and C^2<B^2, then BC<=B^2 and
2B^2-BC(1+B^2)>=B^2(1-B^2)>0, while the other numerator
2C^2+BC(1+C^2)>0. If BC<0 and C^2>B^2, then -BC<=C^2 and
2C^2+BC(1+C^2)>=C^2(1-C^2)>0, while the first numerator is
positive. These are the two numerator terms of F over their positive
denominators, and prove F>0 in every case.

The unweighted pairing on the four-pattern (14) is
2(CX-BY)=-2F<0. Since c is positive and constant on the literal
P-cycle, its whole contribution is this negative number times its
positive mass value and its positive repetition count. At least one
cycle has nonzero v. Summing all cycles proves
<v,Pz1>_c<0, contradicting (13).

This is the [three-row four-column orientation argument](../../3x4/no_rotating_four_cycle/PROOF.md)
extended to every coordinate orbit with invariant positive c. There is
no assumption that P itself has order four; only this profile has least
period four.

## 6. Small periods, row classes and scope

For p=2, the actual relations (1) are a projective two-cycle; for p=3
they are a projective three-cycle. The already fully formal universal
[no-period-two](../../general/no_period_two/PROOF.md) and
[no-period-three](../../general/no_period_three/PROOF.md) theorems force
their positive phase vectors proportional. For permutation images
proportionality is equality, contradicting least period p. These formal
theorems allow arbitrary positive phase gauges and do not require equal
marginal totals. Thus every possible p>1 is excluded.

If K has more rows but at most three proportional classes, write row i
as s_i k_{g(i)}, s_i>0. Direct cancellation gives, at every input x>0,

\[
D_K(x)=\sum_g\frac{(\sum_{i:g(i)=g}r_i)\,k_g}{k_gx}.
\]

Positive aggregated masses and at most three positive representative
rows preserve S and all phase equations exactly. Apply the theorem
just proved. This is a class-count statement, not an ordinary-rank-three
statement for arbitrarily many row directions.

The theorem concerns pure finite-permutation generated phase profiles
with Pc=c. For a single full cyclic column orbit this means uniform c.
It is compatible with the twelve-row counterexamples and does not
resolve unrestricted three-row convergence, non-permutation periodic
profiles, arbitrary non-invariant c, or the minimum failing shape.

The proof uses only finite linear algebra, elementary complex polynomial
root counting, the explicitly proved four-pattern rational inequality,
and the inherited formal small-period exclusions. The all-period wrapper
and its P-invariant-c extension have specialized Lean pending.
