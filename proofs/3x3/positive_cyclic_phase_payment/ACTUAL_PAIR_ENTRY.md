# A finite positive-core test built from the actual pair itself

Agent4, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
This removes an externally supplied complete reference collision and
its entry-matching premise from the finite positive PATH-core result.
The base comparison is constructed from the ACTUAL current pair.
Its overlap requirement is one explicitly bounded deterministic
prediction from that same pair. This is a finite contact work test,
not another terminal basin, global itinerary or all-start entry claim.
All earlier frozen bytes are unchanged; no computation is performed.

## 1. Explicit actual pair data supply an honest PATH reference

Let K0=[[1,1,0],[0,1,1],[0,0,1]]. Fix

    log3<G<GammaBar=log3+(1/3)*log(25/16).

Take ANY actual positive pair (Qprev,Qcur) of a fixed positive kernel
Kdelta=K0+delta B, with 0<=Bij<=bmax, bmax>0, and positive B at
the four zeros of K0. The uniform targets are the SAME at both
projections. At this pair define

    R=(r,h,k)=Qcur/Qprev,
    u=Qcur1/Qcur0, V=Qcur2/Qcur1, v=V*(1-u),
    qcur=Qcur2/Qcur0, qprev=Qprev2/Qprev0,
    Fpair=log[r+h/(1-u)+k/(1-v)]-meanlogR.

Require only the finite actual inequalities

    u<1, v<1, Fpair<=G.                            (1)

They make the displayed denominators positive; u,v are positive
because Qcur is positive and u<1. Weighted AM-GM gives

    (1-u)*(1-v)>=eta0=27exp(-3G)>16/25,
    u,v<=c=1-eta0<9/25,
    max Rj/min Rj<4.                              (2)

The velocity bound uses the exact pair minimization of L at ratio4
and Fpair>=L. The full PATH image guard also follows, rather than
being supplied:

    g=1-2u-v+3uv>7/25.

If u>=1/3, g>=1-2u>7/25. If u<=1/3, then
g>=1-c+u*(3c-2)>=1/3. In particular v<1/2. The following positive
bare vector, in the actual common scale X=Qcur0, is explicit:

    b0=X*g/[(1-u)*(1-v)],
    b1=X*u*(1-2v)/[(1-u)*(1-v)],
    b2=X*u*v/[(1-u)*(1-v)].

Direct substitution in the literal PATH response gives S_K0(b)=Qcur.
If desired, Qolder=Qprev^2/b realizes the pair after one actual base
projection. This is a constructed reference prefix, NOT an assertion
about the positive kernel's actual earlier row projection.

Start the reference K0 recurrence from EXACTLY this Qprev,Qcur.
The reviewed exact trace activation theorem now applies to its actual
current state: Gamma_0=Fpair<=G, so Gamma_j<=G at every future j.
All of(2) and the actual D=log(r/k) strict increase hold on that
derived reference future. No two-sided incoming limit was assumed.

## 2. Finite core exit, compactness and one finite overlap test

Choose 0<qstar<c^2/eta0 and epsilon with

    0<epsilon<min(qstar,1/120).

Require the actual observed inward crossing

    qprev<epsilon<=qcur.                            (3)

By(2), qcur<4epsilon and qprev>epsilon/4. Let the constructed
reference's time0 be Qcur and let T be its FIRST subsequent q<epsilon.
It will be proved finite, not assumed. While q>=epsilon, put

    ueps=2epsilon/(1+2epsilon),
    meps=log(1+ueps/4)>0.

Produced geometry gives u>ueps. At the initial state this was derived
in Section1; all later states are literal ordinary outputs. The
unchanged velocity ratio4 gives bare_Y/bare_X=u*h/r>ueps/4.
Hence D_(j+1)-D_j>meps at EVERY current core step, including the
initial one. Since |D|<log4 throughout, the first exit exists and

    1<=T<=N=1+ceil(2log4/meps).                     (4)

This argument uses no claim that Qprev was a produced PATH output.
The reference profiles through exit have q>=epsilon/4, and u has
the corresponding lower bound. At the single initial previous
profile, its anchored coordinates are

    (1,u*r/h,qcur*r/k).

Their minimum is at least epsilon/8 and their maximum is less than2:
use(2),(3), u>ueps and u<=c<9/25. The other core profiles have still
stronger bounds. Thus ALL current and previous core profiles, after
anchoring coordinate0, have component ratio at most16/epsilon.
All reference bare inputs consequently have ratio at most

    M0=(16/epsilon)^3.                             (5)

Impose the following additional FINITE prediction test on that same
initial pair: in its internally constructed T<=N step reference,

    max_(0<=j<T) q_j>=qstar.                       (6)

Every value in(6) is a deterministic rational function of the given
pair and the literal K0 map; no independently chosen reference data,
trajectory at infinity or unknown process is part of this test.
It is not asserted that every actual pair satisfies(6).

Set ustar=2qstar/(1+2qstar), astar=ustar/(4+ustar),
kstar=2astar^2/9>0. At a step supplied by(6), bare_Y/bare_X>ustar/4,
so its alpha>=astar and binary relative entropy gives K>=kstar.
The exact reference trace therefore has

    Gamma_0-Gamma_T>=sum_core K>=kstar.             (7)

## 3. Closed positive-kernel work, without a matching reference assumption

Keep the SAME physical Kdelta pair as the actual initial pair; the
initial anchored error relative to the constructed reference is ZERO.
The independently derived physical comparison and tube constants
from a97a30b6 and 337d7e6b apply with the larger input ratio(5):

    r0=1/16, Cbias=24bmax*M0, SN=(6^N-1)/5,
    |Fpair(actual)-Gamma(reference)|<=7err,
    err_(j+1)<=6err_j+Cbias*delta.

Their proofs require only the displayed compact reference inputs,
u,v<9/25, and positive actual row/column denominators, all already
derived here. No actual perturbed pair is claimed PATH-produced.
Choose the explicit positive-kernel tolerance

    qtol=min(r0,kstar/28),
    0<delta<=qtol/(Cbias*SN).                       (8)

Induction from err0=0 gives err_j<=Cbias*delta*(6^j-1)/5<=qtol
for all0<=j<=T. This establishes the tube before every later use of
its same-input bound. Equation(7) and the equal initial functionals
then yield Fpair(actual0)-Fpair(actualT)>=3kstar/4.

At BOTH actual endpoints the same tube gives U,v<1/2,V<3/4,
maxR/minR<6 and q<=5epsilon. Use the explicit current-input PATH
wall selector from 337d7e6b at each endpoint. Its functions E_J are
well-defined on these OWN actual pairs, without a wall-generated
predecessor. The pure static matching costs at most432sqrt(epsilon)
at either endpoint. Therefore the further exact cutoff

    epsilon<(kstar/3456)^2                         (9)

gives the TRUE net positive-kernel finite block loss

    E_J0(actual pair0)-E_JT(actual pairT)>=kstar/2>0. (10)

This pays the constructed core and BOTH interface changes. All tests
(1),(3),(6),(8),(9) concern the actual initial pair, fixed coefficients
and a derived finite rational prediction; no separate asymptotic
reference collision or approximate entry field is needed.

## 4. Honest scope for the original positive cyclic problem

The original chiral circulant coordinate binding 3d775ec7 applies with
delta=max(t^3,s/t^2) and bmax=1. The actual original canonical pair is
transformed honestly, its raw velocities remain unchanged and its
literal row/column output matrices are identical in the two gauges.
Thus(10) is an actual finite contact test for those original data
whenever their actual pair meets the stated explicit conditions.

No proof is supplied that every positive cyclic history reaches the
sublevel(1), an inward crossing(3), or the overlap branch(6). Long
quiet phases, other contacts and their global matching still need
payment. Larger incoming amplitudes remain unproved as well. This
is not an all-start convergence, periodic orbit, parameter-search or
new terminal theorem. Every earlier reference/entry version remains
valid and unchanged. No solver, symbolic/numerical arithmetic, code,
compiler, experiment or frozen-source/report/README edit was used.
