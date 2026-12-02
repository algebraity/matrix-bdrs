# Coercive projective kinetic payment across an actual deep PATH excursion

Agent4, 2026-11-17 UTC. Complete derivation BEFORE use or computation.
This proves a finite BLOCK inequality, rather than a pointwise candidate
energy sign. The support is the SAME literal nonnegative directed PATH.
It is not yet complete-collision damping or a positive cyclic theorem.

## 1. Actual history and the block under consideration

Use K=[[1,1,0],[0,1,1],[0,0,1]], raw uniform targets one, and the
actual positive cumulative history Q_n=(X_n,Y_n,Z_n). Retain

    r_n=X_n/X_(n-1), h_n=Y_n/Y_(n-1), k_n=Z_n/Z_(n-1),
    U_n=Y_n/X_n, B_n=Y_n/Z_n, q_n=Z_n/X_n=U_n/B_n,
    D_n=log(r_n/k_n),
    L_n=log(r_n+h_n+k_n)-(logr_n+logh_n+logk_n)/3.

Assume one finite produced start l>=2 with r_l<=h_l<=k_l.
The earlier PATH papers and the complete bottleneck/post-cross
companions give the following actual facts:

    D_n strictly increases and has a finite first positive time N;
    r_n/h_n<6 for all n>=l;
    h_n/k_n<6 before N;
    D_N<log36<4;
    h_n/r_n<38 for all n>=N.                       (1)

The exact produced inequalities are U_n<1 and
B_n>2*(1-U_n). In particular

    U_n>2*q_n/(1+2*q_n).                          (2)

Take ANY finite deep visit e..t, e>=l, satisfying

    q_(e-1)<2, q_n>=2 for e<=n<=t, q_(t+1)<2.

Write E=t+1 for the exit time. Such a visit has D_e<0 and D_E>0.
It therefore includes the unique outer crossing. We prove the
amplitude-independent finite block inequality

    L_E <= (31/32)*L_e + 60.                      (3)

Thus L_e-L_E>=L_e/32-60. This is a coercive loss for large incoming
projective kinetic energy, with no bound on the visit's duration,
depth or incoming velocity amplitude. The threshold and allowance
in(3) are retained; no strict loss for every bounded incoming gap
is inferred.

## 2. Exact scalar acceleration and rational bounds in the deep cone

At a current time put

    a=bare_Y/bare_X=U_n^2/U_(n-1),
    b=bare_Z/bare_Y,
    alpha=a/(1+a), beta=b/(1+b).

The literal raw column marginal is

    nu=(1-alpha,1+alpha-beta,1+beta).

Therefore the actual outer log acceleration is exactly

    f_n:=D_(n+1)-D_n
        =log(1+a)+log(1+beta)>0.                 (4)

If q_n and q_(n-1) are both at least2, (2) gives
4/5<U_n,U_(n-1)<1, whence

    16/25<a<5/4,
    log(41/25)<f_n<log(9/2).

We use only the simpler rational bounds

    m=16/33 < f_n < M=5/3.                      (5)

For the lower bound log x>=2(x-1)/(x+1), strictly for x>1,
follows by differentiating their difference; insert x=41/25.
For the upper bound, the first four exponential terms give
exp(5/3)>1+5/3+25/18+125/162=391/81>9/2.
No logarithm or force value is numerically evaluated.

Crucially (5) applies at every current n=e+1,...,t. The first
entry step n=e is NOT assigned that bound: its predecessor may
lie outside the deep cone.

## 3. Penetration and exit speed from the actual scalar trajectory

Put v=-D_e>0, s=e+1 and depth y_n=log(q_n/2). Since
q_n/q_(n-1)=exp(-D_n),

    y_(n+1)=y_n-D_(n+1).

At entry, 0<=y_e<v. Monotonicity D_s>=D_e gives
y_s<=y_e+v<2v whenever s<=t. Let v_s=max(-D_s,0).
Then v_s<=v. If D_s>0, s is the first outer crossing and
D_s<4 by(1).

Until the first nonnegative D, (5) increases D by at least m
per step. Its total remaining inward displacement is bounded by

    sum_(j>=1) max(v_s-j*m,0) <= v_s^2/(2*m).

The inequality is the right-endpoint rectangle bound for the
decreasing function max(v_s-m*x,0) and its elementary integral.
Thus, if the crossing state lies in the visit, its depth is at most

    2v+v_s^2/(2m).                               (6)

The first positive D is less than4: either it is s and(1) applies,
or it is reached using one bounded force f<M from a nonpositive
previous D. If the exit is itself this first crossing, D_E<4 and
the estimates below are immediate.

Otherwise start the outgoing segment at the crossing state j,
where 0<D_j<4. On the subsequent positive-D steps inside the
visit, (5) gives

    D_(n+1)^2-D_n^2
       =2*D_(n+1)*f_n-f_n^2 <=2*M*D_(n+1).

The sum of D_(n+1) through the LAST state t is at most the
crossing depth, because y_t>=0. The final exit step is excluded
from that position sum and charged separately by f_t<M. Hence

    D_E <= sqrt[(55/16)*v_s^2+(20/3)*v+16]+5/3,  (7)

using M/m=55/16 and(6). If the visit has only one state, E=e+1
is the first positive-D crossing, so D_E<4 and(7) still holds
with v_s=0. No force estimate was used on the unqualified entry
step in this case.

## 4. The actual projective kinetic quantities pay for these speeds

Before the crossing h_e/k_e<6. Since r_e=k_e*exp(-v) and
r_e+h_e+k_e>=k_e, direct expansion gives

    L_e >= (v-log6)/3, so v<=3*L_e+log6.          (8)

If s<=t, q_s,q_e>=2 imply
4/5<h_s/r_s<5/4. When D_s<=0 the same expansion using
r_s=k_s*exp(-v_s) gives

    L_s >= [2*v_s-log(5/4)]/3.

For D_s>0 the resulting upper bound on v_s=0 holds trivially.
The universal ACTUAL produced-step bound from the closed PATH
proof is L_s<=L_e+log7. It follows from T_s<=7*T_e and the
literal nonnegative entropy/product gain; its finite-time extension
to this nonnegative support was proved there. Consequently

    v_s <= (3/2)*(L_e+log7)+(1/2)*log(5/4).        (9)

This is the only one-step comparison used at entry. In particular
we do not replace that step by a deep-cone response.

At exit E>=N, (1) implies h_E>=r_E/6 and h_E<38*r_E,
while k_E<r_E. Thus T_E<40*r_E and

    L_E <= D_E/3+log40+(log6)/3.                 (10)

Now sqrt(55/16)<15/8 and sqrt(x+y)<=sqrt x+sqrt y. Substitute
(8)--(9) into(7)--(10) to obtain

    L_E <= (15/16)*L_e
          +(1/3)*sqrt[20*L_e+(20/3)*log6+16]+C0,

    C0=(15/16)*log7+(5/16)*log(5/4)
                         +5/9+log40+(log6)/3 <9.

These coarse rational comparisons use log7<2,log6<2,
log(5/4)<1/4 and log40<4. They follow directly from log(1+x)<x
or positive exponential series. For example exp2>7+4/15 and
the first six terms of exp4 sum to643/15>40.

Also L_e>=log3>1 by AM--GM, so the remaining square-root term
is at most sqrt(50*L_e)/3. Completing one elementary square gives

    sqrt(50*L_e)/3 <= L_e/32+400/9.

Since 9+400/9<60, this proves(3). The single-state visit case
has L_E<4/3+log40+log6/3<9 and satisfies(3) directly.

## 5. Exact scope and the remaining assembly

Inequality(3) is a genuine finite, actual-history kinetic payment
across one potentially arbitrarily deep PATH excursion. It does
not merely bound a step error by a fixed positive allowance and
then discard its infinite sum. The entire block is paid once.
Both the incoming kinetic and outgoing kinetic are literal
projective velocity quantities, with all three coordinates and
their multiplicities retained.

This does NOT yet compare a complete incoming-quiet collision to
its outgoing-quiet endpoint. The portions outside the declared
deep visit, and bounded incoming kinetic energies for which the
allowance60 dominates, still require honest control. Nor has a
positive cyclic orbit been decomposed into these blocks or its
approximation/switch costs paid. No positive-wrap transfer,
convergence failure or new positive-kernel theorem is claimed.
All earlier frozen sources, existing endpoint obstructions and
actual global-family certifications remain unchanged. No code,
numerical arithmetic, symbolic program, solver or compiler was used.
