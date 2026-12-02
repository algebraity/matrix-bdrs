# An actual switched-tree kinetic inequality at every near-diagonal step

Agent4, 2026-11-17 UTC. Complete analytic derivation before use or
computation. This proves a SAME-positive-kernel finite-history payment,
including a quantitative charge for changing the selected support.
The current-bare definition of the storage uses Root's simplification
of the initially proposed delayed-support reserve. No complete collision
itinerary or fixed-support temporal shadowing is assumed.

## 1. Literal actual dynamics and selection rule

Fix six positive coefficients a_ij, i!=j, and

    Kii=1, Kij=epsilon*a_ij, 0<epsilon<=1,
    amin=min a_ij, amax=max a_ij.

Targets are raw r=c=(1,1,1); any original common scale C/3 cancels
from the same column map. Let Q0,Q1>0 and, for n>=1, use

    z_n=Q_n^2/Q_n-1, Q_n+1=S_K(z_n),
    R_j,n=Q_j,n/Q_j,n-1,
    T_n=sum_j R_j,n, P_n=product_j R_j,n,
    L_n=log(T_n/P_n^(1/3))>=log3.

At a bare input z define actual row probabilities pi_ij=Kij*zj/(Kz)_i,
raw column masses nu_j=sum_i pi_ij, and

    Kbare=-(1/3)*sum_j log nu_j>=0.

Choose constants

    K0=2log28, a=1/(9*28^6),
    0<eta<=a/4, epsilon*amax^2/amin<eta^2.          (1)

A step is FAST if Kbare>K0. There set its selected graph G empty.
Otherwise retain exactly those nonself edges with pi_ij>=eta, and
retain every diagonal in the reference matrix KG. Opposite active
edges are impossible by their epsilon^2 cycle product. A two-edge
path i->j->k would imply pi_ij<=epsilon*amax^2/(eta*amin)<eta,
by comparing pi_ik/pi_ij within row i. Thus every selected graph is
identity, wall, fork or star: exactly the thirteen possible supports.

At a nonfast step product nu>=exp(-3K0)=28^-6. The other two
coordinates are <=3, so EVERY nu_j>=a. Selection and the cutoff
depend only on the current pair and the SAME physical kernel.

## 2. Actual produced states satisfy all candidate interaction domains

For a directed edge e=l->h define its CURRENT position ratio

    u_e(Q)=epsilon*a_lh*Qh/Ql.                    (2)

It is also the ratio in that edge's fixed canonical column gauge.
The following finite coefficient conditions will be imposed for
every relabeling. All their coefficients are fixed positive numbers,
so they hold simultaneously for all sufficiently small epsilon.

STAR, with high2 and lows0,1: the fixed gauges give the actual matrix

    [[1,epsilon*b01,1],
     [epsilon*b10,1,1],
     [epsilon^2*c0,epsilon^2*c1,1]],
    b01=a01*a12/a02, b10=a10*a02/a12,
    c0=a20*a02, c1=a21*a12.

Require epsilon^2*c0<=1 and epsilon^2*c1<=1,
epsilon*c1<=b01, epsilon*c0<=b10, and

    max(epsilon*b01,epsilon*b10,epsilon^2*(c0+c1))<=1/12.

For EVERY positive bare input, its actual row masses satisfy
mH<=m0,m1 coefficientwise. Write w_i=1/m_i, so wH>=w0,w1.
For the produced output Qprime_j=1/Dj,

    sigma:=u_0H(Q)+u_1H(Q)=(D0+D1)/DH,
    DH=w0+w1+wH,
    D0+D1=(1+epsilon*b01)w0+(1+epsilon*b10)w1
                                  +epsilon^2*(c0+c1)wH.

Therefore sigma<=2/3+1/12=3/4. This holds at EVERY actual produced
state, not merely at outputs of a truncated star.

FORK, with low0 and highs1,2: the actual fixed-gauge matrix is

    [[1,1,1],
     [epsilon^2*c1,1,epsilon*b12],
     [epsilon^2*c2,epsilon*b21,1]],
    c1=a01*a10, c2=a02*a20,
    b12=a01*a12/a02, b21=a02*a21/a01.

Require epsilon^2*c_i<=1, epsilon*b12,epsilon*b21<=1, and

    epsilon^2*c1+epsilon*c2/b21<=1/4,
    epsilon*c1/b12+epsilon^2*c2<=1/4.

Then mi<=mL for both high rows, so wi>=wL. At the produced state,

    u_01=DL/D1,
    DL=wL+epsilon^2*c1*w1+epsilon^2*c2*w2,
    D1=wL+w1+epsilon*b21*w2.

The first quotient term is <=1/2, the next two are respectively
<=epsilon^2*c1 and<=epsilon*c2/b21. Thus u_01<=3/4; the other
edge has the analogous bound. No high/high input comparability is used.

WALL l->h, spectator s: direct fixed gauges give rows

    [1,epsilon*a_ls,1],
    [epsilon*a_sl,1,a_sh/a_lh],
    [epsilon^2*a_lh*a_hl,epsilon^2*a_lh*a_hs,1].

Require epsilon^2*a_lh*a_hl<=1,
epsilon*a_lh*a_hs<=a_ls, and

    epsilon^2*a_lh*a_hl+epsilon*a_sl*a_lh/a_sh<=1/4.

These give mh<=ml. With w=1/m, the produced u_lh=Dl/Dh is at most

    1/2+epsilon^2*a_lh*a_hl+epsilon*a_sl*a_lh/a_sh<=3/4.

The respective denominators are
Dl=wl+epsilon*a_sl*ws+epsilon^2*a_lh*a_hl*wh and
Dh=wl+wh+(a_sh/a_lh)*ws; use wh>=wl for the first1/2 term.
This last calculation is Root's direct wall observation.

Row gauges cancel in S and fixed column gauges conjugate it; they
do not change the target masses or multiplicative velocities. The
conditions above, for all finite labelings, imply that EVERY actual
Q_n,n>=2, belongs to ALL thirteen strong domains: star sigma<=3/4,
fork/wall u_e<=3/4, and unrestricted identity. No new tree is
assumed to have generated the previous state.

## 3. Guarded pair laws do not require a fabricated produced past

For any positive current/previous pair define R,T,P as above. For
each graph let

    A_star=T+Rh*sigma/(1-sigma), sigma=sum_(edges l->h)u_e<1,
    A_fork=T+sum_(edges l->h)Rh*u_e/(1-u_e), each u_e<1,
    A_wall=T+Rh*u_e/(1-u_e), u_e<1,
    A_identity=T.

These are positive functions on their DECLARED domains. Put

    I_G=log(A_G/T)>=0, E_G=log A_G-(sum_j log Rj)/3=L+I_G.

The following calculations use ONLY the NEXT literal tree update.
They need no assertion about a previous tree-generated profile.

For the star, its exact low velocities obey ri_plus=ri+Rh*u_i.
Writing p_i=zH/(zi+zH), its produced next values satisfy
sigma_plus=sum p/(1+sum p)<2/3 and
Rh_plus/(1-sigma_plus)=Rh. Direct substitution therefore gives

    A_star_plus-A_star=-Rh*sigma^2/(1-sigma).      (3)

For the fork, r_plus=r+sum hi*u_i and
hi_plus/(1-u_i,plus)=hi, with u_i,plus<1/2. Thus

    A_fork_plus-A_fork=-sum hi*u_i^2/(1-u_i).      (4)

The wall is the single-term case with an unchanged spectator;
identity has zero difference. In every case the next domain holds.
Set alpha_G=(A_G-A_G,plus)/A_G in[0,1). The actual reference-tree
product identity gives exactly

    E_G(pair)-E_G(tree_next_pair)
                  =K_G-log(1-alpha_G)>=K_G,      (5)

where K_G is the raw column KL for KG at this SAME bare input.
Reconstructing a quantity called high_previous is unnecessary.
The strong domains in Section2 give uniformly

    0<=I_G<=log4.                                (6)

If a pair has all specified u_e<=1/M, its initial interaction is
at most2/(M-2) for a star(M>2), or1/(M-1) for a fork/wall(M>1).
Thus a fixed-tree prefix starting there pays its total reference KL
up to this small starting cost, retaining its positive end interaction.
These bounds refer to the specified CURRENT ratios, not an unproved
identification with a different time's quiet bare posterior.

## 4. A same-past output error costs at most eight times its log error

Hold a previous profile fixed and vary the current anchored log
profile x in a strong domain. Write A_G=sum_j c_j(u)*exp(v_j),
v=x-y, where c_j>=1: the star's high coefficient is1/(1-sigma),
fork/wall high coefficients are1/(1-u_e), and all others are1.

The velocity derivative of E_G is a probability vector minus the
uniform vector. Pairing it with a log variation of maximum norm d
costs at most2d. The coefficient/position derivative costs at most
3 times the oscillation of that variation, hence at most6d:
for a star use sigma/(1-sigma)<=3, and for a fork/wall use
u/(1-u)<=3 and sum of the corresponding probability weights<=1.
Therefore the total change of E_G is at most8d.

This can be integrated along the full segment: the star domain
sum u_e<=3/4 is a convex log sublevel set, and the fork/wall bounds
are convex log half-spaces. Both actual produced outputs and
reference tree outputs lie in these domains. In particular if their
anchored log outputs at the SAME old pair differ by at most d,

    |E_G(actual_next_pair)-E_G(tree_next_pair)|<=8d.             (7)

There is no dependence on incoming velocity amplitude. Previous
profiles are identical here; a generic independent-pair error would
require its own additional velocity term.

## 5. The temporal new-edge bound comes from the physical projection

For any distinct l,s,h and ANY positive bare input z let Qplus=S_K(z).
Direct reciprocal column sums, without approximation, give

    u_lh(Qplus)=epsilon*a_lh*D_l(z)/D_h(z)
      <=pi_lh(z)/nu_h(z)
                +epsilon^2*a_lh*a_hl
                +epsilon*a_lh*a_sl/a_sh.          (8)

Indeed the l-row numerator epsilon*a_lh/(Kz)_l divided by D_h is
exactly pi_lh/nu_h. For the h-row remainder use D_h>=1/(Kz)_h;
for the s-row remainder use D_h>=epsilon*a_sh/(Kz)_s. Every term
is positive and accounted for.

Define one fixed positive coefficient bound

    Cedge=max_(distinct l,s,h)(a_lh*a_hl+a_lh*a_sl/a_sh).

When the current bare input is nonfast and its selected tree omits
e=l->h, pi_lh<eta and nu_h>=a. Equation(8), with epsilon<=1, proves

    u_e(Qplus)<=eta/a+epsilon*Cedge.              (9)

This is the needed TIME-directed statement at the NEXT actual state.
It does not replace either posterior by an independent channel.

## 6. Changing the support has an explicitly small positive charge

At one common pair, interaction I_G is monotone under deletion of
edges within a star/fork: its intersection with another graph is
identity, a shared wall, or the same whole graph. For a star this
follows from f(s)=s/(1-s) increasing; for a fork the correction is
the sum of its separate wall terms.

On the strong domains, f'(s)=1/(1-s)^2<=16. Holding velocities
fixed, adding edges changes I by at most16 times the sum of the
added u_e, since the relevant Rh/T weights are <=1 and log(1+t)
has derivative at most1. Compare both supports through their
intersection. If G is the current nonfast tree and H is ANY one
of the thirteen next supports, (9) therefore yields at Qplus

    [I_H-I_G]_+<=32*(eta/a+epsilon*Cedge).        (10)

If H is identity the charge is zero. All quantities in(10) are
defined at the SAME actual produced pair by Section2. There is no
simultaneous-produced-past assumption or uncharged first update.

## 7. The actual moderate-step inequality

At a nonfast bare input, at most2eta posterior mass is discarded
per row or column. Renormalizing retained rows gives

    nu_j-2eta<=nuG_j<=nu_j/(1-2eta).

Since nu_j>=a and eta<=a/4, the SAME actual outputs obey
|log S_KG(z)_j-log S_K(z)_j|<=4eta/a, and their anchored difference
is at most8eta/a. The same inequalities imply

    |K_G-Kbare|<=4eta/a.

Combine this output error with(5),(7), using d=8eta/a. The old pair
is identical and is in the candidate domain by Section2, so

    E_G(actual_pair)-E_G(actual_next_pair)
                                      >=Kbare-68eta/a.         (11)

This is an ACTUAL one-step bound. It neither shadows a long reference
history nor requires the selected support to stay fixed next time.

## 8. A current-bare storage handles fast steps without a delayed reserve

Let G_n be selected from the CURRENT bare input as in Section1 and
define a genuine projective pair quantity along the actual history

    Gamma_n=L_n+I_Gn(Q_n,R_n), n>=2.

It is at least log3. Common rescalings of the current and previous
profiles do not change the selection, L or I. The selection may be
discontinuous; no continuity of Gamma is used in the finite telescope.

At a nonfast n, use(11) for G_n and(10) at the NEXT actual state to
change to G_n+1. It gives

    Gamma_n-Gamma_n+1
                   >=K_n-100eta/a-32epsilon*Cedge.              (12)

This also holds if the next step is fast: its graph is identity,
so the switch only deletes interaction.

At a FAST n, G_n is identity and Gamma_n=L_n. The exact positive-
kernel fast-step law, valid at every produced current n>=2, gives
L_n-L_n+1>=K_n-log7. The next interaction is at most log4 by(6).
Therefore

    Gamma_n-Gamma_n+1>=K_n-log28>=K_n/2.          (13)

Using a CURRENT-bare selected support is essential to this clean
indexing. The moderate step pays the following support addition;
a fast step directly pays any bounded following interaction.

## 9. Closed actual finite-history budget and compatible parameters

Put error=100eta/a+32epsilon*Cedge. Equations(12),(13) prove for EVERY
actual step n>=2 under the displayed coefficient conditions

    Gamma_n-Gamma_n+1>=K_n/2-error.               (14)

Consequently, for every finite block of m steps beginning at n>=2,

    (1/2)*sum_(t=n)^(n+m-1)K_t
             <=Gamma_n-log3+m*error.             (15)

All matrices, posteriors and target masses here belong to ONE fixed
strictly positive physical kernel. No missing graph-switch sum is
hidden in(15). Its coefficient Cedge and floor a are fixed positive
constants, independent of positions, velocities and time.

For epsilon=exp(-L), eta=exp(-L^(9/10)), every finite coefficient
condition and(1) holds for sufficiently large L. The error then
decays faster than any inverse power of L. This is a qualitative
parameter statement with explicit inequalities, not a computed
epsilon threshold or a numerical experiment.

## 10. Exact scope and the remaining entry argument

The error in(14) is a FIXED positive per-step allowance. It must not
be discarded when summing an infinite history. A convergence proof
still needs an actual finite-block force detection outside an
invariant attracting terminal set, with its accumulated allowance
strictly below that detected payment. Such a completion may use the
separate actual global W storage and terminal-sublevel argument;
it is not assumed or proved by(14) alone.

The theorem here is the actual all-step/finite-history inequality,
including uniformly derived produced domains, the guarded NEXT-step
tree identities, physical edge memory and small switch charge.
No original uniform-near-diagonal convergence theorem or unrestricted
rank-three result is promoted by this paper. All old frozen source,
interval and Lean packages remain unchanged. No arithmetic control,
trajectory, interval evaluation, compiler or solver was executed.
