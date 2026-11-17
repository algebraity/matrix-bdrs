# Global convergence for three column classes balanced at the arc-speed minimum

Coordinator, 2026-11-16 UTC. Complete analytic convergence proof before
specialized implementation. This uses the already fully reviewed
[global reflected-input theorem](../../2xn/global_arc_reflection/PROOF.md),
not a period exclusion. It proves an all-start, unbounded-contrast class
of genuine three-class two-row problems. General 2x3 and unrestricted
2xn convergence remain open.

## 1. Statement, grouping and an explicit reciprocal subfamily

Let K be a strictly positive two-row finite-column matrix, with positive
equal-total prescribed marginals r,c and any positive original auxiliary
start. Write k_j=K_0j/K_1j. Suppose exactly three distinct ratio values
l<k_middle<b occur. Normalize c by its positive total for the scalar
analysis and let A,B,C>0 be the total column probabilities in the low,
middle and high classes, respectively. Thus A+B+C=1. Put

    Delta=b-l, s=(k_middle-l)/Delta in(0,1),
    rho=r_0/r_1, X0=C*(1-s)/(A*s)>0.

Let x_star>0 be the unique balanced scalar, characterized by

    sum_j c_j k_j*x_star/(1+k_j*x_star)=rho/(1+rho).

The sufficient hypothesis for this theorem is

    (1+b*x_star)/(1+l*x_star)=X0.                 (1)

Then the SAME original BDRS matrices converge for EVERY positive
auxiliary start to positive row/column scalings with both prescribed
marginals. No bound on b/l is imposed.

Equal ratios can be grouped because all defining scalar sums are
linear in their column masses before the common rational quotient.
Grouping preserves F exactly. Convergence of the scalar history then
transfers back to every original column separately. Normalizing c here
does not change F and does not change the original matrix or start.

In particular the hypothesis always holds for

    k=(1/M,1,M), M>1,
    c=(1,eta,1)/(2+eta), eta>0,
    r=(1/2,1/2).                                 (2)

Thus this ENTIRE positive reciprocal three-class family converges from
all positive original starts at every M>1 and eta>0. Its cross-ratio is
M^2 and is unbounded. Copies within the three classes are also included.
The M=1 constant-ratio case converges immediately and is handled
separately. No full general two-row theorem is asserted.

## 2. Same positive-column extension and reflected-input identity

Use the same physical global column chart

    beta=(0,s,1), t in(-1,infinity), X=1+t>0,
    L=(1,1-s+sX,X), q_j(t)=c_j/L_j(t).

For an ordinary positive row ratio x, X=(1+b*x)/(1+l*x). The
extended column factors are positive for ALL X>0, even when their
reference row coefficients have a negative component. Actual row
updates still have positive factors. Write w=log X on the entire real
line. The ordinary diagonal in this coordinate is S(w).

Let h be the increasing column arc of the global theorem and write
H(w)=h(exp(w)-1). Its derivative is strictly positive. In arc coordinates
q=H(w), the SAME actual pair update has the exact identity

    q_next=D(q+theta(q,r_prev)*(q-r_prev)),
    D=H composed with S composed with H_inverse,
    0<theta<=1.                                 (3)

The bound is strict for distinct states with three ratio classes.
Only theta<=1 will be needed. The global theorem ensures that every
reflected/effective input in(3) is defined. It derives(3) from actual
positive column factors, exact mean matching and a covariance square
gap, rather than a comparison with another kernel.

## 3. An elementary global contraction bound for S

This paragraph supplies the required global diagonal estimate directly,
without importing a Birkhoff theorem. Here Kbar denotes the normalized
kernel with rows k_j and one. Its positive column gauge is already
accounted for by the exact scalar reduction; the original K and start
are retained in Section6. The ordinary positive-column map on forms is

    L -> Kbar^T [r/(Kbar(c/L))].

It preserves the two-dimensional column span. Its endpoint-normalized
output has endpoint ratio exp(S(w)), so its Hilbert coordinate is
exactly S(w). Let P_j=d log L_j/dw, namely

    P_low=0, P_middle=s exp(w)/(1-s+s exp(w)), P_high=1.

For each original row i put u_i=r_i/sum_j Kbar_ij c_j/L_j. Then

    d log u_i/dw
      =sum_j [Kbar_ij c_j/L_j /sum_h Kbar_ih c_h/L_h]*P_j=:v_i.

These are positive probability averages of numbers in[0,1], hence
0<=v_i<=1. Let z=u_0/u_1>0. Taking the derivative of the output
endpoint log ratio log[(b u_0+u_1)/(l u_0+u_1)] gives exactly

    S'(w)=[b*z/(1+b*z)-l*z/(1+l*z)]*(v_0-v_1).

The first bracket equals Delta*z/[(1+l*z)(1+b*z)] and is at most
Delta/b: its denominator is strictly larger than b*z. Also v_0-v_1<=1.
Monotonicity of the actual diagonal, already obtained from the same
moment chart, gives S'(w)>0. Consequently a valid GLOBAL constant is

    0<S'(w)<=kappa:=1-l/b<1 on the whole real line. (4)

This argument includes every positive column factor in the extended
curve, every positive target marginal and all repeated column classes.
It does not assume positivity of the reference row coefficients.

## 4. The arc speed decreases under S when the fixed point is its minimum

Set P=P_middle(w). The centered squared column-log tangent is the
variance of the three values(0,P,1) with masses(A,B,C). Therefore

    a(w)^2:=H'(w)^2
       =A*C+A*B*P^2+B*C*(1-P)^2
       =B*(A+C)*(P-C/(A+C))^2+A*C/(A+C).          (5)

Both identities follow by expansion using A+B+C=1. P strictly increases
from zero to one as w increases from minus to plus infinity. Hence a>0
strictly decreases up to its unique minimum at

    P0=C/(A+C), exp(w0)=C*(1-s)/(A*s)=X0,

and strictly increases after w0.

Hypothesis(1) says precisely that S(w0)=w0. Because S is increasing
and is a contraction by(4), S(w) lies strictly between w and w0 for
w!=w0. The two points are on the SAME side of the minimum w0. Thus

    a(S(w))<=a(w) for every real w.               (6)

The chain rule for D=H o S o H_inverse gives, using(4),(6),

    0<D'(H(w))=a(S(w))*S'(w)/a(w)<=kappa<1.       (7)

This is the missing SAME-metric diagonal bound for this particular
class. The known arc-diagonal expansion examples do not satisfy
hypothesis(1); they remain valid. No common-metric estimate for an
arbitrary three-class problem is inferred from(7).

## 5. Global damped implicit energy, with no missing decay premise

The globally defined increasing D has range J equal to the arc image
of the full positive absorbing scalar interval(rho/b,rho/l). This is
a bounded open interval containing its unique fixed point q_star.
Its inverse is defined throughout J. Every actual history enters J
in both coordinates after a finite elementary prefix. Its later
states remain in a compact subinterval of J, by continuity of the
actual positive map on the closed absorbing square.

Define on J

    g(q)=D_inverse(q)-q,
    V(q)=integral_(q_star)^q g(s) ds,
    E(q,r_prev)=V(q)+(q-r_prev)^2/2.

Equation(7) implies

    V''(q)=g'(q)>=m:=1/kappa-1>0.

The potential has its unique minimum V(q_star)=0. Strong convexity
and the tangent inequality at q give the two global bounds

    (m/2)*(q-q_star)^2<=V(q)<=g(q)^2/(2m).        (8)

The upper bound follows by writing
V(q)<=g(q)(q-q_star)-(m/2)(q-q_star)^2 and completing the square.
No inverse-domain, zero-derivative or nonconvex-potential gap remains
under(7).

For one actual step write v=q-r_prev, v_next=q_next-q and
u=q+theta*v. Equation(3) gives exactly

    g(q_next)=theta*v-v_next.

Let B_V(q,q_next)=V(q)-V(q_next)-g(q_next)*(q-q_next).
Strong convexity gives B_V>=(m/2)*v_next^2. Expanding the SAME
potential/kinetic difference proves the exact identity

    E_next-E_old
      =-g(q_next)^2/2-(1-theta^2)*v^2/2-B_V(q,q_next).

All terms have their displayed sign, since theta<=1. Therefore

    E_old-E_next
       >=g(q_next)^2/2+(m/2)*v_next^2
       >=m*E_next,                               (9)

where the last step is(8) at q_next. Thus, globally after the finite
prefix,

    E_(n+1)<=kappa*E_n,
    E_n<=kappa^n E_0 ->0.                         (10)

Equations(8),(10) make the ENTIRE actual arc-state sequence converge
to q_star. The inverse arc and physical chart are continuous near
that interior fixed point, so every positive scalar history converges
to x_star. This argument covers aperiodic histories as well as all
periods. It leaves no velocity/forcing/summability assumption unproved.
The geometric rate stated here is for scalar arc-pair energy.

## 6. The reciprocal family and SAME original-matrix completion

For(2) the grouped endpoint masses are equal A=C=1/(2+eta), while
B=eta/(2+eta)>0. Direct algebra gives

    s=(1-1/M)/(M-1/M)=1/(M+1), X0=M.

At original scalar x=1, the reciprocal endpoints have Bernoulli values
1/(M+1) and M/(M+1), and the middle value is1/2. Their c-weighted
mean is exactly1/2. With rho=1 this proves the actual fixed equation
F(1,1)=1. The endpoint chart at that same scalar is

    X_star=(1+M)/(1+1/M)=M=X0.

Hence every M>1,eta>0 satisfies(1). The global scalar conclusion of
Section5 applies to ANY positive history, not just an anti-periodic
word or a symmetry-constrained start.

For an arbitrary positive original matrix with these ratio classes,
the deterministic cumulative seeds Q0=1/v_initial,Q1=1 derive its
SAME exact positive scalar history after the established finite
prefix. Apply Section5, then the already formal single-history
[original limit transfer](../../../lean/2xn/one_sided_orbit_convergence/OriginalOneSided.lean).
It gives convergence of the SAME actual matrix sequence to positive
row/column scalings with BOTH prescribed equal-total marginals.
The limit entries are c_j*k_j*x_star/(1+k_j*x_star) in row0 and
c_j/(1+k_j*x_star) in row1. Grouping or column gauges have not changed
the prescribed original input or auxiliary start.

## 7. Scope and verification obligations

This is an actual universal-in-start convergence theorem on the
arc-minimum-aligned three-class family, with arbitrary contrast and
a nontrivial reciprocal three-class subfamily. It includes repeated
physical columns after exact grouping and arbitrary positive common
marginal totals. It does not settle all positive2x3, all positive2xn,
three independent rows, arbitrary mx3, or every reciprocal-symmetric
measure with more than three ratio classes.

All ingredients above have complete analytic arguments. Independent
full source reviews, exact implementation controls and a complete
specialized Lean binding with SAME-original clients must be recorded
separately before machine-checked promotion or use in a production
query. The existing anti-period-eight search input is unchanged while
those gates are completed. No individual period classification is
used to obtain the theorem. The user's README restriction still
reserves a new entry for FULL unrestricted2xn convergence.
