# An explicit global curvature bound from posterior tree truncation

Root, 2026-11-17 UTC. Complete derivation BEFORE use or specialized
implementation. This gives a quantitative alternative to the compactness
argument in GLOBAL_NEAR_DIAGONAL_CURVATURE0dfcff24. It uses the fully
derived active-edge classification in NONFAST_POSTERIOR_TREE_REDUCTION
8c6125e0, specifically its part which needs NO column-mass floor.
It proves a curvature condition, not global convergence by itself.
No code, arithmetic test, trajectory or numerical estimate is used.

## 1. Exact setting and active rows at one arbitrary input

Take Kii=1,Kij=epsilon*a_ij, i!=j, with six positive coefficients,
epsilon>0. Let amin,amax be their positive minimum and maximum.
For any positive q put

    pi_ij=Kij*qj/(Kq)_i,
    V(x)=sum_i log(1+sum_(j!=i)epsilon*a_ij*exp(xj-xi)).

On the Euclidean mean-zero plane the actual Hessian is

    Hess V(x)=sum_i Cov(pi_i), q=exp x,
    Cov(p)=diag(p)-p*p^T.                        (1)

Fix0<eta<=1/4. Retain every diagonal and exactly the off-diagonal
edges with pi_ij>=eta. If

    epsilon*amax^2/amin<eta^2,                   (2)

the exact same-input ratio identities prove the retained graph has
no directed cycle or directed two-edge path on distinct labels.
Thus it is identity, wall, fork or star, among13 supports. This
argument is pointwise and needs no lower column sum, history,
velocity, posterior diagonal bound or nonfast entropy assumption.

Let ei be the discarded probability mass of row i. There are at
most two discarded off-diagonal entries, each<eta. Hence

    0<=ei<2eta<=1/2.

Renormalize the retained row to piG_ij=pi_ij/(1-ei) on retained
entries and zero otherwise. Every piG_i is a probability row.
The EXACT L1 row difference is

    sum_j |pi_ij-piG_ij|=2ei<4eta.               (3)

Indeed the discarded part contributes ei and the retained part
contributes (1-ei)*[1/(1-ei)-1]=ei. No derivative of the selected
graph is taken; only the actual row values at this one input matter.

## 2. A finite Lipschitz bound for probability covariance

For any probability rows p,q in real3-space, ||p||_2,||q||_2<=1.
Put d=p-q. Then

    p*p^T-q*q^T=d*p^T+q*d^T.

The Euclidean operator norm of the diagonal difference is at most
||d||_2, and the outer-product identity gives a bound2||d||_2
for its second term. Consequently

    ||Cov(p)-Cov(q)||_op<=3||p-q||_2
                          <=3||p-q||_1.         (4)

By(3)--(4) and the triangle inequality, the actual three-row sum
and the retained sum satisfy

    ||sum_i Cov(pi_i)-sum_i Cov(piG_i)||_op
                                      <=36eta.  (5)

All constants count the THREE literal rows; there is no unproved
dimension-free approximation or replacement of the actual Hessian.

## 3. Every one of the thirteen retained supports has curvature at most3/4

An identity row is deterministic and has zero covariance. A binary
row on i,j has covariance

    p(1-p)*(ei-ej)*(ei-ej)^T
                      <=(1/4)*(ei-ej)*(ei-ej)^T.

Thus a wall's one mixed row has operator norm at most1/2.
A star has two mixed rows on distinct edges sharing the high label;
the other row is deterministic. Its covariance sum is at most
one quarter of the two-edge path Laplacian. For center0 and leaves1,2,

    3||w||^2-[(w0-w1)^2+(w0-w2)^2]
          =[(w0+2w1)^2+(w0+2w2)^2]/2>=0,

so this path bound has operator norm at most3/4.

A fork has only one possibly mixed row, on three labels. For any
probability row and any real vector w, its variance is at most
(max w-min w)^2/4: test the defining minimum squared-deviation
formula at the midpoint of min and max. Also
(max w-min w)^2<=2||w||^2 by the two selected coordinates.
Its covariance norm is therefore at most1/2. It follows that

    0<=sum_i Cov(piG_i)<=(3/4)I                 (6)

for EVERY retained support and EVERY positive input. No generic
stochastic-row triple is substituted for this physical thirteen-
support classification.

## 4. Explicit actual all-input threshold and scope

Combining(1),(5),(6) gives the actual uniform bound

    Hess V(x)<=[3/4+36eta]I for EVERY x.          (7)

Set eta=1/288. Then eta<=1/4,36eta=1/8 and eta^2=1/82944.
Hence the explicit sufficient condition

    epsilon*amax^2/amin<1/82944                  (8)

proves on the ENTIRE mean-zero plane

    0<Hess V(x)<=(7/8)I.                         (9)

The strict lower sign is pointwise positivity: every actual pi_i
has full support, and a nonzero mean-zero vector is nonconstant,
so its actual variance is positive. It is not a uniform positive
lower spectral gap on the noncompact plane.

This derives a usable global curvature range without a subsequence
or a qualitative limit. The same criterion is also valid pointwise
for coefficient arrays that vary, whenever (8) is actually satisfied;
it does not infer (8) from an off-diagonal upper bound alone.
All actual global W/terminal and switched-work hypotheses must
still be derived to conclude whole-history convergence. No
unrestricted positive3x3 theorem follows from this curvature lemma.
