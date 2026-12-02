# An actual positive-kernel bound on a fast quiet flight

Agent4, 2026-11-17 UTC. Complete analytic derivation before use or
computation. Unlike the corner boundary estimates, Sections1--4 hold
for the SAME strictly positive near-diagonal kernel at every step.
They show that a fast quiet flight must meet a nonquiet input soon,
while accumulating a small total velocity impulse. They do not pay
the ensuing contacts or prove global convergence.

## 1. Literal family, produced absorber and physical force

Fix six positive coefficients a_ij and 0<epsilon<1. Let
K_ii=1, K_ij=epsilon*a_ij for i!=j, with equal uniform original
targets at any common positive total. Write

    L=log(1/epsilon)>0,
    A=max_(i!=j)|log a_ij|>=0, B=L+2A>0.

Every produced ordinary output Q=S_K(z) has

    |log Q_j-log Q_k|<=B for every j,k.             (1)

Indeed the positive quotient S(z)_j/S(z)_k is a weighted average
of the row ratios K_ik/K_ij, using weights K_ij/(Kz)_i. If i=j or
i=k their logs have magnitude at most L+A; for the remaining row
the magnitude is at most2A. All lie in[-B,B]. The common target
scale cancels. No near-diagonal convergence assertion is used.

For any positive cumulative pair history use mean-zero logs x_n and
v_n=x_n-x_n-1. The bare input is exp(z_n), z_n=2x_n-x_n-1. Its
actual row probabilities and RAW column marginal are

    pi_ij=K_ij*exp(z_j)/(K exp z)_i, nu_j=sum_i pi_ij.

The exact update gives

    v_n+1=v_n-P log nu(z_n),                       (2)

where P is Euclidean mean-zero projection. Both current and previous
states are produced for n>=3, so(1) holds throughout such a tail.

## 2. A quiet bare input has an explicit small physical force

For M>=4 call a step QUIET if ALL six literal off/diagonal ratios
at its BARE input satisfy

    K_ij*exp(z_j)/(K_ii*exp(z_i))<=1/M, i!=j.       (3)

Each row has two such ratios, hence pi_jj>=1-2/M. Each incoming
off-diagonal pi_ij is at most1/M. Consequently

    1-2/M<=nu_j<=1+2/M.

The elementary positive-log bounds give |log nu_j|<=4/M, and thus

    |log nu_j-log nu_k|<=8/M,
    ||P log nu||_2<=4sqrt3/M<=8/M.                 (4)

These are actual finite-epsilon probabilities. No boundary map,
small entry omission, independently selected channel or numerical
estimate is used. The bare input itself need not be produced.

## 3. A fast quiet block cannot last a long time

Fix h>0 and a tail index n>=3 with a coordinate pair satisfying

    |v_n,j-v_n,k|>=h.

Reverse j,k if necessary so its signed gap is at least h. Put

    N=ceil(8B/h), and require M>=max(4,16N/h).       (5)

Suppose the next N steps were all quiet. Set
D_t=x_n+t,j-x_n+t,k and u_t=D_t-D_t-1, so u_0>=h.
Equations(2),(4) imply by finite induction

    u_t>=h-8t/M>=h/2, 0<=t<=N.

Every D_t lies in[-B,B] by the produced absorber. But summing the
N positive velocity gaps gives

    D_N-D_0=sum_(t=1)^N u_t>=Nh/2>=4B,

contradicting D_N-D_0<=2B. Thus a nonquiet bare input occurs
strictly BEFORE N consecutive quiet updates can be completed.
This is a closed all-input flight-length bound, not a sampled
trajectory or an assumption that the flight eventually terminates.

For every quiet prefix of that flight, (4) also proves

    sum_quiet ||v_t+1-v_t||_2<=8N/M.               (6)

The chosen pair's velocity gap remains at least h/2 during all
these quiet updates under(5). Therefore the flight cannot remove
its own fast-gap premise through an unaccounted long accumulation
of tiny quiet forces. It ends by reaching a nonquiet input.

## 4. Relation to the exact contact threshold and small velocity regime

Failure of(3) at an edge i->j means exactly

    log Qbare_j-log Qbare_i
                >L-log M-log a_ij.               (7)

Equivalently the low/high input ratio in that edge's star scaling
is below M. This is an actual contact condition, not an assertion
that its OTHER coordinate is in the same star chart. Distinguishing
the possible wall/fork/star/fast transitions is still necessary.

If no coordinate velocity pair has gap h, the centered velocity
norm is at most sqrt3*h: every centered component lies between
the minimum and maximum. Thus any sufficiently late Euclidean
velocity norm greater than sqrt3*h supplies the premise of
Section3. For example h=1/(144sqrt3) is below the previously
proved outgoing-slow threshold after the elementary norm comparison.
No claim that velocities eventually enter that threshold follows
from the flight-length bound alone.

## 5. Compatible scales for the actual quiet and dense-contact bounds

This paragraph records a proved compatibility, not a missing layer
cover. For fixed h and fixed a_ij, let L tend to infinity and choose

    J=ceil(L^(3/4)), M=J^2, R=L^(9/10).

For all sufficiently large L, (5) holds: N is O(L), whereas M is
of order L^(3/2). The actual quiet impulse bound(6) is therefore
O(L^(-1/2)) and tends to zero. The exact boundary contact argument
separately bounds active indices by4J+2 and their quiet impulse
tails by O(1/J).

In the proved dense-star positive-epsilon comparison, enlarge the
bare-input chart cap to exp R. Its explicit denominator constant
Bstar(exp R) is at most C*exp R for a fixed coefficient-dependent
C. A consecutive dense-star active interval has length at most2J+1.
More generally, for any independently supplied dense-star reference
prefix of length T<=4J+2, the global six-Lipschitz amplification of
the actual map error is bounded by
a fixed multiple of

    6^(4J+2)*epsilon*exp R
       =exp(-L+L^(9/10)+O(L^(3/4))) ->0.           (8)

Thus the quiet-flight requirement and the already proved uniform
dense-star finite-prefix requirement can be met simultaneously;
their different horizons do not force incompatible epsilon scales.

Sparse contacts, label switches, fast extrapolated inputs outside
that chart, and the total number/interaction of successive contacts
remain open. Neither an infinite shadowing estimate nor a paid
whole-history collision assembly is supplied by(8). All velocity
and position errors must be retained. There is no new all-start
positive-kernel theorem, actual recurrent orbit, numerical run,
interval calculation, compiler execution or solver invocation.
