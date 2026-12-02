# Exact symmetric inverse-barrier history and relative convexity

Agent2, 2026-11-17 UTC. Complete derivation BEFORE use. This treats
the SAME positive family K=J-aI, 0<a<1, at both uniform targets C/3.
It derives constraints on full actual positive-pair histories and a
global relative-convexity inequality on a fixed convex chart. The last
energy identity retains a signed normalization term; no convergence
or universal energy decrease is claimed. No specialized computation,
numerical test, solver, or period exclusion is used.

## 1. Literal inverse response on a convex cone

Write S=3-a and let J be the all-one matrix. The symmetric invertible
kernel has

    K^-1=(J/S-I)/a.

For a vector u set W(u)=(sum_j u_j)/S. Its inverse-positive cone is

    C_a={u:K^-1*u>0}={u:0<u_j<W(u) for every j}.

The second equality holds because u=K*w with w>0 has positive entries,
and K^-1*u=(W(u)*ones-u)/a. Define on this OPEN CONVEX cone

    F(u)=-sum_j log((K^-1*u)_j),
    phi(u)=-sum_j log u_j, U(u)=F(u)-phi(u).

F is a convex logarithmic barrier with positive-definite Hessian:

    gradF(u)=-K^-1*[1/(K^-1*u)],
    HessF(u)=K^-1*diag[1/(K^-1*u)^2]*K^-1.

It is logarithmically homogeneous of degree three:
F(tu)=F(u)-3log t, gradF(tu)=gradF(u)/t, and
u dot gradF(u)=-3. The symmetry of K is ESSENTIAL for the gradient
formula. A general nonsymmetric inverse response is not substituted.

For the raw ordinary response

    Qplus=1/[K*(1/(K*z))], uplus=1/Qplus,

one has EXACTLY

    uplus=K*[1/(K*z)] in C_a,
    -gradF(uplus)=z>0.                          (1)

Conversely, u in C_a with -gradF(u)>0 is the inverse of the ordinary
output at that literal positive input. Thus positivity of the inverse
input is an additional physical condition; the whole cone is not
silently identified with the actual image.

## 2. An exact normalized history and its entropy scalar

For ANY positive starting pair Q0,Q1, use the actual SAME recurrence

    z_n=Q_n^2/Q_(n-1), Q_(n+1)=ordinary_K(z_n), n>=1.

Let u_n=1/Q_n, W_n=W(u_n)>0, and d_n=u_n/W_n. Every d_n has sum S.
After the honest output prefix n>=2, u_n is in C_a and

    1-a<d_j,n<1, sum_j d_j,n=S.                  (2)

These points lie in the fixed OPEN CONVEX triangle D_a specified by
(2). Its lower bound follows from the upper bounds on the other two
coordinates. It is not the generally nonconvex actual inverse image:
the extra condition -gradF(d_n)>0 is still retained from(1).

At one step put x=d_n, y=d_(n-1), z=d_(n+1), and

    kappa_n=W_(n+1)*W_(n-1)/W_n^2>0.

Homogeneity and(1) give the FULL vector equation

    gradF(z)=-kappa_n*y/x^2.                    (3)

The potential F and the chart d are the same at every time. Euler's
identity gives the exact scale constraint

    kappa_n*sum_j(y_j*z_j/x_j^2)=3.              (4)

Define the literal raw bare-input marginal and its uniform KL by

    nu_j=sum_i Kij*z_n,j/(K*z_n)_i,
    K_n=-(1/3)*sum_j log nu_j>=0.

The SAME ordinary update gives the coordinate identities

    nu_j=kappa_n*y_j*z_j/x_j^2, sum_j nu_j=3.

Consequently the scalar is tied exactly to entropy:

    3log kappa_n
       =phi(z)+phi(y)-2phi(x)-3K_n.             (5)

Neither kappa nor the future point z can be independently selected.
The formulas keep the raw common scale until it has been accounted
for by(4)--(5); no fictitious literal periodic scaling is imposed.

## 3. A global three-coordinate complementary-barrier inequality

For EVERY positive probability vector p with three coordinates, and
EVERY h with sum h=0, the following inequality holds:

    sum_j h_j^2/(1-p_j)^2 <= sum_j h_j^2/p_j^2. (6)

Here is a complete finite proof, including the case of a negative
coefficient in the difference. Put

    c(t)=1/t^2-1/(1-t)^2
        =(1-2t)/[t^2*(1-t)^2].

If all p_j<=1/2, each c(p_j)>=0 and(6) is immediate. Otherwise relabel
p0>1/2, put b=p1,c0=p2,s=b+c0=1-p0<1/2, and note c(p0)=-c(s).
For 0<t<1/2 the positive reciprocal coefficient is

    R(t)=1/c(t)=t^2+t^4/(1-2t).

The function R(t)/t=t+t^3/(1-2t) is strictly increasing. This can be
seen by differentiating; its derivative is

    1+t^2*(3-4t)/(1-2t)^2>0.

Therefore R(b)+R(c0)<=R(s). Weighted Cauchy gives

    c(b)*h1^2+c(c0)*h2^2
      >=(h1+h2)^2/[R(b)+R(c0)]
      >=c(s)*(h1+h2)^2=c(s)*h0^2.

This proves(6) in the remaining case. All denominators are strictly
positive. At p_j=1/2 the first case applies without division by its
zero coefficient. The proof also shows strict positivity of the
difference on nonzero tangent h for every interior p, but only the
weak inequality is needed below.

## 4. Global relative convexity on the convex chart

Write d_j=1-a*p_j for d in D_a, so p is a positive probability
vector. Along this affine chart, F(d)=-sum log p_j and
phi(d)=-sum log(1-a*p_j). For any tangent h in p coordinates,

    D^2 phi(d)[h,h]=a^2*sum_j h_j^2/(1-a*p_j)^2
       <=a^2*sum_j h_j^2/(1-p_j)^2
       <=a^2*D^2 F(d)[h,h].                    (7)

The notation in(7) denotes derivatives after the affine substitution;
the common factors from changing tangent coordinates cancel. Thus on
the ENTIRE convex triangle D_a,

    Hess F >= (1/a^2)*Hess phi,
    Hess U >= (1/a^2-1)*Hess phi >0.            (8)

Integrate the scalar second derivatives on any segment in D_a. For
the ordinary oriented Bregman divergences this proves globally

    D_F(b,c)>=(1/a^2)*D_phi(b,c),
    D_U(b,c)>=(1/a^2-1)*D_phi(b,c)>=0.           (9)

No segment is required to remain in the actual ordinary-output image;
D_a is convex and the barrier is defined on ALL of it. The center
dstar=(S/3)*ones is stationary for U on this triangle by permutation
symmetry. Strict convexity proves

    U(d)>=U(dstar)=3log S.

This is a global relative-convexity constraint, not a new assertion of
ordinary Euclidean contraction of the full inertial pair map.

Equivalently, for arbitrary positive normalized p,q, positive linear
complementation obeys the two-point logarithmic-barrier contraction

    D_phi(K*p,K*q)<=a^2*D_phi(p,q).             (10)

Indeed K*h=-a*h on the simplex tangent and K*p=ones-a*p, so the same
Hessian estimate(6)--(7) integrates on the simplex. Common scaling of
both arguments leaves D_phi unchanged. This does not state a result
for independently rescaled arguments or arbitrary inertial reflection.

## 5. Exact ratio-energy drift and the remaining normalization work

Let D_phi(y,x)=phi(y)-phi(x)-gradphi(x) dot (y-x). It is nonnegative
and equals

    D_phi(y,x)=phi(y)-phi(x)+T-3,
    T=sum_j y_j/x_j.

A nonnegative actual candidate on the same history is

    E_n=U(d_n)-3log S+D_phi(d_(n-1),d_n).        (11)

For n>=2, both x=d_n and z=d_(n+1) lie in D_a; y need only be
positive with sum S. No energy descent is assumed in defining(11).
Use(3), gradU(z)=gradF(z)+1/z, and(4). Writing Tplus=sum_j x_j/z_j
gives the exact identity

    U(z)-U(x)=kappa_n*T-Tplus-D_U(x,z).

Subtract the two exact D_phi formulas and then use(5). The resulting
FULL actual drift is

    E_(n+1)-E_n
      =T*(kappa_n-1)-3log kappa_n-3K_n-D_U(x,z). (12)

The last term has the global lower bound(9). The remaining scalar
normalization work T*(kappa-1)-3log kappa is retained; kappa is not
known to lie on one chosen side of one. Equation(12), including its
entropy and the exact tied constraints(3)--(5), is the next target for
an actual cumulative or corrected-energy inequality. Relative
convexity alone has not been declared to pay it.

The potential U itself is the existing balancing/dual potential in
inverse-profile coordinates, rather than a new independently chosen
force potential. In particular, with w=K^-1*u,

    U(u)=sum log u_j-sum log w_j,

and the raw original matrix after an output has Xij=(C/3)*Kij*Qj*wi.
Thus U is also the familiar logarithmic scaling objective in the row
prior w (K is symmetric). The proposed kinetic in(11) is specifically
the logarithmic-barrier Bregman divergence in the FIXED arithmetic
chart; a geometric gauge or an optimized common kinetic scale cannot
be substituted without rederiving(12).

## 6. Literal original scope and explicit open gap

For every positive original auxiliary v use the canonical raw seed
Q0=1/v,Q1=ones and the SAME original K=J-aI. Both targets C/3, for
ANY C>0, give exactly the raw ordinary recurrence above because their
common scale cancels. All stated constraints therefore apply after
the derived finite output prefix. They also hold for arbitrary
positive cumulative starting pairs under their actual recurrence.

If an energy or cumulative estimate from these identities proves
convergence of d_n, then 1/Q_n=W_n*d_n gives convergence of the SAME
projective column directions. The existing exact original reduction
would give positive factors of this original K and both C/3 margins.
No such convergence is inferred here from convexity or normalization
alone. The open task is to pay(12)'s normalization work, or to derive
a corrected projective kinetic storage with a closed cumulative law.
The previously certified increase of the cyclic delayed Gamma and
both matching traces remains fully consistent with this derivation.

Independent full mathematical reviews are required before using this
new companion. No source of the old proof or formal packages changed.
