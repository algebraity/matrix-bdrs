# The corrected secant-metric energy can increase at unequal states

Agent3, 2026-11-16 UTC. Complete analytic derivation before the finite
checker. Agent2 independently checked the asymptotic mechanism;
Agent4 supplied the coarse finite constants used below. This is an
obstruction to one proposed energy, not a BDRS counterexample. The
positive example has two columns, a class already proved convergent.

## 1. Exact data and the energy under examination

Use the definitions of the
[corrected metric proof](../secant_metric_diagonal_dissipation/PROOF.md).
Fix

    w=2^(-80), k=(w^2,1), c=(w,1-w),
    r=(1/2,1/2), rho=1, a=1/2,
    y=2, x=8/w.

The positive kernel has rows k and (1,1). Let

    P0(r)=w^2*exp(r)/(1+w^2*exp(r)),
    P1(r)=exp(r)/(1+exp(r)),
    p(r)=w*P0(r)+(1-w)*P1(r),
    mu(r)=w*(1-w)*(P1(r)-P0(r))^2/[p(r)*(1-p(r))],
    g(r)=logit(p(r)), f(r)=p(r)-1/2,
    ell(r)=f(r)/g(r),

with ell=1/4 at p=1/2. The previously proved integral representation
of the logistic secant mean gives 0<ell<=1/4 continuously everywhere.
Put m=mu*ell, H'=sqrt(m), and

    V(r)=w*log(1+w^2*exp(r))+(1-w)*log(1+exp(r))-r/2,
    E(r,q)=V(r)+(H(r)-H(q))^2/2.

The additive constant in H is irrelevant. Its integrands are positive
and continuous on every finite interval. Define the EXACT next state

    z=[sum_j c_j*(1+k_j*y)/(1+k_j*x)^2]
       /[sum_j c_j*k_j*(1+k_j*y)/(1+k_j*x)^2].

Write u=log y, t=log x, s=log z. The finite rational checker verifies

    5/2 < z/x < 3,
    1 < y < x < z < w^(-2),
    w < 1/44,  2^(-20) < 1/56.

All these are integer comparisons after exact denominator clearing.
The open interval (1,w^(-2)) is the attainable scalar-image interval.
No approximate root or periodic orbit is involved.

## 2. Uniform bounds for the metric integrand

For any real r, put X=exp(r)>0. Since 0<P0<P1<1,

    p >= (1-w)*P1,    1-p >= 1-P1,
    (P1-P0)^2 <= P1^2.

The exact two-point variance formula therefore gives

    0 < mu <= w*P1/(1-P1) = w*exp(r),
    mu < 1.                                             (1)

These bounds use the actual finite kernel and hold for EVERY r.
Also p>=(1-w)*X/(1+X), and logit is increasing, so

    g(r) >= r+log(1-w)-log(1+w*exp(r)).                  (2)

Let L=-log w=80*log2. The elementary bounds needed below are

    1/2 < log2 < 7/10,  log9 < 3,  log(1-w) > -1.

For completeness, the integrated geometric series gives
log2=2*sum_(n>=0) 3^(-(2n+1))/(2n+1). Its first term is 2/3;
bounding every later denominator below by 3 gives the strict upper
bound 2/3+1/36=25/36<7/10. Furthermore
log9=3log2+log(9/8)<21/10+1/8<3, by log(1+d)<d for d>0.
Since w<1/2, log(1-w)>-log2>-1.

For L/2<=r<=t=L+log8, one has w*exp(r)<=8. Equation (2) gives

    g(r) >= L/2+log(1-w)-log9 > 20-1-3 = 16.

Thus f(r)>0 on this segment and

    m(r)=mu(r)*f(r)/g(r) < mu(r)/32.                    (3)

The continuous definition at g=0 is only needed outside this late
segment; it causes no division by zero in (3).

## 3. The old kinetic energy is small without quadrature

Both u=log2<L/2 and L<t hold. Split the positive length
D=H(t)-H(u) at L/2. On the first segment, ell<=1/4 and (1) give

    integral_u^(L/2) sqrt(m(r)) dr
      <= (sqrt(w)/2)*integral_u^(L/2) exp(r/2) dr
      < w^(1/4) = 2^(-20) < 1/56.                     (4)

On the late segment use (3), sqrt32>28/5, and (1), splitting once
more at L:

    integral_(L/2)^t sqrt(mu(r)) dr
      <= sqrt(w)*integral_(L/2)^L exp(r/2) dr + (t-L)
      < 2+log8 < 41/10.

Consequently

    integral_(L/2)^t sqrt(m(r)) dr
      < (5/28)*(41/10) = 41/56.

Together with (4) this proves

    0 < D < 3/4,     D^2/2 < 9/32.                    (5)

Every integral comparison is on a finite interval with continuous
integrands. No numerical integration, approximate square root, or
limiting zero kernel is used in this finite estimate.

## 4. The actual potential increase is larger

Set R=z/x>5/2. The low-ratio column's potential contribution is
positive because z>x. For the other column,

    log((1+z)/(1+x))
      =log R+log(1+1/z)-log(1+1/x)
      >log R-1/x.

Subtracting the row term gives

    V(s)-V(t) > (1/2-w)*log R-1/x
                = (1/2-w)*log R-w/8.                 (6)

For q>1, differentiating
log q-2(q-1)/(q+1) gives (q-1)^2/[q(q+1)^2]>0.
Its value at one is zero; hence log(5/2)>6/7. The coefficient
1/2-w is positive, so (6) implies

    V(s)-V(t) > 3/7-55*w/56.                          (7)

The NEW kinetic energy is nonnegative. Dropping it and applying
(5) and (7) proves the exact strict lower bound

    E(s,t)-E(t,u)
      > 3/7-55*w/56-9/32
       =33/224-55*w/56
       >1/8,                                        (8)

where the final inequality is equivalent to w<1/44. Thus the
GENERAL unequal-state one-step dissipation inequality for this
corrected metric is false, despite its valid from-rest dissipation
and its favorable fixed-velocity wide-plateau limit.

## 5. Positive original input and initialization

Let K have rows k and (1,1), let A=(x,1), and define

    q_j(v)=c_j/(1+k_j*v),
    M_ij=A_i*K_ij*q_j(x),
    v_initial,j=q_j(x)/q_j(y).

All entries and the initial auxiliary vector are positive rational
numbers. The column sums of M are exactly c. Direct substitution
in the ORIGINAL row update gives

    u_i*A_i=r_i/[sum_j K_ij*q_j(x)^2/q_j(y)].

The ratio of these two updated row coefficients is exactly z. The
finite checker reconstructs M, its column sums, the auxiliary vector,
and this original-step equality independently of the metric bounds.
Both current and previous ratios lie strictly in the positive image
interval, so the example does not depend on a boundary scalar state.

If one uses M itself as the fixed kernel in the canonical original
row coordinates, its column ratios are x*k_j. The relative previous,
current and next ratios are y/x, 1 and z/x. The probability curve,
mu, g and m are the old curves translated by t; the potential gains
an additive constant. H-lengths and the energy change are therefore
unchanged. This confirms the same energy failure on a valid positive
original step without assuming an unrelated scalar trajectory.

This is NOT a nonconvergence or periodic-orbit witness. The physical
input is two-by-two and hence belongs to the already completely
proved convergent two-column class. No conclusion against modified
energies, dissipation over several steps, eventual monotonicity, or
global two-row convergence follows from (8). The from-rest theorem
is unchanged. Specialized Lean binding remains separate.
