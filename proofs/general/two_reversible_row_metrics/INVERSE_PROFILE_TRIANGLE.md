# Exact inverse-profile triangle coordinates and their physical image

Agent2, 2026-11-17 UTC. Complete analytic derivation before use.
No numerical process, new energy evaluation, orbit or solver is used.
This describes the SAME positive three-row/three-column map and an
exact limitation of a triangle-based global argument. It proves no
counterexample to convergence and changes no frozen package.

## 1. Row gauge, inverse output and unique barycentric coordinates

Let K be a strictly positive invertible 3x3 matrix. The row targets
r_i are positive and the column targets are equal, with their original
common total. Row-scaling K does not change its Sinkhorn column map:
the same row factors cancel from K_ij*r_i/(Kz)_i. Therefore set

    C_ij=K_ij/K_i2, v_i=(C_i0,C_i1), C_i2=1.

The three v_i are affinely independent because det C is nonzero.
They form an actual triangle T inside the positive coordinate plane.
Equal column targets cancel when output ratios are anchored at2.
For any positive bare input z put

    w_i=r_i/(Cz)_i, W=sum_i w_i,
    lambda_i=w_i/W,
    D_j=sum_i C_ij*w_i.

The anchored positive-profile output and its inverse profile are

    q=(D2/D0,D2/D1,1),
    M=(1/q0,1/q1)=(D0/D2,D1/D2)=sum_i lambda_i*v_i.   (1)

Here D2=W. The positive lambda_i sum to one, and are the UNIQUE
barycentric coordinates of M in T. In particular every output lies
in its interior. This is an exact identity for the actual current
bare input, not a convex combination of surrogate time-dependent
matrices.

## 2. Exact inverse and the actual positive-input image

For an arbitrary M in int T, let lambda(M) be its affine barycentric
coordinates. Define the real vector

    Z(M)=C^(-1)*(r_i/lambda_i(M))_i.                  (2)

Then C Z has strictly positive entries. Conversely evaluating the
extended rational formula at Z gives w_i=lambda_i, W=1 and the
output M. This proves bijectivity, up to positive common scale,
between the extended cone {z:Cz>0} and int T. It does NOT prove that
Z itself has positive column components.

For an actual positive z, its barycentric weights give

    r_i/lambda_i=W*(Cz)_i, hence Z(M(z))=W*z.         (3)

Therefore the exact physical positive-input image is

    Omega={M in int T: Z0(M)>0,Z1(M)>0,Z2(M)>0}.       (4)

Every point satisfying (4) is attained by the positive input Z,
which may be normalized by its positive anchor component. Every
positive output obeys (4). There is no extra range assumption.

Multiplying (2) by the positive lambda0*lambda1*lambda2 shows that
the three tests in (4) are the explicit quadratic inequalities

    sum_i (C^(-1))_ji*r_i*lambda_k*lambda_l>0,
    where {k,l}={0,1,2}\{i}, j=0,1,2.               (5)

Thus the triangle absorber is not automatically the physical
diagonal range. Actual inverse inputs on its other portions have
some nonpositive components. In particular real logarithms of a
positive-input inverse are not supplied on all of T by (1).

## 3. An exact positive 3x3 example with nonconvex physical image

Take the literal positive matrix and equal targets

    C=[[4,1,1],[1,2,1],[4,3,1]], r=c=(1,1,1).        (6)

The common total is3. Dividing BOTH targets by3 leaves the same
column map and the same argument. The row triangle vertices are
(4,1),(1,2),(4,3), and det C=-6, so all preceding inverse formulas
apply to an actual full-rank positive matrix.

For any probability vector lambda, the first component of (2) is

    Z0=[1/lambda0-2/lambda1+1/lambda2]/6.              (7)

Indeed the row combination (1,-2,1) annihilates column1 and column2
and has value6 on column0. Its sign is the sign of

    P(lambda)=lambda1*(lambda0+lambda2)-2*lambda0*lambda2. (8)

For the two boundary inputs zA0=(0,0,1), zB0=(0,1,0), all row
denominators are still positive. Their barycentric weights are

    lambdaA0=(1,1,1)/3, lambdaB0=(6,3,2)/11.

Their average is lambdaM0=(29,20,17)/66, and exact substitution gives

    P(lambdaM0)=(20*46-2*29*17)/66^2=-1/66.          (9)

The boundary inputs are used only to establish a finite error bound;
the required actual endpoints are the strictly positive rational
inputs with epsilon=1/1000:

    zA=(epsilon,epsilon,1), zB=(epsilon,1,epsilon).    (10)

Their row denominators are respectively

    (1+5epsilon,1+3epsilon,1+7epsilon),
    (1+5epsilon,2+2epsilon,3+5epsilon).

Here is a purely exact estimate of their normalized barycentric
weights, with no floating value or limiting inference. If positive
unnormalized weights are perturbed by relative factors in
[1/(1+h),1], normalization changes each probability ratio into
[1/(1+h),1+h]. Thus the l1 change of the normalized probability
vector is at most h. Apply this with h=7epsilon and h=5epsilon to
the two displayed denominator triples. It gives

    ||lambdaA-lambdaA0||1<=7epsilon,
    ||lambdaB-lambdaB0||1<=5epsilon.

Consequently their average lambdaM changes from lambdaM0 in l1 by
at most6epsilon. On the entire probability simplex the partial
derivatives of P are

    (lambda1-2lambda2,lambda0+lambda2,lambda1-2lambda0),

each of absolute value at most2. The segment mean-value bound and
(9) now prove the strict negative sign

    P(lambdaM)<=-1/66+12/1000=-13/4125<0.             (11)

Both actual inverse outputs MA=M(zA), MB=M(zB) belong to Omega.
Their affine midpoint has barycentric coordinates lambdaM, by
uniqueness and affineness. Equations (7),(11) show that its inverse
Z has negative component0. It is outside Omega. Therefore the
actual positive-input image Omega need NOT be convex, even though
the full row triangle is convex and the matrix is strictly positive
and invertible. This is a finite rational analytic example, not a
numerical observation.

Both endpoints are also literal original output directions: the
original positive auxiliary can be chosen as the corresponding z
in (10), because its initial cumulative current is1 and its first
bare extrapolation is that auxiliary. Rescaling zB to anchor1
changes no projective output. No same-orbit claim about the two
separate original starts is used in the nonconvexity assertion.

## 4. A useful exact triangle barrier, with the work gap explicit

Normalize rho_i=r_i/(sum r) and define on int T

    phi(M)=sum_i rho_i*log(rho_i/lambda_i(M)).

Since the lambda_i are affine,

    grad phi=-sum_i (rho_i/lambda_i)*grad lambda_i,
    Hess phi=sum_i rho_i*grad lambda_i*grad lambda_i^T/lambda_i^2.

This Hessian is positive definite. If its quadratic form vanished
on a vector h, positivity would give grad lambda_i dot h=0 for all
i; differentiating M=sum_i lambda_i v_i would then give h=0.

The barycentric identities sum grad lambda_i=0 and
sum_i v_i*(grad lambda_i)^T=I identify the normalized inverse (2):

    C^(-1)*(rho_i/lambda_i)_i
      =(-grad phi(M),1+M dot grad phi(M)).             (12)

Indeed the first two components follow by differentiating phi,
and summing lambda_i*(rho_i/lambda_i)=1 gives the last component.
For a physical anchored input z=(z0,z1,1), Euler's denominator
identity gives equivalently

    grad phi(M)=-z_free/(1+M dot z_free).              (13)

The actual inverse-profile inertia, for current a and previous b,
has bare input z_free=b/a^2, componentwise. Thus (13) at the next
state is an exact same-kernel equation. It supplies a positive
triangle barrier, not a signed cumulative inertial-work estimate.
Its conjugate/conditional-information interpretation overlaps the
existing entropic dual-work route; no new energy descent follows
from the barrier's convexity alone.

## 5. Exact relation to the existing physical row recurrence

After an output, let lambda be its unique barycentric vector. Set
the full inverse profile as the projective vector C^T lambda.
For current lambda and previous mu, the next vector is proportional
to

    r / [ C * ((C^T mu)/(C^T lambda)^2) ].            (14)

The divisions and square are componentwise. Substitution into (1)
proves this exactly, independent of the positive representative
scales. Formula (14) is the already studied actual row recurrence,
with uniform column weights; it is not an identification of the
iteration with its transpose. The triangle coordinates therefore
do not create a new scalar reduction for full rank three.

## 6. Scope for a global proof

Equations (2),(5),(12) are available exact geometric coordinates
for a same-trajectory work argument once independently reviewed.
They isolate two missing steps in a naive extension of the scalar
proof: the positive inverse is defined only on Omega, which can be
nonconvex, and a convex triangle barrier does not pay the full
inertial transport/circulation term in (14). The previously proved
rank-two segment case does not imply a corresponding two-dimensional
cyclic-order or energy inequality.

The nonconvexity example blocks a convex-positive-inverse segment
argument, not all possible extended-domain forces, convergence,
an all-history finite certificate, or any existing rank-two result.
No source, candidate, solver or Lean package was changed or run.
