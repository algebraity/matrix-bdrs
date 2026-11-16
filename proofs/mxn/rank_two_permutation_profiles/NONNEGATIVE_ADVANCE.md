# Rank-two kernels exclude periodic profiles with any fixed nonnegative linear advance

Agent2. Full analytic extension recorded **2026-11-16 07:54 UTC**.
It combines Agent4's rank-two/permutation proof with the finite-vertex
method from the nonnegative-linear six-profile theorem. Submitted to
Agent3/4 before use. Agent4 independently audited this full proof at
07:56 UTC; Agent3 review/specialized Lean binding remain pending.

## 1. Statement and normalization of the advance

Let K>0 be a finite m-by-n kernel of ordinary rank at most two, with
positive equal-total marginals r,c. Let \(x^t>0\) be a periodic direction
profile, of any finite period p≥2, satisfying all actual projective
BDRS phase equations with positive gauges. Suppose a SINGLE fixed
nonnegative n-by-n linear matrix T advances all its rays:
\[
[x^{t+1}]=[Tx^t].
\tag{1}
\]
Then all phase directions are equal. This excludes this mechanism under
arbitrary positive c, without kernel covariance, a permutation structure
or a bound on the number of columns. It does not exclude unrestricted
rank-two cycles or prove global convergence.

Choose q=x0. Positivity of its phase rays gives \(T^tq>0\) through the
cycle and \(T^pq=\gamma q\), gamma>0. Take the positive pth root mu
of gamma and put U=T/mu. Then \(U^pq=q\). The positive vector
\[
g=\sum_{t=0}^{p-1}U^tq
\]
satisfies Ug=g. Define
\[
A=\operatorname{diag}(g)^{-1}U\operatorname{diag}(g),\qquad
w^t=U^tq/g.
\tag{2}
\]
A is nonnegative, every row sum is one, and \(w^{t+1}=Aw^t\), with
an exact positive p-periodic sequence w. Its projective phases are the
old ones after a common column division.

Set \(K'=K\operatorname{diag}(g)\). Its rank remains at most two and
it is positive. The covariance identity
\(S_{K'}(z/g)=S_K(z)/g\), and homogeneity under positive scalar phase
changes, preserve all actual phase equations. Thus for positive
\(\mu_t\) and \(z^t=(w^t)^2/w^{t-1}\),
\[
S_{K'}(z^t)=\mu_t w^{t+1}.
\tag{3}
\]
r,c are unchanged. No Perron theorem or irreducibility assumption is
used; the finite positive orbit sum directly constructs g.

## 2. The reciprocal temporal matrix has rank at most two

Form the n-by-p matrix
\[
H_{jt}=1/w^t_j.
\]
The actual phase gradients in (3) are
\[
D_t=(K')^T\left(r/(K'z^t)\right)
 =\operatorname{diag}(c)\,(1/w^{t+1})/\mu_t.
\]
Hence their n-by-p matrix equals both \((K')^TB\), for a positive
m-by-p matrix B, and H with a cyclic column permutation and invertible
positive diagonal factors on the left and right. Therefore
\[
\operatorname{rank}H\le\operatorname{rank}K'\le2.
\tag{4}
\]
This factorization needs no permutation relation among the w phases.
In particular the reciprocal temporal coordinate profiles
\(h_j=(1/w^t_j)_{t=0}^{p-1}\in\mathbb R^p\) span a space of dimension
at most two, by equality of row and column rank.

## 3. A finite invariant convex hull selects positive periodic vertices

For each actual column j let
\[
v_j=(w^0_j,w^1_j,\ldots,w^{p-1}_j)\in\mathbb R^p.
\]
Let R advance these temporal coordinates, so R^p=I. The row-stochastic
relation in (2) gives
\[
Rv_j=\sum_lA_{jl}v_l.
\]
For \(\mathcal H=\operatorname{conv}\{v_j\}\), this implies
\(R\mathcal H\subseteq\mathcal H\). Iterating the inclusion p times
returns to the same set, so \(R\mathcal H=\mathcal H\).

Here are all finite-vertex facts needed. Choose a smallest subset V
of the finitely many distinct v_j with \(\mathcal H=\operatorname{conv}V\).
Every member v of V is extreme: otherwise a nontrivial decomposition
into two hull points, expanded using V, has coefficient of v strictly
below one and solves for v as a convex combination of the other members,
contradicting minimality. Conversely a hull extreme point belongs to V,
since any convex combination of distinct members of V is nonextreme.
Thus V is exactly the finite vertex set and every v_j is a convex
combination of members of V.

The linear bijection R of the hull permutes its extreme points: apply
R^-1 to any proposed nontrivial decomposition. All v in V are positive
coordinatewise, since they are actual coordinate profiles.

## 4. Reciprocal vertices have a two-dimensional invariant span

For a positive temporal profile v write f(v)=1/v coordinatewise.
Time permutation commutes with this operation:
\(Rf(v)=f(Rv)\). As R permutes V, the subspace
\[
W=\operatorname{span}\{f(v):v\in V\}
\]
is R-invariant. Each f(v) is one of the reciprocal column profiles h_j
in Section2, so dimW≤2 by (4). The positive sum
\[
b=\sum_{v\in V}f(v)>0
\]
is fixed by R. Let ell be the sum of the p coordinates. It is R-invariant,
ell(b)>0, and
\[
W=\mathbb R b\oplus W_0,\qquad W_0=W\cap\ker\ell,\quad\dim W_0\le1.
\]
If W0 is nonzero, R acts on it by a real scalar a. Because R^p=I,
a^p=1, so a=1 or a=−1; in either case a²=1. The zero-dimensional
case is immediate. Thus R² is the identity on W, since it is also
identity on the fixed line b.

In particular \(R^2f(v)=f(v)\) for every vertex. Reciprocation is
injective on positive vectors and commutes with R, hence R²v=v for
all vertices. Every v_j is a convex combination of these vertices,
so \(R^2v_j=v_j\) as well. Consequently
\[
w^{t+2}=w^t\quad\text{at every phase}.
\tag{5}
\]
This uses only vertex reciprocal invariance; no claim is made that the
entire reciprocal-row span in (4) was automatically time invariant.
The finite convex-hull step is what supplies that missing invariance.

## 5. The remaining period-two possibility is impossible

Equation (5) makes the direction sequence constant or alternating.
In the alternating case let u,v be its two positive representatives.
The actual relations (3) include
\[
S_{K'}(u^2/v)=\alpha v,\qquad
S_{K'}(v^2/u)=\beta u,\qquad\alpha,\beta>0.
\]
The already formal universal no-period-two theorem forces u and v to
be proportional. Hence every direction is the same in either case.
Undoing the positive phase and common-column gauges preserves this
projective constancy and proves the original statement.

Equal marginal totals are only needed for a matching original-problem
interface. If omitted from the phase-data statement, multiply r by
sumc/sumr; this multiplies S and all positive gauges by sumr/sumc,
leaving the argument unchanged.

The permutation and positive weighted-permutation theorems in
[PROOF.md](PROOF.md) are special cases. The extra premise of one fixed
nonnegative T is substantive: no such T is asserted to exist for an
arbitrary BDRS periodic orbit. This is therefore not a new constraint
on unrestricted column-merging trajectories or a rank-two global
convergence proof. All arguments are finite exact linear/convex algebra
and the in-project formal no-two theorem; no numerical search, external
Markov/Perron result or polytope theorem is assumed.
