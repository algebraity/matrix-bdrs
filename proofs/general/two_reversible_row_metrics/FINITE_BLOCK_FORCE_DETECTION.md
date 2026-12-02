# Finite-block force detection and a closing criterion for actual switched work

Agent2, 2026-11-17 UTC. Complete derivation BEFORE use. Sections1--4
prove an actual finite-block detection theorem for the SAME positive
near-diagonal map. Sections5--6 give a conditional closing implication
from a precisely stated switched-work inequality. That inequality's
separate complete proof and peer gates are REQUIRED; it is not imported
from a proposed mailbox formula. No code or computation is used.

## 1. Fixed physical family, terminal energy and finite constants

Fix six positive a_ij and Kii=1,Kij=epsilon*a_ij, i!=j, with uniform
original targets at arbitrary common total. Put

    L=log(1/epsilon)>0,
    A=max_(i!=j)|log a_ij|,
    B=L+2A>0, Rpos=sqrt3*B,
    tauE=1/65536.

Assume epsilon is in the qualitative global-curvature range of
GLOBAL_NEAR_DIAGONAL_CURVATURE, so the SAME physical V/W obey
0<HessV<=7/8 and V<=W<=8V. The terminal-sublevel proof gives

    E(x,v)=W(x)+||v||^2/2<=tauE
          =>forward invariance and actual whole-history convergence. (1)

For every produced mean-zero profile x, the actual row-ratio
absorber proves osc x<=B and ||x||_2<=Rpos. Let

    N=ceil(2048*Rpos)+1,
    d=min(1/[4096*(N+1)],tauE/1536,1/16)>0,
    t=epsilon*amax, amax=max_(i!=j) a_ij.

Require the further explicit positive-kernel condition

    t<=tauE/1152.                                 (2)

N is a positive integer. All constants depend only on this fixed
kernel, not on the original auxiliary or the point on its history.
There is no requested numerical evaluation or effective curvature
epsilon threshold.

Use actual mean-zero cumulative logs x_n, velocities v_n=x_n-x_n-1,
bare inputs z_n=x_n+v_n and projected forces

    g_n=projection(log nu(z_n)),
    v_n+1=v_n-g_n, x_n+1=z_n-g_n.                 (3)

Here nu is the RAW column marginal of three probability rows, of
sum3. Every n>=3 has both source profiles produced; the full future
positions obey the stated absorber.

## 2. N uniformly small forces imply a small actual velocity

Fix n>=3 and suppose

    ||g_n+k||_2<=d for k=0,...,N-1.               (4)

Induction in(3) gives

    v_n+j=v_n-sum_(k=0)^(j-1) g_n+k,
    x_n+N-x_n=N*v_n-sum_(k=0)^(N-1)(N-k)*g_n+k.

Both endpoint positions have norm<=Rpos. The triangle inequality
therefore gives

    ||v_n||<=2Rpos/N+(N+1)d/2
             <=2Rpos/N+Nd,
    ||v_n+1||<=2Rpos/N+(N+1)d
              <=1/1024+1/4096=5/4096<1/256.      (5)

We used N>=2048Rpos and N>=1. This is a finite necessary estimate
on an actual bounded trajectory, not an assumed friction law.
It may infer an early velocity bound from an entire future block;
no causality or runtime first-hitting interpretation is intended.

## 3. One small force also puts that output at small physical potential

At the FIRST bare input z_n, let Eoff=sum_(i!=j)pi_ij be the actual
off-diagonal posterior mass. Since oscillation of log nu equals
oscillation of g_n, it is at most2d. The SAME-kernel three-node
cycle-cancellation estimate gives

    Eoff<=3[exp(2d)-1]+9t<=12d+9t.                (6)

The last elementary exponential bound holds for d<=1/16. It can
be proved from exp(u)<=1+2u on0<=u<=1/2. By the choices of d,t,

    Eoff<=tauE/64<1/2.

For row i, pi_ii>=1-Eoff, so its bare off/diagonal SUM Ri(z_n)
is at most its off probability mass divided by1-Eoff. Summing rows,

    sum_i Ri(z_n)<=Eoff/(1-Eoff)<=2Eoff.

The actual output is x_n+1=z_n-g_n. Every ratio Ri changes termwise
by a factor at most exp(2||g_n||)<=2. Hence

    V(x_n+1)<=sum_i Ri(x_n+1)<=4Eoff,
    W(x_n+1)<=8V(x_n+1)
                        <=384d+288t<=tauE/2.     (7)

Combine(5),(7): ||v_n+1||<=1/256 gives kinetic energy at most
1/[2*256^2]=tauE/2. Consequently

    E(x_n+1,v_n+1)<=tauE.                         (8)

Thus N consecutive small forces force entry into the actual invariant
terminal sublevel. No layer coverage, reference orbit, limit map or
long-time approximation is used in this detection theorem.

## 4. Every terminal-avoiding block has an explicit positive KL floor

Suppose an actual history never enters the terminal sublevel after
some n>=3. Equations(4)--(8) imply that EVERY N-step block has an
index k with ||g_k||>d. Since g_k has zero coordinate mean,

    osc(log nu_k)=osc g_k>=||g_k||/sqrt3>d/sqrt3.

For completeness the exact three-column entropy floor says: if
positive nu sums to3 and a log-ratio gap is at least c>0, then

    K(nu)=-(1/3)sum_j log nu_j
       >=(1/3)log[(exp c+2+exp(-c))/4].           (9)

Indeed for the selected pair with sum S, its product is at most
S^2/[exp c+2+exp(-c)]. Multiplication by3-S and
S^2(3-S)<=4 proves(9).

For0<c<=1, exp c+exp(-c)>=2+c^2. One direct proof differentiates
twice: the second derivative of the difference is nonnegative by
exp c+exp(-c)>=2, and both initial value and slope vanish. Also
log(1+u)>=u/2 on0<=u<=1. At c=d/sqrt3<1, (9) therefore gives

    K(nu_k)>=c^2/24=d^2/72.

All K are nonnegative. EVERY such terminal-avoiding block obeys

    sum_(k=n)^(n+N-1) K(nu_k)>=d^2/72.           (10)

This is uniform over all source histories at the fixed kernel. It
does not assume that one particular velocity component stays fast
or that a specified wall is eventually encountered.

## 5. A precise switched-work implication closes all histories

Here is the conditional algebraic closing statement. Suppose a
storage Gamma_n, defined on the ACTUAL tail, has a fixed finite
lower bound Gmin and satisfies for every n>=n0>=3

    Gamma_n-Gamma_n+1>=K(nu_n)/2-e,
    0<=e<=d^2/(288N).                             (11)

If the history avoided the terminal set forever, split its tail
into consecutive N-step blocks. Summing(11) and then(10), each
such block would decrease Gamma by at least

    d^2/144-N*e>=d^2/288>0.

After arbitrarily many blocks this contradicts Gamma>=Gmin. Thus
the history must enter the terminal set in finite time; (1) then
proves actual whole-history and SAME-original convergence. One
may bound the number of fully avoiding blocks by
288*(Gamma_n0-Gmin)/d^2 before the next block forces a contradiction.
No periodic/aperiodic alternative or period bound is required.

This is a proof of the implication(11), not a supplied energy-budget
premise in an already claimed physical convergence theorem. To use
it, the actual fixed-kernel Gamma and EVERY step of(11) must first
be derived independently, including all support switches and fast
steps. A bound on average force alone has not been substituted.

## 6. The proposed current-bare budget and compatible small parameters

The separate switch-work derivation under review uses

    L_n=log[(sum_j R_j,n)/(product_j R_j,n)^(1/3)],
    G_n=the current-bare posterior tree if K_n<=2log28,
        the identity support otherwise,
    Gamma_n=L_n+I_Gn(current actual pair).

Its stated intended bounds are0<=I_G<=log4 and

    Gamma_n-Gamma_n+1>=K_n/2-e,
    e=100eta/a+32epsilon*C_a,
    a=1/(9*28^6)>0, C_a a fixed finite coefficient constant.

These statements are listed to fix the EXACT current-bare/time-index
interface. They are NOT assumed proved by this paper, and root/A3/A4
full source-pinned mathematical gates on the complete switch-work
proof are required before replacing the conditional premise(11).

There is no asymptotic incompatibility if that derivation closes.
For fixed a_ij, take eta=exp(-L^(9/10)), epsilon=exp(-L).
Then N is of order L and d is of order1/L as L tends to infinity;
thus d^2/(288N) is bounded below by a positive constant times L^-3
for sufficiently large L. The stated e decays faster than L^-3,
and epsilon*amax satisfies(2). The active-tree condition
epsilon*amax^2/amin<eta^2 holds as well. All global-curvature and
produced-domain requirements, if separately proved for sufficiently
small epsilon, can be met simultaneously for fixed coefficients.

Once the physical switch inequality is actually proved and all new
gates close, Sections1--5 turn it into a genuine all-positive-start
near-diagonal convergence proof without a finite-period argument
or a supplied eventual-small-velocity premise. At this handoff that
switch proof remains a separate obligation. This paper supplies no
numerical epsilon radius, code, process or unrestricted rank-three
claim, and changes none of the frozen formal packages.
