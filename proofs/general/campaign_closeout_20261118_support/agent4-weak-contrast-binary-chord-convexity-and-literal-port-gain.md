# Weak binary likelihood contrast gives a convex whole column chord and a literal forced-Port gain

Agent4, 2026-11-17 UTC. Complete private proof BEFORE use. Root requested
one full derivation after the exact balanced-label431 lift was written.
The gain below is in the EXISTING COLUMN-chord storage itself. It is
not a comparison of its derivative with an unforced component loss or
with a free row-EVEN kinetic. The actual and unforced future endpoints
may cross the unique minimum. A shrinking physical scalar interval is
essential to the uniform statement near a proportional root. No smooth
model inverse, moving-potential convexity, global Port sign, independent
loss, mathematical program or numerical evaluation is asserted.

## 1. A compact positive binary family and the actual comparison domain

Fix a finite nonempty column set and a positive probability target c.
Put cmin=min_j c_j. The binary row target is EXACTLY (1/2,1/2).
Let L=(L0,L1) range over a compact family of positive two-row matrices,
with all entries between fixed positive constants Lmin,Lmax. Its rows
may become proportional. Only fixed-model scalar derivatives will be
taken; compact-family model derivatives at proportionality are not used.

For a positive input z the genuine ordinary root factors and output are

    beta_g(z)=(1/2)/(Lg dot z),
    xi(z)=log(beta_0/beta_1),
    Y_L(z)=c/(L^T beta(z)).                         (1)

For a nonproportional L, write k_j=L0j/L1j, ell=min k_j and

    d=log(max k_j/ell)>0, t_j=log(k_j/ell)/d.

Then0<=t_j<=1,min t=0,max t=1. The positive ordinary scalar image
is the interval (-log(max k),-log ell), of length d. In particular
ANY two physical row ratios, including a genuine lag, differ by at
most d. No row-factor ratio outside this ordinary image is supplied.
Fix an upper contrast bound D>=1 for this family.

Take a compact set Z of normalized positive comparison inputs, with
sum_j z_j=1 and z_j>=zmin>0. For every model and z in Z, put

    w_j=L1j*z_j/(L1 dot z),
    q=(1/d)log E_w exp(d t).

The exact physical ratio and its posterior are

    xi=-log ell-d q,
    Theta_j=exp(xi)*L0j/(exp(xi)*L0j+L1j)
           =sig(d(t_j-q)), sig(v)=exp(v)/(1+exp(v)). (2)

There is a uniform omega>0 with w_j>=omega. Moreover
q=integral_0^1 E_(w exp(lambda d t)/E_w exp(lambda d t)) t dlambda.
The tilted probabilities are at least exp(-D)*omega. Because t has
both extreme values0,1, there is a fixed deltaIn>0 such that

    deltaIn<=q<=1-deltaIn.                         (3)

Intervals between attained xi values correspond to straight intervals
between their q values, so the SAME margin holds throughout them.
This does not assume that an arbitrary row-log segment is feasible.

The balanced ratio xi_star has E_c Theta=1/2. Its normalized qstar
also stays uniformly inside (0,1): sig' has a positive minimum on
[-D,D], and the positive extreme c masses bound the moment at q=0
and q=1 away from zero. Thus choose one fixed

    0<delta<min(deltaIn,deltaStar,1/2)

which covers all attained q, their intervals, and qstar. We will work
on the compact normalized domain0<=d<=D, min t=0,max t=1 and
delta<=q<=1-delta. N=1 forces proportional rows and is treated directly.

## 2. A normalized target projection has smooth positive support

Use the smooth extension

    G(d,v)=[sig(d v)-1/2]/d for d!=0,
    G(0,v)=v/4.

For fixed normalized data abbreviate G_j=G(d,t_j-q). The unique target
reverse projection is determined by

    sum_j c_j G_j/(1+u G_j)=0, B_j=1+u G_j>0.       (4)

Indeed G is strictly increasing in its second argument; its attained
negative and positive extreme values are uniformly bounded away from
zero by (3). The left side of(4) strictly decreases with u and tends
to opposite infinities at its two support endpoints. Its derivative
is -sum_j c_j G_j^2/B_j^2<0, so there is exactly one solution.

Equation(4) implies the EXACT normalization sum_j c_j/B_j=1, including
u=0 by continuity or by direct evaluation. Therefore

    B_j>=c_j>=cmin>0.                              (5)

The signs of the two extreme G entries bound |u| uniformly. Hence B
also has a uniform finite upper bound. The derivative in(4) is bounded
strictly away from zero in magnitude. The scalar implicit-function
theorem gives smooth u on neighborhoods of the normalized compact
domain, and uniform bounds for every fixed finite order of derivatives.
No differentiability of min/max columns as functions of L is needed:
t is a normalized parameter, not differentiated in the original model.

Put

    Hnorm(d,t,q)=Cov_c(G(d,t-q),log B).

For d>0, the ORIGINAL target multiplier and chord force are

    mu=u/d,
    C_L(xi)=Cov_c(Theta,log[1+mu(Theta-1/2)])
           =d Hnorm(d,t,q).                       (6)

Source234 identifies this with V_L'(xi) for the EXISTING matched
column-chord potential with its own balanced reference. Since
partial_xi=-(1/d)partial_q at fixed L, its scalar second derivative is

    V_L''(xi)=-partial_q Hnorm(d,t,q).             (7)

This is only a scalar derivative at d>0. We will not extend the
ordinary inverse or the model-potential Hessian through d=0.

## 3. The normalized zero-contrast derivative has a strict sign

At d=0 put X_j=t_j-q, s=1/4 and v=s*u. Then G=s X,
B=1+vX, and the probability p=c/B satisfies E_p X=0. Write

    m=E_c t, h(q)=Cov_c(t,log[1+v(q)(t-q)]).

Nonconstant t and positive c imply S2=E_c(X^2/B^2)>0. Direct
differentiation of E_c X/B=0 gives

    v'=-E_c(B^-2)/S2,
    v'+v^2=-1/S2.                                 (8)

For the second identity, v^2*S2-E_c(B^-2)
=E_c[(vX-1)/B]=1-2E_c(1/B)=-1, using the SAME normalization.
Also

    m-q=v E_p X^2,
    Cov_c(t,X/B)=E_p X^2,
    Cov_c(t,1/B)=q-m.

Consequently differentiation of h gives the exact formula

    h'=(v'+v^2)E_p X^2,
    -h'=E_c(X^2/B)/E_c(X^2/B^2)>=min_j B_j>=cmin. (9)

This proof never divides by v. At v=0 one has q=m,B=1 and the ratio
in(9) is exactly1; all formulas remain valid there. The ratio is a
weighted mean of the positive B_j with weights c_j X_j^2/B_j^2.
There are always nonzero such weights because t attains0 and1.

Since Hnorm(0,t,q)=s h(q), (7),(9) show at EVERY normalized limit point

    -partial_q Hnorm(0,t,q)>=cmin/4.               (10)

Smoothness on the compact normalized domain now gives one d1>0,
depending only on c and the domain margins, such that

    -partial_q Hnorm(d,t,q)>=cmin/8
                   whenever0<=d<=min(D,d1).       (11)

This is a uniform continuity statement with a proved strict limit.
It does not replace a nonconstant normalized direction t by a constant
one or set an actual multiplier mu=u/d at a proportional model.

## 4. The genuine physical-lag kinetic cannot remove that convexity

Keep one fixed NONPROPORTIONAL L and a genuine physical lag xi_lag.
The complete original scalar storage is exactly

    H_L(xi;xi_lag)=V_L(xi)+Kcol_L(xi;xi_lag),
    Kcol_L=(1/2)Var_c(log D(xi)-log D(xi_lag)),
    D_j(xi)=exp(xi)*L0j+L1j.                      (12)

For Z_j=log D_j(xi)-log D_j(xi_lag), direct differentiation yields

    Kcol_L''=Var_c(Theta)+Cov_c(Z,Theta(1-Theta)). (13)

The range of Theta at any scalar xi is at most d/4, by the global
1/4 Lipschitz constant of sig and the log-likelihood range d. Hence
||Pi_c Theta||_c<=d/8. Because the lag and evaluated ratio lie in the
same positive ordinary image, |xi-xi_lag|<=d. Integrating their
centered log-D derivative along that physical scalar interval gives

    ||Pi_c Z||_c<=d^2/8.

The map a->a(1-a) is1-Lipschitz on[0,1], so its range across these
posteriors is also at most d/4. Covariance Cauchy in(13) proves

    Kcol_L''>=-d^3/64.                            (14)

Choose ONCE a positive dstar with

    dstar<=min(D,d1,(4*cmin)^(1/3)).

Combining(7),(11),(14) gives the genuine WHOLE-column-chord curvature

    partial_xi^2 H_L(xi;xi_lag)>=mH,
    mH=cmin/16>0, whenever0<d<=dstar.             (15)

The target evaluation xi must stay on the compact normalized interval
of Section1; the lag need only be one of its genuine physical ratios.
All actual and unforced future endpoints used below satisfy this.
This does not claim convexity at arbitrary high contrast, in all
column logits, or under changes of the kernel, balanced point or lag.

## 5. A finite upper bound for the LITERAL original forced Port

At an honest actual step retain the SAME current L, current root ratio
xi0, TRUE OLD output Yold, current output Ycur, and true frozen-model
future Ybar. Let

    zhat=Ycur^2/Yold, Yunforced=S_L(zhat),
    a=xi(zhat), b=xi(z_actual,next), lag=xi0.

These are ordinary output row ratios for the SAME L. In the existing
closed411/forced310 ledger the actual root Port is precisely

    Port=H_L(b;lag)-H_L(a;lag).                   (16)

The actual common input obeys z_actual,next=zhat*exp(droot), where
droot=log(Yold/Q_n). Its scalar future b is not replaced by the
ordinary output of a separately initialized component history.

For a differentiable scalar function use D_H(a,b)=H(a)-H(b)
-H'(b)(a-b), with lag fixed in EVERY term. The exact finite identity
and(15) give

    Port=H_L'(b;lag)*(b-a)-D_H(a,b),
    D_H(a,b)>=mH*(b-a)^2/2,
    Port<=H_L'(b;lag)*(b-a)-cmin*(b-a)^2/32.      (17)

This is an ORIGINAL COLUMN-chord inequality, including any crossing
of its minimum and BOTH signs of b-a. The negative quadratic is a
part of that SAME finite storage difference, not another conditional
or row-EVEN loss. The Bregman is based at the TRUE frozen future b;
it is not DPhi_pcur from279 and has not been identified with it.

For the physical half-target lag, source234 gives at b

    H_L'(b;lag)=gamma(b,lag)*E_fibre'(b;lag),
    E_fibre=Pi_L+J_half(lag-b),
    gamma=4 integral_0^1 C_b'((1-t)nu+t mu)dt>0.    (18)

Here mu is the target reverse-projection multiplier and nu is the
TRUE current-lag multiplier. Source431 proves

    gamma<=tau_L^2/(1-2tau_L)^2

when tau_L<=1/4. Thus(17) has an explicitly small NET endpoint
coefficient in these one-sided-Jensen units. It stays INSIDE the
signed endpoint product. Neither gamma nor the quadratic permits
Port<=gamma*Delta E_fibre or a free swap from J_half to K_half.

If L is proportional, all its ordinary projective output ratios are
the same. Then a=b=lag,H=Port=0 directly. The inequality is the zero
identity; we do not define a nontrivial scalar Hessian at d=0.

## 6. ONE fixed weak balanced-label lift supplies the required uniform domain

Apply Root431's exact gauged lift to FOUR original positive rows,
arbitrary ORIGINAL r,c, rank and positive original starts. Its three
cut roots have fixed half masses and genuine kernels L_l(epsilon,x).
For0<=epsilon<=1/8 and original x in the fixed compact row-state
box, their explicit formulas in431 are continuous and uniformly
positive. Thus they lie in a family with common Lmin,Lmax independent
of epsilon, l and the start. At epsilon=0 both rows are proportional.

The honest original normalized current, old and future inputs lie in
a fixed positive compact set. The unforced references have a uniform
compact box as well. To see this without a self-map assertion, take
ANY positive input and normalize sum z=1. Then Lg dot z is between
Lmin,Lmax, so every ordinary output coordinate satisfies

    c_j*(Lmin/Lmax)<=Y_L(z)_j<=c_j*(Lmax/Lmin).

Consequently positive normalized Y_L(z) have a common component floor
for EVERY input. Normalized Ycur^2/Yold therefore has another common
positive floor. Combining that box with the honest original one gives
the fixed Z used in Section1. This also covers all endpoints a,b,lag
and their physical scalar intervals, at the first honest index n>=4.
No unproduced seed or arbitrary ambient row-log interpolation is used.

All normalized margins, d1 and dstar above may therefore be chosen
ONCE for this original model, targets and three-root family. Since431
gives d_l<=2log[(1/2+epsilon)/(1/2-epsilon)], which tends to0 with
epsilon, choose a SINGLE fixed0<epsilon<=1/8 small enough that

    2log[(1/2+epsilon)/(1/2-epsilon)]<=dstar.        (19)

This choice is independent of time and original starts. At every
honest index, each nonproportional root now obeys(15)--(18), while
each proportional root obeys their direct zero version. All three
inequalities may be averaged with their literal coefficient1/3.
The original K, raw Q/z/a, initialization, auxiliary, margins and
full information remain those of431. The clone target is NOT uniform.

## 7. What this finite gain does and does not close

The new finite result is strict scalar convexity of the WHOLE
fixed-model COLUMN chord on the actual comparison domain, and the
literal forced-Port bound(17), with a negative quadratic and the
small but changing one-sided coefficient(18). It holds across scalar
minimum crossings, where a net constant multiple of a signed energy
change was unavailable in234/431. The proportional limit is handled
by VALUES and shrinking actual scalar intervals, not model smoothness.

This does not make the chord coordinatewise monotone in all logits;
the closed173/206 obstructions are outside this assertion. It does
not make the two endpoints a,b an independent root trajectory. The
root kernel, balanced reference, whole shape, lag and potential change
with the original history. Their whole model reset remains exactly
the term in431. Small epsilon also shrinks storage and unforced loss.

In particular neither the sign nor the cumulative mean of
H_L'(b;lag)*(b-a) plus the WHOLE reset has been proved. The negative
quadratic has not been assigned to a canonical DP, the unit current-p
negative279 Bregman, or a second information budget. The actual frozen
future posterior and the coherent next original posterior remain
different. Genuine root input forcing droot and all signed return
terms are retained. No nonpositive mean Port+Reset, five-direction
necessity, standalone publication, specialized Lean, numerical,
solver/CAS/compiler execution or frozen-source/README edit is claimed.

Universal convergence for at most four distinct positive row
directions, including aperiodic histories and arbitrary original
positive targets and starts, remains ACTIVE and OPEN.
