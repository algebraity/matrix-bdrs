# Uniform finite positive-kernel transfer of actual PATH core payment

Agent4, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
This uses the fully reviewed exact PATH trace sublevel. It proves
uniform compactness, a bounded duration and a positive work floor for
the genuinely overlapping core, and transfers that FINITE block loss
to the SAME actual recurrence of small positive perturbations. It does
not assume that an arbitrary positive cyclic trajectory reaches or
shadows these cores, and does not pay its long flights or switches.
All frozen sources remain unchanged; no computation or code is used.

## 1. Actual reference collisions and uniformly bounded core geometry

Let K0=[[1,1,0],[0,1,1],[0,0,1]], raw uniform targets one. Consider
the actual two-sided complete PATH collisions from the final strict
endpoint proof: both separate wall positions tend to zero at both
ends; raw velocity limits are strictly positive finite; incoming
velocities are strictly ordered. Fix a number G satisfying

    log3<G<GammaBar=log3+(1/3)*log(25/16), L_in<=G.

Retain Q_n=(X,Y,Z), R=(r,h,k), u=Y/X, v=(Z/Y)*(1-u),
q=Z/X=u*v/(1-u), and the exact trace

    A=r+h/(1-u)+k/(1-v), Gamma=log A-mean(logR).

The closed sublevel proof, taking earlier finite entries to the true
incoming end, gives Gamma_n<=L_in<=G at EVERY integer n. Weighted
AM-GM in the THREE positive trace terms yields

    exp(3Gamma)>=27/[(1-u)*(1-v)].

Put eta0=27*exp(-3G), c=1-eta0. Then

    eta0>16/25, 0<c<9/25,
    u<=c, v<=c, q<=c^2/eta0<81/400.              (1)

The same exact pair minimization at velocity ratio4 gives

    max_j Rj/min_j Rj<4,
    |D_n|<log4, D_n=log(r_n/k_n).                 (2)

These are consequences of the actual incoming sublevel, not supplied
future bounds. The actual D is strictly increasing and
q_n/q_(n-1)=exp(-D_n), so logq is strictly concave.

Fix 0<epsilon<c^2/eta0. If q never reaches epsilon, there is no core
to transfer. Otherwise the core states form ONE finite consecutive
interval e,...,E-1, with q_n>=epsilon there, and q_(e-1),q_E<epsilon.
The complete quiet endpoints give finite e,E. Equation(2) supplies

    epsilon/4<q_n<=c^2/eta0,
          for EVERY e-1<=n<=E.                    (3)

At the two boundary states use q_n/q_(n-1) in(1/4,4); all interior
states satisfy the lower bound directly. Produced v<1/2 implies
u>2q/(1+2q). Thus in the anchor X=1, all these current and previous
profiles lie in the fixed compact positive box

    Q=(1,u,q), min_j Qj>=epsilon/4, max_j Qj=1.
                                                               (4)

Indeed u>=epsilon/(2+epsilon)>epsilon/4 because epsilon<1.
Both the ACTUAL pair at core entry and the entire core are covered.

## 2. A uniform core duration and an explicit true entropy floor

Let ueps=2epsilon/(1+2epsilon), meps=log(1+ueps^2)>0.
At EVERY core current n, its literal bare ratio is

    a=bare_Y/bare_X=u_n^2/u_(n-1)>ueps^2,

since u_n>ueps and the preceding produced u_(n-1)<1. No lower
bound on that predecessor is required for this inequality. With
alpha=a/(1+a), beta=bare_Z/(bare_Y+bare_Z), the SAME raw marginal is
nu=(1-alpha,1+alpha-beta,1+beta). Hence

    D_(n+1)-D_n=log(1+a)+log(1+beta)>meps.

The total D range in(2) is less than2log4. Consequently the number
of core transitions T=E-e is bounded by the fixed integer

    1<=T<=N=1+ceil(2log4/meps).                    (5)

In particular this is NOT a duration bound assumed in the transfer.
The same core edge satisfies alpha>=aeps=ueps^2/(1+ueps^2).
Binary merging and the elementary binary relative-entropy bound give

    K_n>=keps=2*aeps^2/9>0 on EVERY core current.

The exact actual trace work therefore gives

    Gamma_e-Gamma_E>=sum_(n=e)^(E-1)K_n>=keps.     (6)

The retained reference input is the WHOLE finite pair trajectory;
positions, incoming velocities and phase are not chosen independently.
By(4), each of its anchored bare inputs has component ratio at most

    M0=(4/epsilon)^3.                             (7)

## 3. Global log sensitivity and a quantitative physical kernel bias

Fix bmax>0 and take ANY nonnegative B with Bij<=bmax and positive
entries at every zero of K0. Then Kdelta=K0+delta*B is strictly positive for
every delta>0. Use its SAME raw-uniform physical column response.
For BOTH kernels every positive row and column sum stays positive.

For a nonnegative kernel with no zero row/column, the log derivative
of its ordinary response is a stochastic matrix: each row is the
positive conditional mixture of row probability vectors. Thus the
unanchored log response is globally1-Lipschitz in maximum norm. After
anchoring component0, it is2-Lipschitz. The two-profile inertial map,
whose bare log is2x-y and whose other component is the old current,
is therefore globally6-Lipschitz in the anchored pair maximum norm.
This follows by the segment mean-value integral, not an assumption
of a common contraction norm.

There is a direct SAME-input comparison too. For positive z with
component ratio<=M put d=delta*bmax*M. Let m0=K0*z and mdelta=Kdelta*z.
The diagonal and the maximum row sum of K0 give

    min z<=m0_i<=2max z,
    1<=mdelta_i/m0_i<=1+3d.

Writing w0=1/m0,wdelta=1/mdelta and D0=K0^T*w0, the next positive
column denominator satisfies

    D0_j/(1+3d)<=Ddelta_j<=D0_j*(1+6d).

For the upper bound use w0_i<=1/min z, D0_j>=w0_j>=1/(2max z).
Reciprocal outputs then have maximum absolute log difference<=6d;
their anchored log difference is at most12d. All comparisons are of
the same physical input and the same prescribed targets.

Let r0=1/16. If an actual Kdelta pair is within r0 of a reference
pair in anchored logs, their bare logs differ by at most3r0. By(7)
the actual bare ratio is at most exp(6r0)*M0<2M0, since
exp(3/8)<=1/(1-3/8)=8/5<2. Hence their one-step error obeys

    err_(t+1)<=6err_t+C*delta, C=24*bmax*M0,        (8)

as long as err_t<=r0. The kernel comparison uses the actual perturbed
input, followed by the base map's global sensitivity. It does not
assume the actual next pair was produced by K0.

## 4. The explicit pair functional is valid on the whole comparison tube

On any nearby pair evaluate the explicit PATH formula

    Fpair=log[r+h/(1-u)+k/(1-v)]-mean(logR),
    u=Q1/Q0, v=(Q2/Q1)*(1-u), R=Q/Qprev.           (9)

Common velocity scale cancels, so anchored profiles suffice to evaluate
this functional. For a reference pair it equals its ACTUAL delayed Gamma. For the
perturbed history it is an explicitly declared pair functional; we
do NOT identify its reconstructed row weights with a Kdelta row
projection or claim that the perturbed predecessor came from K0.
Only the following positivity and sensitivity are used there.

Throughout an anchored log tube of radius r0 around a reference pair,
u<=(9/25)*exp(1/16)<1/2. Along the segment to that pair,

    logv=(logQ2-logQ1)+log(1-u),
    |partial_(logQ1) logv|=1/(1-u)<=2,
    partial_(logQ2) logv=1.

Thus v<=(9/25)*exp(3/16)<=144/325<1/2. Its denominators in(9)
are positive on the entire segment. The position coefficient
-log(1-u) is1-Lipschitz in the anchored maximum norm; -log(1-v)
is3-Lipschitz there. The log velocity changes by at most2err.
Log-sum-exp is1-Lipschitz in the maximum norm, while its subtracted
mean log velocity changes by at most2err. Therefore

    |Fpair(actual)-Gamma(reference)|<=7err.         (10)

This is an honest positive-domain comparison of endpoint quantities,
with the same fixed functional at the two actual endpoints.

## 5. Uniform actual positive-kernel block payment and its exact limits

Put SN=(6^N-1)/5 and qtol=min(r0/2,keps/56)>0. Suppose at core
entry an ACTUAL Kdelta pair has anchored error err0 relative to the
reference pair and that the explicit finite conditions hold:

    err0<=qtol/6^N,
    0<delta<=qtol/(C*SN).                         (11)

Inductively (8) gives err_t<=6^t err0+Cdelta*(6^t-1)/5. For all
0<=t<=T<=N this is at most2qtol<=r0, so the tube assumption in (8)
is derived at every step BEFORE using it again. It is also at most
keps/28. Equation(10) at BOTH endpoints and(6) give

    Fpair(actual entry)-Fpair(actual exit)
        >=keps-7*(err0+err_T)>=keps/2>0.           (12)

For the last bound use err0<=keps/56, err_T<=keps/28. The same
finite constants work for ALL reference collisions satisfying the
fixed G and core cutoff epsilon, all their impact phases and all
nonnegative coefficient arrays B with the stated bmax bound. No
trajectory, threshold value or precision is numerically evaluated.

This is a genuine closed FINITE-block loss along a strictly positive
physical Kdelta recurrence. It does not merely assert continuous
dependence on one preselected finite orbit. Duration, comparison
domain and a positive work floor were first derived uniformly from
the actual reference sublevel. The same uniform original total C/3
does not change the ordinary map or this projective calculation.

What is NOT supplied is an itinerary or a paid comparison over the
long incoming/outgoing quiet flights of an arbitrary positive cyclic
history. Nor is an arbitrary positive pair asserted to be close to
one of these core entries. Other graph phases, their storage changes
and larger incoming amplitudes remain separate obligations. No global
positive-circulant/3x3/3xn/mx3 convergence or counterexample, original
all-start completion, numerical process, solver, compiler or frozen
source mutation is claimed by this finite transfer theorem.
