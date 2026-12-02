# An exact positive-kernel kinetic payment at every sufficiently fast step

Agent2, 2026-11-17 UTC. Complete proof BEFORE use. This is an actual
strictly positive finite-kernel inequality, not a boundary-model
approximation. It uses the produced-state posterior bound612c440a.
It supplies no global one-step Lyapunov claim: slow/contact steps
can still inject this storage. No numerical or symbolic control,
trajectory, interval evaluation, solver or compiler is used.

## 1. Actual multiplicative velocity and the same endpoint storage

First take any positive3x3 kernel K with raw uniform targets
r=c=(1,1,1). All original common target scales C/3 cancel from the
column map. Let Q0,Q1>0 be arbitrary and use the literal recurrence

    z_n=Q_n^2/Q_(n-1), Q_(n+1)=S_K(z_n), n>=1.

Write R_j,n=Q_j,n/Q_j,n-1 and use the SAME symmetric projective
velocity storage as at the star/fork/wall endpoints:

    T_n=sum_j R_j,n, P_n=product_j R_j,n,
    J0_n=T_n/P_n^(1/3)>=3, L_n=log J0_n.

For n>=2, the CURRENT Q_n is an ordinary produced output. Its
posterior p_ij=Kij Q_j,n/(KQ_n)_i has RAW column marginal
p_j=sum_i p_ij in [3/7,15/7]. This bound concerns Q_n, not z_n.
Let M_n=max_j R_j,n. The exact harmonic response from the same
posterior is

    R_j,n+1=1/[sum_i p_ij/(sum_h p_ih R_h,n)]
               <=M_n/p_j<=(7/3)*M_n.

Consequently on EVERY such actual step, regardless of speed,
contrast, symmetry or rank,

    T_(n+1)<=7*M_n<=7*T_n.                         (1)

Neither the previous profile nor the extrapolated bare posterior
is replaced by a separately selected channel. The sole prefix
restriction n>=2 is the proved ordinary-output hypothesis.

## 2. The exact product gain pays the large bare force

At the ACTUAL extrapolated bare input z_n define

    pi_ij=Kij z_j,n/(Kz_n)_i,
    nu_j=sum_i pi_ij, sum_j nu_j=3,
    K_n=KL((1/3,1/3,1/3) || nu/3)
                        =-(1/3)*sum_j log nu_j>=0.

The exact response is S_K(z)_j=z_j/nu_j. Therefore

    R_j,n+1/R_j,n=1/nu_j,
    P_(n+1)/P_n=exp(3*K_n).                       (2)

This is the actual column entropy identity. Combining (1),(2)
proves the CLOSED finite-positive-kernel payment

    L_n-L_(n+1)
      =K_n-log(T_(n+1)/T_n)
      >=K_n-log7, n>=2.                           (3)

In particular K_n>=log7+eta, eta>0, gives actual storage decrease
at least eta. This applies even if a bare column marginal is
arbitrarily small and the corresponding log force is arbitrarily
large. No finite-epsilon comparison or accumulated approximation
error occurs in (3).

The same column window gives an optional sharper constant. For
a=3/7,b=15/7 and t in[a,b],

    1/t<=(a+b-t)/(a*b)

by (t-a)(t-b)<=0. Summing and using sum_j p_j=3 gives
sum_j1/p_j<=77/15. Thus T_(n+1)<=(77/15)M_n and log7 in (3)
may be replaced by log(77/15). The coarse7 is sufficient below.

## 3. Explicit force and vanishing-column consequences

Let v_n be the mean-zero projection of log R_n, so the actual
projective velocity change is

    v_(n+1)-v_n=-projection(log nu).

Its oscillation equals the oscillation F_n of log nu. Because
each nu_j<=3 and min_j log nu_j=max_j log nu_j-F_n,

    sum_j log nu_j<=3log3-F_n,
    K_n>=F_n/3-log3.

Therefore (3) gives the actual uniform bound

    L_n-L_(n+1)>=osc(v_(n+1)-v_n)/3-log21.          (4)

This is a force/velocity-CHANGE bound, not a bound by the incoming
velocity diameter. A fast free flight can have large incoming
speed and small force; it requires a different argument.

Similarly, if a=min_j nu_j, then the other two entries are <=3,
so K_n>=-(log a)/3-(2/3)log3. Hence

    min_j nu_j<=exp(-3eta)/3087
          =>L_n-L_(n+1)>=eta, eta>0.              (5)

In particular any family of actual produced steps with a vanishing
bare column has a kinetic loss tending to positive infinity. This
assertion is independent of whether K tends to the identity. It
does not identify the extrapolated posterior with the bounded
CURRENT posterior used in (1).

## 4. General targets and an exact finite-block ledger

The same argument has an all-shape weighted version. Let K be
positive finite m by n, with positive targets r,c of common total R.
Let cbar_j=c_j/R and rmin,cmin be their positive minima. At every
produced current profile, the general projection bound gives

    p_j>=kappa*c_j, kappa=rmin/R,
    Rnext_j<=M*c_j/p_j<=M/kappa.

Define Tc=sum_j cbar_j R_j and

    Lc=log Tc-sum_j cbar_j log R_j>=0.

Since Tc>=cmin*M/R, its next value is at most Tc*Ctarget, where
Ctarget=R^2/(rmin*cmin). The actual weighted product gain is
sum_j cbar_j log(Rnext_j/R_j)=KL(c/R || nu/R). Thus

    Lc_current-Lc_next
           >=KL(c/R || nu/R)-log Ctarget.          (6)

All quantities use the same actual row/column masses and parameter.
This version is deliberately conservative; (3) uses the stronger
square-uniform3 produced-state window. It supplies a fast-step
inequality even for rectangular shapes or unequal targets, not a
universal convergence theorem in those shapes.

For any finite block in the uniform3 case let F be the indices
where K_n>log7. Telescoping (3), and charging possible increases
at the remaining indices explicitly, gives

    sum_(n in F)(K_n-log7)
       <=L_start-log3
           +sum_(n notin F)(L_(n+1)-L_n)_+.       (7)

Indeed the sum of all signed decreases is L_start-L_end and
L_end>=log3; each nonfast signed increase is bounded by its
positive part. This ledger never assumes that nonfast steps
have a nonnegative loss.

## 5. Relation to the remaining whole-history obligation

Vanishing-column fast steps now have an exact positive-kernel
payment in the same J0 as the complete corner endpoint laws.
Quiet-flight impulse bounds can control changes of L, since
L(v)=log(sum_j exp v_j)-(sum_j v_j)/3 has globally bounded
gradient: writing p=softmax(v), its gradient is p-(1/3)1 and
its squared Euclidean norm is sum_j p_j^2-1/3<=2/3. Integration
along a segment gives |L(v)-L(w)|<=||v-w||_2. Thus finite corner
comparison and quiet-flight velocity error can be paid in this
same storage without first controlling quadratic energy.

The remaining task is to pay the nonfast contact/transition terms
in (7), prove actual coverage and matching of the relevant blocks,
and derive entry into the previously proved outgoing-slow tail.
A constant loss bound at every step cannot simply be summed
over an infinite history. No monotonicity of J0 on all produced
pairs, summability of all errors, full positive near-diagonal
theorem or unrestricted rank-three convergence follows from
(3)--(7) alone. No computation was performed.
