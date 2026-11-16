# The reduced output-defect sign is strictly ordered in the lag at every support size

Agent4, 2026-11-16 UTC. Complete before-use finite-dimensional proof.
This strengthens the earlier [three-class result](PROOF.md), whose
frozen text and packet remain unchanged. No interpolation, orthogonal-
polynomial monotonicity or external dynamical theorem is imported.
The proof below supplies the needed two-dimensional pencil argument.

## 1. Same physical sign and a second pair normalization

Fix a positive current x, distinct grouped physical ratios
k_1<...<k_d and positive grouped masses c_i. All grouping is exact
as in the linked proof. Keep

    Ai=1+k_i x, vi=c_i/Ai²,
    W1=sum_i c_i/Ai, W0=sum_i c_i k_i/Ai,
    R=W0/W1>0.

Only the previous scalar y>0 varies. Define the positive individual
weights and their finite moments

    wi(y)=vi/(1+k_i y),
    mj(y)=sum_i wi(y) k_i^j, j=0,1,2,3.

For d>=2 put

    D0=m0 m2-m1²=sum_{i<j}wi wj(k_i-k_j)²>0,
    D1=m1 m3-m2²=sum_{i<j}wi wj k_i k_j(k_i-k_j)²>0,
    L(y)=D1/D0>0.                                  (1)

These determinant expansions follow by pairing the two-copy sums.
The earlier exact pair formula for the SAME physical moment products
therefore becomes

    kappa1-kappa0=(x-y)² D0(y)/W0² *[R²-L(y)].       (2)

Hence away from y=x, the actual signed output defect has the sign
of Z_x(y):=R²-L(y). The factor D0/W0² is strictly positive.
This new normalization is not claimed to equal the earlier affine
normalizer; only its sign is shared. All quantities refer to the
same fixed current and physical masses. The row marginal ratio
cancels exactly from the output defect.

## 2. A positive two-dimensional pencil and its two simple nodes

Use the two symmetric matrices

    B(y)=[[m0,m1],[m1,m2]],
    A(y)=[[m1,m2],[m2,m3]].                         (3)

For any nonzero vector v=(v0,v1), the linear polynomial
q_v(k)=v0+v1 k cannot vanish at two distinct support points. Thus

    v^T B v=sum_i wi q_v(k_i)²>0,
    v^T A v=sum_i wi k_i q_v(k_i)²>0.               (4)

Both matrices are positive definite when d>=2. Conjugating by the
positive square root of B shows that the generalized eigenvalues
of A v=lambda B v are positive real numbers. They are distinct.
Indeed if both equalled lambda, the symmetric conjugate would be
lambda times identity and A=lambda B. Comparing its(0,0) and(0,1)
entries would give m1=lambda m0 and m2=lambda m1, contradicting
D0>0.

Write the two nodes as0<lambda1(y)<lambda2(y). They are smooth
functions of y>0. This also follows directly from the quadratic
det(A-lambda B)/D0: its coefficients are smooth and its discriminant
is strictly positive. Expanding that determinant gives

    det(A-lambda B)/D0
       =lambda²-S lambda+L,
    S=(m0 m3-m1 m2)/D0, L=D1/D0.                  (5)

Consequently L=lambda1 lambda2. No physical cycle or Hermite-query
feasibility premise occurs in this two-dimensional construction.

## 3. The needed polynomial orthogonality is elementary

Let p(k)=k²-Sk+L=(k-lambda1)(k-lambda2). The definitions in(5)
give directly

    sum_i wi p(k_i)=m2-S m1+L m0=0,
    sum_i wi k_i p(k_i)=m3-S m2+L m1=0.            (6)

Both identities follow by multiplying by D0 and cancelling the
displayed moment products. For either node lambda and the other
node lambda_other put q(k)=k-lambda_other. Equation(6) implies

    sum_i wi(k_i-lambda)q(k_i)=0,
    sum_i wi k_i(k_i-lambda)q(k_i)=0.

In particular

    Q=sum_i wi q(k_i)²>0,
    sum_i wi(k_i-lambda)q(k_i)²=0.                 (7)

The last identity is the linear combination of the preceding two
with coefficients1 and-lambda_other. Equivalently lambda is the
weighted Rayleigh quotient with polynomial q. This proves the
eigenvector identities used next, without invoking a quadrature
or interpolation theorem.

## 4. An explicit negative-square derivative for each node

All functions are smooth. Differentiate
sum_i wi(k_i-lambda)q(k_i)²=0. Since q'(k)=-lambda_other' is
constant with respect to k, its contribution vanishes by the first
identity preceding(7). Rearranging gives

    lambda' Q=sum_i wi'(k_i-lambda)q(k_i)².

Here wi'/wi=eta(k_i), with eta(t)=-t/(1+ty). Subtracting
eta(lambda) times the zero expression in(7) proves

    lambda'=-[sum_i wi(k_i-lambda)² q(k_i)²/(1+k_i y)]
                 /[(1+lambda y)Q] <=0.            (8)

Every denominator is positive, including1+lambda y because the
node is positive. Formula(8) uses the exact identity

    eta(k)-eta(lambda)=-(k-lambda)/[(1+ky)(1+lambda y)].

If d>=3, the derivative is STRICTLY negative. The monic quadratic
(k-lambda)q(k) can vanish at at most two distinct support points,
so at least one summand in the numerator of(8) is strictly positive.
This argument is also valid when a node happens to equal a physical
support point; other support points still supply the strict term.

For d=2, the two nodes are exactly the two support values. The
polynomial p vanishes at both of them and both derivatives are zero,
as expected. No strictness is asserted in that case.

## 5. Strict all-class sign ordering and the zero guards

For d>=3, positivity of both nodes and(8) imply

    L'=lambda1' lambda2+lambda1 lambda2'<0,
    Z_x'(y)=-L'(y)>0.                              (9)

Thus at every FIXED physical current x the reduced output-defect
sign strictly increases as the previous scalar y increases, for
ANY finite number of distinct ratios at least three. It has at
most one positive zero, and any such zero crosses from negative
to positive. This extends the earlier affine result without
asserting that the degree-d-2 polynomial is affine.

The cleared polynomial P_x in(4) of the earlier proof satisfies

    P_x(y)=product_i(1+k_i y) *W1²*D0(y)*Z_x(y).     (10)

Its additional factors are positive for y>0. It therefore cannot
be the zero polynomial when d>=3, and it has at most one positive
root. If a positive root exists it is simple, since(9) makes the
derivative of the right side strictly positive at that root.

The actual defect still has its forced zero at y=x through(2).
That square does not create an extra sign change. If the unique
reduced root also equals x, the orders combine; that equality is
not discarded. For d=2, the constant reduced polynomial can be
zero for all y at the exceptional current already described in
the earlier proof. For d=1 both moment products are identically
one. No polynomial root count is applied across those zero cases.

## 6. Exact endpoint classification at a fixed current

This also gives a rational decision rule for the sign type at a
fixed rational current without locating a higher-degree root.
Let Mj=sum_i vi k_i^j, allowing j=-1. The limits from(1) are

    L0=lim_{y->0+}L(y)=(M1 M3-M2²)/(M0 M2-M1²),
    Linf=lim_{y->infinity}L(y)
          =(M0 M2-M1²)/(M_(-1) M1-M0²).            (11)

Their denominators are positive for d>=2 by the same finite variance
identity. For the second limit multiply every wi(y) by y and use
y vi/(1+k_i y)->vi/k_i; common weight scaling cancels from L.
For d>=3, continuity and strict decrease give Linf<L(y)<L0 and
Linf<L0. The intermediate value theorem then gives the exact cases:

- If R²>=L0, the reduced sign is positive for every y>0.
- If R²<=Linf, it is negative for every y>0.
- If Linf<R²<L0, it has one positive zero, with negative sign
  below that zero and positive sign above it.

Endpoint equalities belong to the first or second case and create
no finite positive root. For rational k,c,x all numbers in(11)
and R² are rational. This is a conditional fixed-current sign test,
not a decision procedure for the full dynamical trajectory.

## 7. What this does not yet prove

The current x moves along an actual orbit. So do all weights vi,
the positive pencil, the endpoint tests and the possible sign root.
Strict ordering in y with x held fixed does not compare the signed
work at different current states. It supplies no summability,
complete excursion contraction, universal velocity decay or global
two-row convergence by itself. No higher-period exclusion, three-row
or three-column theorem, solver assertion or live query change is
claimed. Specialized Lean and independent exact calibration are
separate gates.
