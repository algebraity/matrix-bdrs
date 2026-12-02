# Every nonconvergent actual history has bounded quiet flights

Agent4, 2026-11-17 UTC. Complete whole-history derivation BEFORE use.
This uses the contrast-independent actual quiet-entry proof465e to
control the duration of quiet phases in the ORIGINAL positive system.
No boundary reference, force-at-an-independent-input substitution,
output inverse, future velocity bound or extra local basin is used.
It does not pay the work at the active states whose visits it forces.
All existing frozen sources are unchanged; no computation is performed.

## 1. Actual produced profiles and one explicit model-dependent bound

Let K be ANY strictly positive3-by-3 kernel with both uniform targets
C/3, C>0. Apply a positive row gauge if needed to set Kii=1; this
leaves the column response and every row-projected original matrix unchanged
after the corresponding row-factor cancellation. Work with the SAME
ordinary response and actual cumulative profiles

    S(z)=1/[K^T(1/(Kz))],
    Q_(n+1)=S(Q_n^2/Q_(n-1)), n>=1,
    u_n=Pi log Q_n, v_n=u_n-u_(n-1).

The initial profiles are arbitrary positive. Every n>=2 is an actual
ordinary output. Define the finite kernel constants

    kappa=max_(i,j,k) Kik/Kij>=1,
    B=log kappa>=0, R=1+sqrt3*B.

The literal output-ratio formula, with its own positive row factors,
gives for EVERY ordinary output

    min_i Kik/Kij<=Qj/Qk<=max_i Kik/Kij.

Hence osc(log Q)<=B and ||Pi log Q||_2<=sqrt3*B<R. This is a
genuine bound on every produced profile, independent of the initial
auxiliary and the duration of a history. It uses positivity of this
FIXED K. No claim of uniformity as one entry tends to zero is made.

Retain the SAME target-only threshold of465e and put

    tau=1/10368,
    N=1+ceil(1024R),
    epsilon_flight=min(1/12,tau/4,1/(12288N))>0.   (1)

The letter N here is a TIME horizon; the matrix has exactly3 columns.
All constants are finite expressions, not evaluated parameter tests.

## 2. Current quiet positions bound their TRUE prior accelerations

Call a produced state j quiet when EVERY CURRENT row satisfies

    sum_(h!=i) Kih*Q_(j,h)/Q_(j,i)<=epsilon_flight. (2)

Let z be the actual preceding bare input that produced this Q_j.
The exact current-output theta argument in465e, with the SAME z,
proves that every row's bare odds satisfy

    sum_(h!=i) Kih*z_h/z_i<=2epsilon_flight.      (3)

For clarity this step uses theta_i=Q_i/(Kz)_i, not an inverse of K.
The current column equations imply1-2epsilon<=theta_i<=1. Solving
only the literal row equation gives

    Q_i*(1-3epsilon)/(1-2epsilon)
             <=z_i<=Q_i/(1-2epsilon),
    bare row odds<=epsilon/(1-3epsilon)<=2epsilon,

where epsilon=epsilon_flight<=1/12. Thus all denominator and sign
guards hold. No extrapolated bare input is declared quiet merely
because another independent profile is quiet.

At THIS SAME actual bare let pi_ih=Kih*z_h/(Kz)_i be its probability
rows and let nu_h=sum_i pi_ih be its RAW column marginal, total3.
The total nonself row mass is at most6epsilon by(3). It follows that

    |nu_h-1|<=6epsilon<=1/2,
    |log nu_h|<=12epsilon,
    ||Pi log nu||_2<=12sqrt3*epsilon<24epsilon.   (4)

The actual acceleration producing Q_j is exactly

    v_j-v_(j-1)=-Pi log nu.                     (5)

Thus a CURRENT quiet output bounds its OWN true preceding acceleration,
with honest indices. It is not a bound on the force at the yet-unused
future bare input of Q_j. Consecutive current tests will supply the
consecutive past forces needed below.

## 3. An entirely quiet actual block necessarily converges

Suppose for some honest e>=3 EVERY current state

    j=e,e+1,...,e+N

is quiet in the sense(2). All of them are actual produced outputs.
By(4),(5), every acceleration at j=e+1,...,e+N has norm at most
24epsilon. The exact finite identity

    (u_(e+N)-u_e)/N=(1/N)*sum_(j=e+1)^(e+N) v_j

and telescoping velocity differences imply

    ||v_(e+N)-(u_(e+N)-u_e)/N||
       <=(1/N)*sum_(j=e+1)^(e+N)
                         sum_(k=j+1)^(e+N)||v_k-v_(k-1)||
       <=24N*epsilon.

Both endpoint positions have norm at mostR. Therefore(1) gives

    ||v_(e+N)||<=2R/N+24N*epsilon
                      <=1/512+1/512=1/256.      (6)

The endpoint is itself quiet, with epsilon<=tau/4 and epsilon<=1/6.
Moreover(1/256)^2<3tau, since3456<65536. All actual current tests
of465e therefore hold at the ONE honest time e+N. That theorem
derives energy entry, future invariance, force-square summability
and convergence of the SAME original matrix with positive factors
and BOTH prescribed marginals at their ORIGINAL total C.

No future continuation of(2) is imposed. The block alone proves its
endpoint entry. Neither the initial velocity nor a supplied slow tail
has been assumed; the small final velocity in(6) was derived from
the actual bounded positions and the actual past accelerations.

Consequently any genuinely NONCONVERGENT actual history must have
at least ONE nonquiet state in EVERY block of N+1 consecutive honest
states. In particular its nonquiet-state lower density is at least
1/(N+1), by partitioning a tail into disjoint such blocks. This is a
global actual coverage constraint on quiet phases, not just a finite
comparison with a boundary orbit.

For a positive circulant0<s<=t<=1, the coarse all-input bound is
B=log(1/s). It is not replaced here by log(1/t). The exact similarity
gauge to PATH coordinates preserves EACH row odds and all centered
velocities, so(2),(6) retain their actual original meaning there.

The forced nonquiet visits may be walls, coupled contacts or other
active configurations. Their complete itinerary, contact work and
interfaces are NOT paid by this duration theorem. In particular no
positive-density active-visit statement alone proves convergence.
Unrestricted positive3x3/3xn/mx3 convergence and the positive cyclic
assembly remain open. No new trajectory, solver, CAS/numerical or
interval program, compiler, family publication or frozen/README edit
is used.
