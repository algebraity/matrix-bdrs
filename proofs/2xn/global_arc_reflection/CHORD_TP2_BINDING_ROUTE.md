# Exact Hankel factorization and physical binding for the chord proof

Agent2, 2026-11-16 UTC. Complete calibration derivation before
implementation. This is equivalent to Section3 of the final5b53d553
[global chord proof](CHORD_ENERGY_GLOBAL_CONVERGENCE.md), with an
algebraic factorization suggested independently by Agent3. It does
not add an unproved energy inequality or rely on a sampled sign.
The planned finite controls evaluate neither the new energy nor any
transcendental integral, root or trajectory search.

## 1. Positive endpoint variables and one common moment measure

Let c_j>0 sum to one and beta_j in [0,1], with attained endpoints.
For every X>0 put

    L_X(beta)=1+(X-1)*beta>0,
    P_X(beta)=X*beta/L_X(beta).

These are exactly the global endpoint column forms and probabilities
at endpoint coordinate w=log X. Fix four positive variables X1,X2,
Y1,Y2. Define the positive, generally UNNORMALIZED weights

    z_j=c_j/[L_X1(beta_j)L_X2(beta_j)L_Y1(beta_j)L_Y2(beta_j)],
    m_n=sum_j z_j*beta_j^n,
    H(m)=det [[m0,m1,m2],[m1,m2,m3],[m2,m3,m4]].              (1)

Every denominator is positive. The moment measure z is not silently
renormalized; its mass m0 need not equal one.

## 2. Complete coefficient and determinant identity

For positive X1,X2 define the coefficient matrix

    B_X=[[1, X1+X2-2, (X1-1)(X2-1)],
         [0, X1,       X1*(X2-1)],
         [0, X2,       X2*(X1-1)]].                         (2)

Direct multiplication at each beta gives

    (1,P_X1,P_X2)^T
       =B_X*(1,beta,beta^2)^T/[L_X1*L_X2],
    det B_X=X1*X2*(X1-X2).                                (3)

The analogous formula holds for B_Y. Hence the cross-moment matrix
with row functions (1,P_X1,P_X2) and column functions
(1,P_Y1,P_Y2) is EXACTLY

    B_X * [[m0,m1,m2],[m1,m2,m3],[m2,m3,m4]] * B_Y^T.

Its first entry is sum c_j=1. The elementary Schur-complement row
subtractions identify its determinant with the two-by-two covariance
minor. Taking determinants therefore proves the universal identity

    Cov_c(P_X1,P_Y1)*Cov_c(P_X2,P_Y2)
      -Cov_c(P_X1,P_Y2)*Cov_c(P_X2,P_Y1)
      =X1*X2*Y1*Y2*(X2-X1)*(Y2-Y1)*H(m).                  (4)

No ordering, distinct-support premise or inverse is needed for the
identity itself. A repeated parameter makes both sides zero.

## 3. Exact nonnegative factor and all degeneracies

The middle matrix in (1) is the finite Gram matrix of
(1,beta,beta^2) with positive weights z. Expanding its determinant
multilinearly and grouping support triples gives

    H(m)=sum_(i<j<k) z_i*z_j*z_k
            *(beta_j-beta_i)^2*(beta_k-beta_i)^2
                                *(beta_k-beta_j)^2>=0.     (5)

This identity includes repeated ratios and fewer than three distinct
classes; their terms vanish. Three distinct positive-mass classes
give H>0. Equations(4),(5) prove TP2 on ordered endpoint variables.
Dividing by the four positive arc-speed normalizers proves TP2 of
the actual normalized kernel K in the global chord proof.
The proof needs only weak TP2, so the two-class equality case is
part of the theorem, not a discarded zero determinant.

## 4. Bind a finite matched reflection without an inverse solve

For a current positive endpoint X, let t=X-1 and define

    A=sum c_j/L_X(beta_j)^2,
    B=sum c_j*beta_j/L_X(beta_j)^2,
    C=sum c_j*beta_j^2/L_X(beta_j)^2.

Choose a positive matched endpoint R and put

    m=M(R)= [sum c_j*beta_j/L_R(beta_j)]
                                 /[sum c_j/L_R(beta_j)].

When mB-C is nonzero, define the lag endpoint by

    y=(B-mA)/(mB-C), Y=1+y.                               (6)

Direct substitution gives (B+yC)/(A+yB)=m, so this is the
SAME actual moment match M(R)=M_X(Y). In the declared controls
Y>0 and all denominators are checked exactly. No approximate
inverse or search is used. The ordinary mean is strictly decreasing,
so R>X implies Y<X, and R<X implies Y>X.

The SAME tilted probability is

    alpha_j=c_j*L_Y(beta_j)/L_X(beta_j)^2,
    D=sum_j alpha_j*L_R(beta_j)>0,
    ptilt_j=alpha_j*L_R(beta_j)/D.

It has the exact current-at-R mean match
E_ptilt P_R=E_c P_R. The frozen square gap supplies

    0<Cov_ptilt(P_R,P_Y)<=Cov_c(P_R,P_Y).                  (7)

This is a statement about the actual matched tilt, not an arbitrary
pair of positive distributions.

## 5. Literal positive physical kernel and arbitrary output ordering

For finite exact binding choose once and for all l=1,b=64,
Delta=b-l, and let every declared endpoint X,Y,R,S lie in (1,64).
Set

    k_j=l+Delta*beta_j,
    physical(W)=(W-1)/(b-l*W)>0,
    rho=(S-1)*(l+Delta*m)/(b-l*S)>0.                       (8)

The last formula is obtained by solving
S-1=Delta*rho/[l*(1+rho)+Delta*m]. It therefore makes
the diagonal output at R exactly S, and the same moment match
makes the actual pair output at (X,Y) equal S. In raw physical
row ratios this states, with the SAME k,c,rho,

    F(physical(X),physical(Y))=physical(S)
        =F(physical(R),physical(R)).                      (9)

The construction permits S>R>X>Y, the positive inward ordering
absent from the old between-output work controls. It also permits
Y<X<S<R and the coordinate-reversed negative inward/outward cases.
Only the actual fixed-current speed proof uses S>=X; there is no
extra assumption S between R and Y. Every finite physical domain
and target ratio in (8),(9) is checked as an exact rational number.

## 6. Clear the new TP2 speed inequality with no square roots

Write V_U=Var_c(P_U), p_R=E_c P_R and let chi>0 be the SAME
ordinary row-response derivative in mean-logodds. The already
proved actual formulas are

    Dprime=chi*sqrt(V_R*V_S)/[p_R*(1-p_R)],
    a_lag=Cov_ptilt(P_R,P_Y)/sqrt(V_R*V_Y).

For an endpoint Z between X and R on a positive incoming branch,
the new step of the global proof is

    Dprime*a_lag*K(Z,S)<=kappa*K(Z,Y).                     (10)

All quantities have positive sign. Substituting the preceding
formulas cancels every square root except the same positive
factor sqrt(V_Z*V_Y) on both sides. The finite rational core is

    Cov_ptilt(P_R,P_Y)*Cov_c(P_Z,P_S)
        <=Cov_c(P_R,P_Y)*Cov_c(P_Z,P_S)
        <=Cov_c(P_R,P_S)*Cov_c(P_Z,P_Y)
        <=p_R*(1-p_R)*Cov_c(P_Z,P_Y).                     (11)

The first inequality is (7), the second is TP2 with rows Z<=R
and columns Y<=S, and the third is the probability covariance
bound. The last two products stay strictly positive. The mirror
ordering R<=Z and S<=Y gives the SAME middle inequality by
simultaneously reversing rows and columns in TP2. Thus both
speed directions can be controlled algebraically.

Multiplying (11) by chi and using any derived uniform upper bound
chi<=kappa<1 proves (10). For exact finite controls one may use
the already formalized rational coarser rate
(AD-BC)/(AD+BC), with A=l+b*rho,B=b*(1+rho),
C=l*(1+rho),D=b+l*rho. No square root or sampled comparison
against an unspecified rate is required. Crucially the checker
must NOT assert Dprime*a_lag<=kappa on inward S>R: that older
unweighted assertion need not hold. The kernel factors in (10)
are essential.

## 7. Independent raw derivative normalization

Let N=sum alpha_j, U=l*(1+rho)+Delta*m and G_t=A*C-B^2>0.
Differentiate the literal endpoint output in its positive lag Y:

    |d log S/d log Y|=Y/S * Delta^2*rho*G_t/(U^2*N^2).    (12)

Indeed the tilted mean has derivative G_t/N^2 in y=Y-1,
and the response derivative is -Delta^2*rho/U^2.
The actual arc lag derivative is sqrt(V_S/V_Y) times (12).
Squaring and substituting the matched mean/tilt gives exactly
(Dprime*a_lag)^2. This check binds the new rational inequality
to the SAME raw scalar quotient without relying on a producer's
normalized derivative formula. It is valid in BOTH inward and
outward output orderings. There is no energy integration here.

## 8. Declared finite controls and verification scope

The planned checker uses a small fixed list of positive endpoint
supports/masses, including two classes, three classes, five classes
and repeated classes. Its endpoint quadruples are explicitly chosen
from fixed rational lists, with equality and strict-order guards.
It checks the universal coefficient determinants, (4),(5), the
matched identities (6)--(9), the cleared positive chain (11),
the physical derivative identity (12) and both sign orientations.
It also retains constant-ratio guards separately from the positive
variance formulas. There is no sampling until success, parameter
optimization, orbit/period search, quadrature, approximate logarithm,
square root, numerical root or estimated energy sign.

These controls are a finite implementation/binding gate. The complete
global argument is the separate analytic proof5b53d553, whose rest,
turn, speed-integration and compactness estimates are universal.
Neither the finite controls nor this factorization is substituted
for that proof or its future complete Lean/original-input binding.
