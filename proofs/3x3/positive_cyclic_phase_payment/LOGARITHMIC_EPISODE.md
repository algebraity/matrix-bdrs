# A logarithmic PATH episode: exit or an actual quiet-slow state

Agent4, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
The earlier four positive-core papers remain unchanged. This removes
the inverse-power horizon from their small-cutoff comparison whenever
one stops additionally at a quiet-slow state. That stopping condition
is an explicit pair test, NOT a claimed terminal basin for a different
positive kernel. The point is a finite contact/flight dichotomy with
polynomially compatible perturbation tolerances, not a new radius or
an all-history cyclic convergence claim. No computation is performed.

## 1. The same actual pair and the one constructed reference

Use the exact notation and hypotheses of038ce258. Thus

    K0=[[1,1,0],[0,1,1],[0,0,1]],
    Kdelta=K0+delta B, 0<=Bij<=bmax, bmax>0,
    B is positive at the four zero entries of K0,
    log3<G<GammaBar=log3+log(25/16)/3.

At the GIVEN positive-kernel pair write R=Qcur/Qprev=(r,h,k),
u=Qcur1/Qcur0, V=Qcur2/Qcur1, v=V(1-u), q=Qcur2/Qcur0, and require

    u<1, v<1,
    F=log[r+h/(1-u)+k/(1-v)]-meanlogR<=G,
    qprev<epsilon<=q, 0<epsilon<1/120.             (1)

The complete algebra in038ce258 gives an explicit positive PATH bare
preimage of Qcur. Hence the PATH reference started from EXACTLY the
given Qprev,Qcur is honest after one constructed prefix. The initial
previous profile is NOT declared PATH-produced. Its trace activation
law derives, on the ENTIRE reference future,

    Gamma_j<=G, max Rj/min Rj<4,
    0<u_j,v_j<c<9/25,
    V_j=v_j/(1-u_j)<9/16<1,
    q_j<=qcap=c^2/(1-c)<1.                       (2)

Here c=1-27exp(-3G). All these are derived reference inequalities;
they are not imposed on unconstructed earlier actual states.

Put x_j=Pi log Q_j, vel_j=x_j-x_(j-1), and define

    D_j=log(r_j/k_j), a_j=log(h_j/r_j).

For the same PATH bare input let alpha=z1/(z0+z1), beta=z2/(z1+z2).
The literal recurrence gives

    D_(j+1)-D_j=log[(1+beta_j)/(1-alpha_j)]>0,
    log q_(j+1)-log q_j=-D_(j+1),
    log u_(j+1)-log u_j=a_(j+1),
    a_(j+1)-a_j=log(1-alpha_j)-log(1+alpha_j-beta_j). (3)

The SAME velocity-ratio bound in(2) implies, at every reference step,

    u_j/4<z1/z0<4u_j,
    V_j/4<z2/z1<4V_j.                            (4)

No first-step produced-previous-profile assumption is used in(4).

## 2. An explicit quiet-slow test and its finite episode horizon

Fix the following constants, independent of epsilon and the pair:

    h0=1/256, gamma=h0/2=1/512,
    d0=h0/4=1/1024, rho=2^(-21),
    A0=ceil(20log4/rho).

The quiet-slow test at a reference state is exactly

    u_j<=rho, V_j<=rho, ||vel_j||_2<=h0.          (5)

Let m be the FIRST nonnegative reference index at which either
q_m<epsilon or(5) holds. We prove existence and the closed horizon

    m<=H(epsilon)=1+ceil[2+2d0^(-1)log(1/epsilon)+A0
                   +(A0+1)(1+gamma^(-1)log(1/epsilon))]. (6)

This has the form H<=C0+C1*log(1/epsilon), for fixed finite constants.
The argument first bounds EVERY finite prefix before either event;
there is no assumption that a first event already exists.

Call a current index active when max(u_j,V_j)>rho. If u_j>rho,
(4) gives alpha_j>rho/(4+rho)>rho/5. If V_j>rho, it gives the
same lower bound for beta_j. Using -log(1-alpha)>=alpha and
log(1+beta)>=beta/2 for0<=beta<=1, every active index has

    D_(j+1)-D_j>rho/10.

Since -log4<D_j<log4 at ALL future states, any finite prefix has
at most A0 active indices. This bound is independent of its length.

By strict monotonicity of D, the indices with |D_j|<=d0 form one
interval. The remaining indices are an initial D<-d0 interval and
a final D>d0 interval, either possibly empty. On a prefix with
q>=epsilon, each such interval has at most

    1+d0^(-1)log(1/epsilon)

indices. Indeed consecutive negative-D states make log q increase
by more than d0, and consecutive positive-D states make it decrease
by more than d0, by(3). Throughout the prefix epsilon<=q<1.
The first index of each interval is counted separately. Thus the
TOTAL number of noncentral indices is at most the first two terms
inside the ceiling in(6).

Consider now a consecutive block of central, NONactive states before
either event. They are quiet, but(5) has not occurred, so
||vel_j||_2>h0. The uncentered log-velocity representative
(0,a_j,-D_j) projects to vel_j. If |a_j|<=gamma and |D_j|<=d0,
its norm squared is at most gamma^2+d0^2=5h0^2/16<h0^2.
Consequently

    |a_j|>gamma                                  (7)

at every state of this block. At a quiet current state, (4) gives
alpha,beta<=4rho, so each raw nu component lies in[1-4rho,1+4rho].
The elementary bound |log(1+t)|<=2|t| for |t|<=1/2 then implies

    |a_(j+1)-a_j|<=16rho<2gamma.                 (8)

Thus the sign in(7) cannot change between two consecutive states
of this same block. By(3), log u moves monotonically at rate at
least gamma per interior step. Since V<1 and q>=epsilon, every
such u lies in[epsilon,1]. The block therefore has at most

    1+gamma^(-1)log(1/epsilon)

states. Removing at most A0 active states from the ONE central
interval leaves at most A0+1 such blocks. Combining these bounds
proves that a prefix avoiding both events cannot contain more
states than the real expression in(6). An infinite avoiding prefix
is impossible. The extra ceiling and one in(6) ensure m<=H.

This proof does not call(5) an invariant set or infer convergence
from it. It derives the actual finite occurrence of exit OR(5).

## 3. Transfer of this shorter episode to the actual positive kernel

Through index m, BOTH current and previous reference profiles have,
after anchoring coordinate0, entries between epsilon/8 and2. At the
first index this is the explicit038ce258 estimate; later it follows
from(2). If the last event is an exit, q_m>epsilon/4 because a single
velocity ratio is less than4. At the initial previous profile the
same lower bound follows from(1),(2). Thus the SAME bare bound is

    M0=(16/epsilon)^3.

Choose any fixed qtol with

    0<qtol<=min(1/16,h0/16),
    Cbias=24bmax*M0, SH=(6^H-1)/5,
    0<delta<=qtol/(Cbias*SH).                    (9)

Start the actual and reference recurrences from the SAME given
pair. The initial anchored pair error is ZERO. The physical
same-input comparison in a97a30b6 gives, on its derived tube,

    err_(j+1)<=6err_j+Cbias*delta.

Induction supplies err_j<=Cbias*delta*(6^j-1)/5<=qtol through m.
This establishes the tube BEFORE applying each later same-input
estimate. No actual perturbed pair is declared PATH-produced.

If the reference exits, the actual endpoint satisfies q_actual<2epsilon.
If the reference satisfies(5), the actual endpoint satisfies

    u_actual,V_actual<=2rho,
    ||Pi log R_actual||_2<=2h0.                  (10)

Indeed each edge-log error is at most2qtol. The projected velocity
error is at most2sqrt2*qtol<4qtol, since the two anchored profile
errors are each at mostqtol. These estimates prove(10) directly.
They do NOT transfer an unproved terminal/convergence theorem.

In the exit branch, if the SAME constructed prefix also reaches a
fixed qstar>epsilon, its positive kstar and both endpoint wall costs
from038ce258/337d apply unchanged, with H replacing the longer N.
Taking also qtol<=kstar/28 and epsilon<(kstar/3456)^2 yields the
same actual net contact payment at least kstar/2. There is no
externally selected reference or matching-entry premise.

## 4. Why the perturbation scale is now compatible with cyclic limits

For fixed p>0 set epsilon=L^(-p), for all sufficiently large L.
Equation(6) bounds H by C2+C3*log L with constants independent of L.
Therefore 6^H is bounded by a FIXED power of L times a fixed
constant, and M0=16^3*L^(3p). For fixed qtol,bmax, the denominator
Cbias*SH in(9) is bounded by a fixed power of L. Hence ANY
delta<=exp(-sigma L), sigma>0 fixed, satisfies(9) for ALL
sufficiently large L. This uses only elementary exponential versus
power growth: choose an integer exponent greater than that fixed
power and bound exp(sigma L) below by its one positive series term.

For the actual chiral binding3d775ec7, t=exp(-L) and
s<=t^(2+sigma) give delta=max(t^3,s/t^2)<=exp(-min(3,sigma)L),
uniformly over the remaining bounded B coefficients. This proves
compatibility of these finite episode tolerances with a cutoff
polynomial in L. It is NOT an all-start convergence theorem for
that parameter region. The earlier inverse-power horizon followed
by6^N did not provide this compatibility.

The actual pair must still meet(1); the quiet-slow outcome(10)
still needs a valid positive-model continuation; repeated episodes,
switches, arbitrary amplitudes and complete positive cyclic
coverage are not proved here. No numerical/CAS/solver/compiler,
new experiment, family publication, frozen source or README edit
is used. The unrestricted matrix goal remains open.
