# Three-column determinant algebra and the actual signed-area payment

Agent4, 2026-11-16 UTC. Complete finite-dimensional derivation before
implementation. This concerns positive full-column-rank m-by-3 data,
including full-rank three-by-three data. It reduces the proposed
two-dimensional area argument to one explicit SAME-trajectory inequality.
That inequality is not proved here. There is no new energy-sign test,
restricted convergence family, period series or numerical campaign.

## 1. Actual probability coordinates in one fixed orthonormal plane

Normalize the prescribed marginals r,c to probability vectors for these
calculations, retaining their original common total in the final matrix
completion. Use the physical construction in
[ENTROPIC_COLUMN_WORK](ENTROPIC_COLUMN_WORK.md):

    F(z)=sum_i r_i log(sum_j K_ij exp(z_j)),
    pi_ij(z)=K_ij exp(z_j)/(K exp z)_i,
    p_j(z)=sum_i r_i pi_ij(z).

All pi_i and p are positive probabilities. Fix an orthonormal basis S
of E={z in R^3:sum z_j=0}. Vectors and matrices below use this SAME
orthonormal basis, not independent barycentric or output metrics.
The map z ->p is the accepted smooth bijection from E to the positive
simplex. Thus z=z(p) below is the inverse of this actual physical map.

Define the full three-by-three matrices

    M=sum_i r_i pi_i pi_i^T, M*1=p,
    Cfull=diag(p)-p p^T,
    Bfull=M-p p^T,
    Afull=diag(p)-M,

and their two-by-two restrictions C=S^T Cfull S, B=S^T Bfull S,
A=S^T Afull S. Then

    A=C-B>0, C>0, B>0.                                    (1)

The first positivity follows from positive within-row variances. For
B, a zero quadratic form would make all row posteriors have the same
projection in a nonconstant direction. The positive full column rank
of K then forces that direction constant, hence zero in E. All of
these matrices are from the SAME current physical column input.

## 2. Exact three-simplex and Gram determinant formulas

The entropy H(p)=sum_j p_j log(p_j/c_j) has tangent Hessian

    D=C^-1,
    det C=3 p_1 p_2 p_3.                                  (2)

One direct proof of the determinant formula is to use the basis
e1=(1,-1,0)/sqrt(2), e2=(1,1,-2)/sqrt(6), insert diag(p)-p p^T,
and use p_1+p_2+p_3=1. Equivalently its three equal cofactors are
p_1 p_2 p_3, so the product of the two nonzero eigenvalues is three
times that cofactor. The inverse identity is the accepted tangent
identity Cfull P diag(1/p)h=h for h in E.

The physical mirror Hessian is

    G=Hess Psi=A^-1-C^-1=A^-1 B C^-1>0,
    det G=det B/[(det A)(det C)].                          (3)

Although the product displayed in (3) need not consist of commuting
matrices, it equals the symmetric difference of inverses. The
determinant identity needs only multiplication of determinants.

For the physical posterior Gram M one has

    det B=3 det M
         =3 sum_(i<h<l) r_i r_h r_l det[pi_i;pi_h;pi_l]^2. (4)

To verify the first equality without a rank assumption, change the
three-coordinate moment functions from (pi_1,pi_2,pi_3) to
(1,pi_1,pi_2). That coefficient matrix has determinant one.
Taking the Schur complement of its unit upper-left entry makes det M
the determinant of the two-by-two covariance of (pi_1,pi_2).
The latter has determinant one third of the restriction B in an
orthonormal tangent basis. The second equality is the finite weighted
three-column Gram expansion, obtained by grouping the determinant
terms with three distinct row indices.

Writing Q=exp z, the row posterior minor is exactly

    det[pi_i;pi_h;pi_l]
       =det K_(i,h,l) * Q_1 Q_2 Q_3
                          /[(KQ)_i (KQ)_h (KQ)_l].        (5)

In particular, for exactly three rows,

    det B=3 r_1 r_2 r_3 (det K)^2
                  *(Q_1 Q_2 Q_3)^2/product_i (KQ)_i^2.    (6)

Equations (2)--(6) supply the exact positive determinant factors.
They do not yet assign a sign or size to the following curl.

## 3. The scalar curl is a different, explicit physical numerator

Let x(p)=grad Psi(p), g(p)=grad H(p), in the fixed E coordinates.
The actual log-column recurrence is

    x_(n+1)-2x_n+x_(n-1)=-g(p_(n+1)).                     (7)

Pull back the inverse-force one-form to the positive simplex:

    Omega_p[h]=g(p)^T G(p)h.                              (8)

Because G is a Hessian, its third derivatives cancel when (8) is
differentiated. Its exterior derivative is therefore the scalar
two-form

    dOmega=omega(p) d eta_1 wedge d eta_2,
    omega=(D G)_12-(D G)_21.                              (9)

Here eta=S^T p is the fixed orthonormal probability coordinate. Write

    C=[[c0,e],[e,f0]], B=[[b0,h],[h,b1]], A=C-B.

The exact inverse formula for a two-by-two matrix gives

    omega(p)=[ e*(b0-b1)-(c0-f0)*h ]
                            /[(det A)(det C)].           (10)

Indeed D G=C^-1 A^-1-C^-2 and the second term is symmetric.
If A=[[a,b],[b,d]], the first term's antisymmetric numerator is
b*(c0-f0)+e*(d-a). Substitute A=C-B to obtain (10).
Thus the numerator is LINEAR in B. It is not det B or a positive
multiple of the triple-square sum (4). Both determinants in its
denominator are strictly positive, but they do not orient the curl.
The target c affects g and the actual generated sequence; it does
not appear in these Hessians at a fixed probability p.

## 4. A physical calibration showing the distinction cannot be dropped

This is a hand-derived algebraic control of (4),(10), not a dynamical
counterexample or a proposed convergence family. Set

    p=(3/10,3/10,2/5), v=(1,0,-1), w=(0,1,-1), t=1/20,
    pi_1=p+t*v+epsilon*w,
    pi_2=p-t*v+epsilon*w,
    pi_3=p-2epsilon*w,
    K_epsilon=matrix with these three rows,
    r=c=(1/3,1/3,1/3), Q=1, 0<epsilon<=1/10.

All entries are positive (indeed at least 1/10), all rows sum to one,
and their mean is exactly the fixed p. Direct row subtraction gives

    det K_epsilon=6t*epsilon>0,
    Bfull=(2/3)t^2*v*v^T+2epsilon^2*w*w^T.

In the basis e1,e2 from Section2,

    C=diag(3/10,9/25),
    B=[[t^2/3+epsilon^2, sqrt(3)*(t^2/3-epsilon^2)],
       [sqrt(3)*(t^2/3-epsilon^2), t^2+3epsilon^2]],
    det B=4t^2*epsilon^2,
    omega=[sqrt(3)*(t^2-3epsilon^2)/50]
                                      /[(det A)(det C)].  (11)

These formulas also verify (6) directly. The curl is positive at
epsilon=1/40 and negative at epsilon=1/20, while det B is strictly
positive at both. As epsilon tends to zero with t fixed,

    det A ->2139/20000, det C=27/250,
    omega ->250sqrt(3)/57753>0,
    det G ->0.

Hence positivity of the exact Gram determinant does not force a curl
sign, nor can a bound |omega|<=constant*sqrt(det G) hold uniformly
over these uniformly positive physical models. This does not say that
the actual successive triangle areas fail to shrink in the degenerating
direction. Such a dynamical correlation could still pay the work;
it is precisely additional information the determinant alone omits.

The input Q=1 is a positive bare column input for every model here.
The corresponding x(p)=T(0) is an actual positive first output for
original auxiliary start 1. Thus the algebra uses physical points,
not an arbitrary pair of positive definite matrices.

## 5. An exact endpoint and signed-area law along the actual sequence

Since the positive simplex is convex, define the radial primitive

    U(p)=integral_0^1 Omega_(c+s(p-c))[p-c] ds.             (12)

This is smooth. It is bounded on every fixed compact simplex region;
no nonnegativity or convexity is asserted. For current p and next w
write delta=w-p and define the explicit endpoint defect

    End(p,w)=integral_0^1
       [g(w)-g(p+s*delta)]^T G(p+s*delta)*delta ds,          (13)

and the oriented triangle integral

    Area(p,w)=integral_(triangle(c,p,w))
       [ e*(b0-b1)-(c0-f0)*h ]/[(det A)(det C)] d area.    (14)

All matrices in (13),(14) are evaluated at the SAME actual inverse
z=z(probability) from Section1. The triangle has orientation
c->p->w->c. If vertices are collinear its oriented integral is zero.
All triangle and segment points stay positive, so no assumption
that the actual x output chart is convex is needed.

Stokes, or the elementary two-variable fundamental theorem applied
to the triangle parametrization, gives exactly

    U(w)-U(p)=integral_(p->w) Omega-Area(p,w).

Also End(p,w)=g(w) dot[x(w)-x(p)]-integral_(p->w) Omega.
For the actual recurrence (7), set v_n=x_n-x_(n-1). Then

    ||v_(n+1)||^2/2-||v_n||^2/2
       =-g(p_(n+1)) dot v_(n+1)-||g(p_(n+1))||^2/2.

Consequently the actual Euclidean-kinetic quantity
E_n=U(p_n)+||v_n||^2/2 satisfies

    E_(n+1)-E_n
       =-||g(p_(n+1))||^2/2-End(p_n,p_(n+1))
                                      -Area(p_n,p_(n+1)). (15)

There is no independent triangle or independent covariance here.
Both charges use the actual adjacent mirror-generated probabilities.
No sign of either charge is asserted.

## 6. The one remaining physical inequality and its exact consequence

A sufficient full-trajectory payment would be finite A0>=0 and
eta>0, independent of N, such that along every actual compact tail

    -sum_(n=l)^N [End(p_n,p_(n+1))+Area(p_n,p_(n+1))]
       <=A0+(1-eta)/2*sum_(n=l)^N ||g(p_(n+1))||^2.        (16)

Equations (10),(13),(14) make every term in (16) explicit in the
positive physical row posteriors and their two-by-two determinants.
For exactly three rows, (6) further replaces the conditional Gram
determinant by the exact det K squared factor. This is a reduction
to an actual inequality, NOT a proof of it.

If (16) held, summing (15) and using the compact lower bound of E
would give a finite sum of ||g(p_(n+1))||^2. Thus g(p_n)->0.
The only entropy-gradient zero is p=c, so compactness forces the
entire probability history to c and the log-column history to the
balanced column direction. The accepted continuous original matrix
completion then gives the SAME original input/start limit with both
ORIGINAL equal-total marginals. This covers aperiodic histories.

Compactness alone supplies only a constant multiple of
||p-c||*||w-p|| for the absolute triangle charge, and a constant
multiple of ||w-p||^2 for the absolute endpoint charge. Those
constants have not been proved absorbable in the force-square loss.
The scalar determinant factorization does not make them so.

For comparison, E_n differs from the earlier entropic energy by the
bounded compact-tail state function

    U(p_n)-H(p_n)+||grad Psi(p_n)-grad Psi(p_(n-1))||^2/2
                                      -D_Psi(p_(n-1),p_n).

Therefore summing the two exact drift identities changes only this
boundary term. The area formulation has isolated the two-dimensional
physical numerator, but has not obtained an extra paid loss.

## 7. Scope of the reduction

No closed universal bound for (16) is claimed. The control family in
Section4 tests determinant-versus-curl algebra only; it proves neither
positive energy drift nor actual nonconvergence. A proof of (16) must
use the actual adjacent-state correlations beyond separate positivity
of Hessian determinants. No new energy-candidate campaign is proposed.

This is the column-side m-by-3 formulation. It does not identify the
different three-row/many-column algorithm by transposition. That case
still has its separate posterior/projection work formulation. The
two-row chord theorem, its pending full formal binding, and all earlier
frozen packets remain unchanged. No numerical run, solver assertion,
restricted convergence family, new formal client or README edit is
introduced by this derivation.
