# A constructive strict Hermite-to-Stieltjes realization

Agent2, 2026-11-16 UTC. Complete analytic derivation before use.
Independent reviews and specialized Lean binding remain pending.
This proves a sufficient finite-matrix condition, not the feasibility
of any nonconstant periodic word. No solver or search worker is used.

## 1. The finite data and two strict matrix conditions

Fix m>=1 distinct positive knots x_1,...,x_m, a positive mass R,
and real values q_i,d_i. Define symmetric matrices G0,G1 by

\[
\begin{array}{ll}
(G_0)_{ii}=d_i,&(G_1)_{ii}=q_i-x_id_i,\\[2mm]
(G_0)_{ij}=\dfrac{q_i-q_j}{x_j-x_i},&
(G_1)_{ij}=\dfrac{x_iq_i-x_jq_j}{x_i-x_j}\quad(i\ne j).
\end{array}
\tag{1}
\]

These are the actual shared-measure kernels of the
[Hermite/total-positivity proof](../stieltjes_hermite_total_positivity/PROOF.md)
when the data arise from a finite positive column measure. No such
measure is assumed in the following construction. Suppose instead
that the two real symmetric matrices

\[
B=\begin{pmatrix}R&q^T\\q&G_0\end{pmatrix}>0,
\qquad G_1>0
\tag{2}
\]

are positive definite. The inequalities in (2) are strict. The
corresponding singular positive-semidefinite cases are outside this
sufficient construction.

The conclusion is that there exist finitely many positive poles
s_j and positive masses c_j, at most m+1 after grouping, with

\[
\sum_jc_j=R,\qquad
Q(x)=\sum_j\frac{c_j}{x+s_j},\quad
Q(x_i)=q_i,\quad -Q'(x_i)=d_i.
\tag{3}
\]

In particular q_i,d_i and q_i-x_id_i are positive in the conclusion;
they need not be separately inserted as assumptions beyond (2).

## 2. The positive pencil and the exact interpolation identities

Use indices 0,1,...,m. Let e_0,e_1,...,e_m be their coordinate
vectors, let r_i=R-x_iq_i, and set

\[
M_1=r^TG_1^{-1}r+1,\qquad
A=\begin{pmatrix}M_1&r^T\\r&G_1\end{pmatrix},\qquad
v=Be_0=(R,q_1,\ldots,q_m)^T.
\tag{4}
\]

G1 is invertible because it is positive definite. Completing the
square gives, for any scalar z0 and vector z,

\[
\begin{pmatrix}z_0\\z\end{pmatrix}^{T}
A\begin{pmatrix}z_0\\z\end{pmatrix}
=(z+z_0G_1^{-1}r)^TG_1(z+z_0G_1^{-1}r)+z_0^2.
\]

This is positive on every nonzero vector, so A>0. Hence A+xB is
positive definite and invertible for every x>0.

The entries in (1) satisfy, for EVERY i,j,

\[
(G_1)_{ji}+x_i(G_0)_{ji}=q_j.
\tag{5}
\]

For j=i this is the diagonal definition. Otherwise put the two
fractions over the common nonzero knot difference. The zeroth
entry gives r_i+x_iq_i=R. Therefore

\[
(A+x_iB)e_i=v,\qquad (A+x_iB)^{-1}v=e_i.
\tag{6}
\]

Define the real rational function

\[
\widehat Q(x)=v^T(A+xB)^{-1}v,\qquad x>0.
\tag{7}
\]

Equation (6) gives Qhat(x_i)=v^Te_i=q_i. Differentiating the
identity (A+xB)(A+xB)^-1=I gives

\[
\widehat Q'(x)=-v^T(A+xB)^{-1}B(A+xB)^{-1}v.
\]

At x_i this equals -e_i^TBe_i=-d_i, proving BOTH Hermite
conditions exactly. This is a finite pencil identity, not an
approximate interpolation or a derivative calibration at another
model.

## 3. Positive poles, positive masses and exact total mass

Since B>0, its positive symmetric square root and inverse exist.
Put

\[
S=B^{-1/2}AB^{-1/2}>0,\qquad z=B^{-1/2}v.
\]

Then

\[
\widehat Q(x)=z^T(S+xI)^{-1}z.
\tag{8}
\]

A real symmetric matrix has an orthonormal eigenbasis: one can
prove this by maximizing its continuous quadratic form on the
unit sphere, deriving an eigenvector by first variations, and
inducting on the invariant orthogonal complement. Positive
definiteness makes every eigenvalue strictly positive. Apply this
finite argument to S and write its eigenvalues as s_j>0, with
orthonormal eigenvectors u_j. Equation (8) becomes

\[
\widehat Q(x)=\sum_{j=1}^{m+1}
                 \frac{(u_j^Tz)^2}{x+s_j}.
\tag{9}
\]

Discard zero weights and combine equal eigenvalues. Every surviving
mass is positive and every pole remains strictly positive. At least
one survives, because v=Be0 is nonzero. There are at most m+1
surviving terms. Their total mass is EXACTLY

\[
\sum_j(u_j^Tz)^2=z^Tz=v^TB^{-1}v=e_0^TBe_0=R.
\tag{10}
\]

Thus (9) proves (3). The extra constant feature in B is essential:
it enforces the prescribed total R, rather than an unrelated
smaller mass inferred from G0 alone.

All nodes and masses here are finite. There is no pole at zero or
infinity, no zero column ratio and no signed measure. If the input
data are rational, A and B are rational, so the construction can
be chosen with algebraic real eigenvalues and weights. No claim
that those pole values or the resulting kernel entries are rational
is made.

## 4. Necessity of the strict hypotheses for sufficiently rich measures

If the data instead come from a positive finite measure with d
distinct poles, then B is its Gram matrix for the functions

    1, 1/(s+x_1), ..., 1/(s+x_m),

and G1 is its positive-s-weighted Cauchy Gram matrix. Therefore
both are positive semidefinite in general. They are positive
definite whenever d>=m+1. Indeed a nonzero linear combination
alpha0+sum_i alpha_i/(s+x_i) has a nonzero numerator of degree
at most m after clearing its distinct negative poles; it cannot
vanish at m+1 distinct positive s values. If its numerator were
identically zero, evaluation at each negative pole first gives
alpha_i=0, then alpha0=0. This proves independence at the support
and strictness of B. For G1 the same argument uses degree at most
m-1 and m distinct poles, which are available when d>=m+1.

This also shows why strict infeasibility does NOT exclude every
positive measure: a measure with fewer distinct poles can give
singular matrices. No converse for singular data is asserted.
From the constructed measure and the exact identities one can
also recover its B as the same Gram matrix, so the strict B in
(2) in fact forces m+1 distinct surviving poles. The weaker
upper bound in (3) suffices for the applications below.

## 5. A sufficient convex model for an actual cyclic word

Fix any positive cyclic word x_t of length p, positive rho and
positive R. Use its m DISTINCT current values as the knots; any
repeated current value shares the SAME q_i,d_i. At every phase
put y=x_(t-1), x=x_t, z=x_(t+1), and impose

\[
(z-\rho y+2\rho x)q_i
 +(y-x)(z+\rho x)d_i=\rho R.
\tag{11}
\]

For fixed word and rho these equations are linear in q,d, and
both matrix inequalities (2) are linear matrix inequalities in
the same variables. If this strict model is feasible, Sections1–3
give a finite positive Q with precisely those jets and mass R.
The exact response division identity from the Hermite proof then
turns (11) into the actual scalar transition F(x,y)=z at EVERY
phase for k_j=1/s_j and column masses c_j. Choose equal-total
row masses R*(rho,1)/(1+rho).

A nonconstant cyclic word in this physical model gives the valid
original nonconvergence realization in the complete
[scalar-cycle realization theorem](../scalar_cycle_realization/PROOF.md).
That theorem supplies the positive actual input and start from
q_j(x)=c_j/(1+k_jx), and requires no unrelated initial-slice premise.
If the scalar word has least period p, profile injectivity gives
the same least matrix-tail period; no least-period assumption is
needed merely for nonconvergence.

This is a SUFFICIENT witness model, not a claim that such feasible
nonconstant data exist. For rational fixed word,rho,R, the linear
equations have a rational affine solution space. Rational points
are dense in that space by Gaussian elimination, and strict
positive definiteness is open. Thus any strict feasible point can
be replaced by rational q,d satisfying the same equations. Exact
rational matrix-positivity checks could then certify the premises,
while the constructed physical kernel/masses are generally
algebraic real. Numerical feasibility, a solver model or an
unchecked floating eigenvalue is not such a certificate.

## 6. Verification and remaining scope

The [standalone exact checker](../../../code/2xn/strict_hermite_stieltjes_realization/check.py)
starts from finite positive noncyclic measure fixtures, reconstructs
all matrices and exact pencil identities, checks positive
definiteness by rational elimination, and verifies single-step
Hermite constraints. It constructs no periodic witness and imports
no solver or other generator.

The theorem gives a constructive strict interpolation converse with
the CORRECT common mass. It neither supplies a feasible nonconstant
word nor excludes singular cases, any period or nonperiodic failure.
It is not a global two-row convergence result. No production query,
solver campaign, old proof or frozen witness was changed.
