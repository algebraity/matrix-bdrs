# A vanishing uniform quiet-region error in the actual PATH work budget

Agent4, 2026-11-17 UTC. Complete derivation BEFORE use or computation.
This sharpens the quiet-region estimate in the now-reviewed coarse
PATH endpoint proof. Its frozen bytes remain unchanged. The new
allowance tends to zero uniformly with the actual endpoint-position
cutoff, independently of interval length and velocity amplitude.
No positive-wrap continuation or full bounded-gap sign is asserted.

## 1. Same actual variables, with a variable quiet cutoff

Use the literal nonnegative PATH and all exact notation of the
coarse endpoint proof. In particular

    q_n=Q_n,2/Q_n,0, D_n=log(r_n/k_n),
    f_n=D_(n+1)-D_n=log(nu2/nu0)>0,
    b_n=bare_n,2/bare_n,0=q_(n+1)*exp(f_n),
    eta_n=sqrt(b_n), K_n=-(sum_j lognu_j)/3.

Keep the FIXED cutoffs

    K0=2log28, a0=1/(9*28^6), q0=a0^3/48,
    F0=log(3/a0), A0=exp(F0/2)=sqrt(3/a0).

Let 0<epsilon<=q0. First consider ANY FINITE interval of actual produced states,
with every q_n<=epsilon there, and only transitions whose CURRENT
and NEXT states belong to that interval. At every NONFAST step
K_n<=K0, the exact marginal floor nu_j>=a0 gives

    b_n<=3epsilon/a0, eta_n<=A0*sqrt(epsilon)<=a0/4.

Consequently the SAME retained-wall selection and all produced
domains from the complete proof apply. In particular

    0<f_n<=F0,
    eta_n<=A0*sqrt(q_(n+1)),
    f_n>=eta_n/4.                                (1)

The last inequality was proved from the literal two posterior
edges and b_n=eta_n^2<=1; it is not a claim about an independent
probability triple. At fast steps choose identity and assign no
eta allowance.

## 2. Refine the monotone-gap partition instead of paying its overshoot

Put h=epsilon^(1/4), so 0<h<1. Split all nonfast transitions
into the incoming set D_(n+1)<=-h, the outgoing set D_n>=h,
the middle set -h<=D_n<=h, and the possible single remaining
transition D_n<-h<D_(n+1). Overcounting a boundary is harmless.

On the incoming set successive q_(n+1) increase by at least exp(h),
and on the outgoing set they decrease by at least that factor.
Monotonicity of D prevents a second visit to either set. Using(1),
the total eta on these two sets is at most

    2*A0*sqrt(epsilon)/(1-exp(-h/2)).

For the middle set, single out its LAST nonfast transition. All
earlier nonfast increments have total f at most2h: even after
including the intervening fast positive increments, D has not
yet exceeded that last current value, which is at most h. Thus
their total eta is at most8h by(1). Charge the last transition
by eta<=A0*sqrt(epsilon), rather than by its possibly much larger
f overshoot. The remaining bridge transition is unique because D
increases, and costs at most another A0*sqrt(epsilon).

Hence on the ENTIRE union of such actual quiet transitions,

    sum_nonfast eta_n
      <= 2*A0*sqrt(epsilon)/(1-exp(-h/2))
                                  +8h+2*A0*sqrt(epsilon).

For 0<h<=1, 1-exp(-h/2)>=h/4. For example
exp(-x)<=1/(1+x)<=1-x/2 for 0<=x<=1, applied at x=h/2,
proves this elementary bound. Since sqrt(epsilon)<=epsilon^(1/4),

    sum_nonfast eta_n <= (10*A0+8)*epsilon^(1/4).  (2)

Every estimate is uniform over skipped fast indices, finite unions
of quiet intervals and arbitrary incoming velocities. Infinite
intervals or unions follow by increasing finite truncations, since
every summed term is nonnegative and the bound is independent of
the truncation. No last index of an infinite set is assumed. No
numerical precision or evaluated cutoff is used.

## 3. Actual finite and complete-collision work consequences

Retain the SAME current-bare storage Gamma_n=L_n+I_Gn of the
coarse proof. The exact actual guarded wall/switch/fast reserve
law gives

    Gamma_n-Gamma_(n+1)>=K_n/2-e_n,
    e_n=100eta_n/a0+32b_n                     (nonfast),
    e_n=0                                    (fast).

Since b_n=eta_n^2<=eta_n, (2) proves the uniform VANISHING allowance

    sum e_n <= Cweak*epsilon^(1/4),
    Cweak=(100/a0+32)*(10*sqrt(3/a0)+8).          (3)

For a finite quiet-state interval [m,M], choose identity at its
last state, exactly as in the reviewed endpoint proof. This is
a deletion-only support switch and charges no new tree-generated
predecessor. Summing the actual law yields

    L_M <= L_m+I_Gm
                    -(1/2)*sum_(n=m)^(M-1) K_n
                    +Cweak*epsilon^(1/4).          (4)

If both actual starting wall position ratios are at most delta<=1/2,
then I_Gm<=delta/(1-delta)<=2delta. Indeed for its selected wall,
the interaction coefficient Rh*u/[T*(1-u)] is at most u/(1-u),
and log(1+x)<=x. Fast identity selection has zero interaction.

Now consider one ACTUAL two-sided complete PATH collision having
strictly positive finite incoming and outgoing raw-velocity limits, both separate
wall position ratios tending to zero at the two ends, and

    sup_(n in Z) q_n <= epsilon <=q0.

Apply(4) on expanding finite intervals. The incoming interaction
vanishes; the positive entropy partial sums increase. Therefore

    L_in-L_out >= (1/2)*sum_(n in Z) K_n
                                    -Cweak*epsilon^(1/4).       (5)

This also proves finiteness of that whole entropy sum from the
displayed finite endpoint limits. The constant in(5) is independent
of collision length, incoming amplitude, impact phase and the
number of selected-wall switches. It is an almost-monotone full
endpoint statement for genuinely separated PATH contacts, not just
an orbit-dependent summable allowance.

The error can be made arbitrarily small by making the actual
endpoint position q uniformly small. A positive entropy floor at
a prescribed incoming gap would still need a separate proved
argument before(5) could be promoted to strict loss for that gap.
Coupled collisions with a non-small q maximum, and positive cyclic
coverage/approximation/phase transport, remain open. There is no
new pointwise energy test, period query, numerical evaluation,
symbolic coefficient run, compiler or change to any frozen packet.
