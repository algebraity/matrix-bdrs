# Actual proximal optimality gives a contrast-independent quiet-entry test

Root, 2026-11-17 UTC. Complete derivation BEFORE use. The purpose is
to close the quiet-slow alternative in a finite positive-kernel phase
argument without a kernel-dependent local-curvature constant. It does
not prove that all trajectories reach the stated tests. There is no
parameter, radius, trajectory, solver or numerical evaluation.

## 1. The exact actual proximal inequality, without an output inverse

Use ANY finite positive K, arbitrary positive equal-total targets,
and their normalized probabilities r,c. Retain the rank-free actual
notation in RANK_FREE_FIXED_TARGET_SLOW_WORK:

    u_n=Pi log Q_n=gradPsi(p_n), n>=2,
    v_n=u_n-u_(n-1), n>=3,
    g=Pi log(p_(n+1)/c),
    v_(n+1)=v_n-g,
    P(u)=Psi(c)+Psi^*(u)-c dot u>=0.

The actual p_(n+1)-c is a selected SUBGRADIENT of P at u_(n+1).
This holds when Psi is degenerate and does not require P to be
differentiable. Define the fixed convex function

    A_c(s)=log(sum_j c_j exp(s_j))-c dot s.

At s=g one has gradA_c(g)=p_(n+1)-c. The actual next point is
therefore the unique global minimizer of the convex objective

    y -> A_c(2u_n-u_(n-1)-y)+P(y).

Its subgradient contains zero at the actual next point; strict
convexity of A_c on the mean-zero space gives uniqueness. Testing
this SAME objective at y=u_n gives the global finite inequality

    A_c(g)+P(u_(n+1)) <= A_c(v_n)+P(u_n).       (1)

No approximate step or invented predecessor is used. This differs
from an assumed small output displacement: (1) will DERIVE that
displacement from current energy alone.

## 2. One target-only invariant energy threshold

Put mu=min_j c_j. The one-column case is immediate, with zero
centered velocity and the already balanced first matrix output.
For N>=2 one has0<mu<=1/2. Set

    C_c=diag(c)-c*c^T,
    Qenergy_n=P(u_n)+(1/2)*v_n^T C_c v_n,
    tau=mu^4/128, R=mu/4.

On the mean-zero space C_c>=mu*Id. Every softmax covariance is
at most Id/2, so integrating the Hessian of A_c gives

    0<=A_c(s)<=||s||^2/4 for EVERY s.

For ||s||<=R, each probability in the softmax Hessian of A_c is
at least mu*exp(-osc(s))>=mu/2: indeed osc(s)<=2R=mu/2<=1/4,
and exp(-x)>=1-x. Thus on this entire ball

    Hess A_c>=mu*Id/2, A_c(s)>=mu*||s||^2/4.

In particular A_c(s)>=mu^3/64 on its boundary ||s||=R. Convexity
and A_c(0)=0 imply the SAME lower bound for EVERY ||s||>=R by
restricting the ray to that boundary. No global strong convexity
of A_c is asserted.

Suppose ONE actual state at an honest n>=3 satisfies Qenergy_n<=tau.
The covariance lower bound gives

    ||v_n||^2<=2*tau/mu=mu^3/64,
    ||v_n||<=mu/8.

Since1/(2mu)>=1, (1) and the upper bound for A_c give

    A_c(g)<=P(u_n)+||v_n||^2/4
           <=Qenergy_n/(2mu)<=mu^3/256.

This is strictly below the lower barrier mu^3/64, so ||g||<mu/4.
Consequently the OUTGOING velocity is derived to satisfy

    ||v_(n+1)||<=||v_n||+||g||<3mu/8<mu/2.     (2)

The established rank-free actual quadratic-work law now applies:

    Qenergy_(n+1)-Qenergy_n
       <=-(mu/4)*||g||^2-D_Psi(p_(n+1),p_n).  (3)

For completeness its exact remainder is
[softmax_c(g)-c-C_c*g] dot v_(n+1), of norm at most
||g||^2*||v_(n+1)||/2; subtracting g^T C_c g/2 proves(3)
from(2). It uses the SAME positive terms as the earlier work law.

Thus Qenergy_(n+1)<=Qenergy_n<=tau. Induction derives (2),(3) at
EVERY subsequent step, without any future slow-tail hypothesis or
kernel-dependent curvature bound. Summing(3) gives g_n->0, hence
p_n->c and u_n=gradPsi(p_n)->ustar=gradPsi(c). The rank-free
original scaling completion gives positive factors of the SAME K
and BOTH original marginals at their ORIGINAL common total.

This is an all-shape, all-rank, target-only energy ENTRY CRITERION.
The energy itself depends on the physical K through P. No universal
claim that arbitrary initial histories enter it is made.

## 3. A quiet actual current output has small positional energy

Now specialize to a positive square N-by-N K with Kii=1 and BOTH
uniform targets. Raw ones give the same ordinary response. Row
normalization to Kii=1 is allowed: positive row gauges cancel from
S_K and shift F by a constant, which cancels from P.

Let Q be an ACTUAL ordinary output S_K(z), with the SAME actual
positive preceding bare input z. Suppose the CURRENT position has

    sum_(j!=i) Kij*Q_j/Q_i<=epsilon for EVERY row i,
    0<epsilon<=1/(2N).                           (4)

Put w_i=1/(Kz)_i and theta_i=Q_i*w_i. The column equations give

    1=theta_j+sum_(i!=j) Kij*(Q_j/Q_i)*theta_i.

Thus0<theta_j<=1. Every incoming coefficient is one of the
nonnegative terms in a row test(4), so each is at most epsilon.
There are N-1 incoming terms, giving

    1-(N-1)epsilon<=theta_i<=1.

The SAME preinput therefore satisfies

    z_i <= Q_i/[1-(N-1)epsilon],
    z_i >= Q_i*[1-N*epsilon]/[1-(N-1)epsilon].

The upper bound uses z_i<=(Kz)_i=Q_i/theta_i. For the lower bound
subtract the off-diagonal terms from (Kz)_i>=Q_i and use(4).
Both denominators and the lower bound are positive. Consequently

    sum_(j!=i) Kij*z_j/z_i
       <=epsilon/(1-N*epsilon)<=2epsilon.       (5)

No inverse matrix or substituted preinput has been used: z is the
actual preinput which produced Q, whatever the rank of K.

Let p be its actual intermediate marginal and x=Pi log z, so
u=Pi log Q=gradPsi(p). Exact Fenchel subtraction gives

    P(u)=D_Psi(c,p)
        =Fstar(c)+F(x)-c dot x-KL(c||p).

Because r=c is uniform and Kii=1,

    F(x)-c dot x=(1/N)*sum_i log[(Kz)_i/z_i]>=0.

Hence Fstar(c)=-min_x[F(x)-c dot x]<=0, and(5) proves

    0<=P(Pi log Q)<=log(1+2epsilon)<=2epsilon.   (6)

This is a CURRENT-POSITION test for the actual potential, with no
inaccessible inverse chart or initial-history assumption hidden in it.

## 4. Concrete quiet-slow convergence and its avoidance consequence

For square uniform-target data, mu=1/N and C_c=Pi/N. If at ONE
actual n>=3 the finite CURRENT inequalities hold,

    row tests(4),
    epsilon<=min(1/(2N),tau/4),
    ||Pi log(Q_n/Q_(n-1))||^2<=N*tau,           (7)

then(6) gives P(u_n)<=tau/2 and the kinetic is at most tau/2.
Thus Qenergy_n<=tau, and Section2 proves whole original convergence.
All future slow/entry conditions have been DERIVED from the one
actual quiet-slow pair. No parameter or trajectory is evaluated.

Equivalently, any genuinely nonconvergent actual history must,
at EVERY honest current position satisfying the fixed quiet tests
with epsilon<=min(1/(2N),tau/4), have

    ||Pi log(Q_n/Q_(n-1))||>sqrt(N*tau).         (8)

This is a fixed positive velocity gap independent of matrix contrast,
derived by contradiction from an actual convergence criterion. It
is not a supplied incoming gap or an assumed eventual slow tail.
It can be used in a quiet-flight duration argument only after the
actual row tests(4) are established in that phase.

For N=3 the formulas apply directly to the original positive chiral
kernel I+tP+sP^2, whose diagonal is one. Its exact similarity gauge
E^-1 K E and Qhat=E^-1 Q preserve EACH row odds Kij*Q_j/Q_i, so
the current tests are identical in the original and PATH coordinates.
The common total C/3 cancels from the ordinary response and is
retained by the final original matrix limit.

Global occurrence and coverage of the quiet/active phases, their
interfaces and all large-amplitude work remain open. This note is
not an unrestricted all-start theorem or a replacement objective.
It supplies the precise uniform quiet-slow ingredient for that
global task, with no new experiment, code, compiler, solver, formal
certificate or mutation of any earlier frozen source/README.
