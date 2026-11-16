# The same effective reflection has a global current derivative bound

Agent4, 2026-11-16 UTC. Complete before-use companion to the
[global arc-reflection proof](PROOF.md). It uses the SAME finite
physical model, effective input and probability tilt. It adds a
current-derivative bound and couples the two covariance-square
deficits. No energy or convergence inequality is inferred.

## 1. Differentiate the same matched input in its current

Use the linked proof's positive affine forms L_j(t), onto-real
arc h, ordinary mean M and matched input R=R_x(y). Write

    H=H(R), u_j=beta_j/L_j(R), m=sum_j c_j u_j=Q(R),
    N=sum_j c_j L_j(y)/L_j(x)^2,
    w_j=c_j L_j(y)/(N L_j(x)^2),
    p_j=c_j L_j(R)L_j(y)/(D L_j(x)^2), D=N/H.

The w and p are positive probabilities. They obey

    M_x(y)=sum_j w_j beta_j=M(R)=m/H,
    sum_j p_j u_j=m,
    w_j=p_j/[H L_j(R)].                           (1)

Keep y fixed and differentiate the original finite mean with
respect to x. The logarithmic derivative of each unnormalized
w weight is -2 beta_j/L_j(x). Consequently

    partial_x M_x(y)=-2 Cov_w(beta,u_x),
    u_x,j=beta_j/L_j(x).                          (2)

For any finite vector f, the exact identity

    w_j[beta_j-M(R)]=p_j(u_j-m)/H^2

follows from H+R*m=1 and beta_j/L_j(R)=u_j. Thus

    Cov_w(beta,f)=Cov_p(u_R,f)/H^2.               (3)

Since M'(R)=-G(R)/H^2, implicit differentiation of the SAME
moment match M(R)=M_x(y) gives

    partial_x R_x(y)=2 Cov_p(u_R,u_x)/G(R)>0.     (4)

The covariance is strictly positive: both u_R and u_x are strictly
increasing functions of beta_j, there are at least two distinct
beta values, and every p_j is positive. In arc coordinates
q=h(x),r=h(y), let E(q,r)=h(R_x(y)). Then

    partial_q E(q,r)
      =2 Cov_p(u_R,u_x)/sqrt[G(R)G(x)]>0.         (5)

No variation of the physical masses, kernel or row ratio is
introduced in these derivatives.

## 2. A second affine subtraction with the same squared residual

Suppose y!=x. Retain the linked proof's abbreviations

    e=x-R, d=y-R,
    Qpoly(u)=1+d*u-D*(1+e*u)^2,
    p_j-c_j=c_j Qpoly(u_j)/[D*(1+e*u_j)^2].

Because R_x is strictly decreasing in y and R_x(x)=x, the signs
of e and d-e=y-x agree. Hence e(e-d)<0. Define

    lambda_x=(1+e*m)/[e*(e-d)]<0,
    g_x(u)=u*(u-m)/(1+e*u),
    ell_x(u)=[-m+lambda_x*(e+D*e-d)]u
                                      -lambda_x*(1-D).

The numerator1+e*m=sum_j c_j L_j(x)/L_j(R) is positive.
Every denominator1+e*u_j=L_j(x)/L_j(R) is positive too.
Expansion of constant, linear and quadratic coefficients proves

    g_x(u)-ell_x(u)=lambda_x Qpoly(u)/(1+e*u).    (6)

For detail, write ell_x=A*u+B. The constant equation is
B=-lambda_x(1-D). The linear equation is
A=-m+lambda_x(e+D*e-d). The remaining quadratic equation is
1+e*m=lambda_x*e*(e-d), precisely the definition of lambda_x.

The common mass and common u_R mean of p,c cancel the affine
ell_x. Since u_x=u_R/(1+e*u_R), equation(6) gives the exact gap

    Cgap_x:=Cov_c(u_R,u_x)-Cov_p(u_R,u_x)
      =(-lambda_x/D) sum_j c_j Qpoly(u_j)^2
                                         /(1+e*u_j)^3>=0. (7)

With at least three distinct ratios, e!=0 and Qpoly is a nonzero
quadratic with leading coefficient-D e^2. It cannot vanish at
three distinct u_j values. Therefore the gap in(7) is STRICT.

## 3. The global current bound and its guards

Ordinary finite covariance Cauchy gives

    Cov_p(u_R,u_x)<=Cov_c(u_R,u_x)
                            <=sqrt[G(R)G(x)].

Combining with(5) proves globally

    0<partial_q E(q,r)<=2.                       (8)

At three or more distinct ratio classes the upper bound is
STRICT whenever q!=r. If q=r, then x=y=R,p=c,u_R=u_x;
formula(5) gives partial_q E=2 directly. The singular lambda_x
formula is not used on that diagonal.

For exactly two ratio classes the common mass/mean match forces
p=c, and any two functions of the two support values are affine
there. Positive covariance gives equality in Cauchy, so
partial_q E=2 everywhere, in agreement with the exact reflection
E(q,r)=2q-r. With only one class the arc metric is undefined and
the physical map is constant; that case is kept separate.

Together with the linked global lag theorem, the SAME effective
reflection has the derivative rectangle

    0< E_q<=2, -1<=E_r<0,

with both nontrivial upper-magnitude bounds strict away from the
diagonal at three classes. In particular for q1<q2 at fixed r,
0<E(q2,r)-E(q1,r)<=2(q2-q1), by the mean value theorem. The
upper inequality is strict at three classes: the derivative is
strictly below2 except possibly at the single point q=r.

This is a bound on the effective REFLECTION. The actual update
is Darc composed with E, so multiplying by Darc'(E) can expand.
The rectangle includes the limiting critical reflection and does
not give a common pair norm, uniform contraction or convergence.

## 4. The two square gaps are quantitatively related

For y!=x let Cgap_y be the linked proof's exact covariance gap
Cov_c(u_R,u_y)-Cov_p(u_R,u_y). It is

    Cgap_y=(1+d*m)/[D^2*(d-e)^2]
       *sum_j c_j Qpoly(u_j)^2
                    /[(1+e*u_j)^2*(1+d*u_j)].

Define the strictly positive prefactor

    K0=D*(1+e*m)*(d-e)/[e*(1+d*m)].

Comparing the nonnegative summands of this formula and(7) gives

    K0*min_j[L_j(y)/L_j(x)]*Cgap_y
        <=Cgap_x
        <=K0*max_j[L_j(y)/L_j(x)]*Cgap_y.         (9)

This is also valid if both gaps vanish at two classes. At three
classes the two gaps are positive. Equation(9) compares the
COVARIANCE square deficits; it does not identify them with the
whole derivative losses, which also include the separate Cauchy
deficits. No unsafe division by a vanishing gap occurs.

Thus the current and lag damping derive from the very same
residual and cannot be prescribed independently. Whether this
coupling pays the negative curvature of the SAME extended
implicit potential over every actual branch remains unproved.
No all-time work budget, small-shape theorem, period exclusion,
solver assertion or production-source change is supplied here.
Independent implementation calibration and specialized Lean are
separate gates.
