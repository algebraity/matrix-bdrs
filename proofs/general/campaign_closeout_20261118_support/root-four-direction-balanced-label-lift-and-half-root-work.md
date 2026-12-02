# An exact positive lift gives three balanced half roots at arbitrary original targets

Root, 2026-11-17 UTC. Complete private proof BEFORE use. This changes
none of the original four-row dynamics. A fixed positive row splitting
provides three genuine half-target binary comparisons, with explicit
actual clocks, uniform small-contrast force bounds and one information
budget. Agent3 supplied the proportional-root old-cone check and
joint-label channel estimate; Agent4 supplied the fixed-label SDPI
and frozen-versus-coherent reference guard. All are proved below.
No combined Port/model-reset sign, convergence theorem or new
mathematical runtime is asserted.

## 1. Fixed labels and the literal original initialization

Let K>0 have FOUR original rows and finitely many columns. Normalize
positive ORIGINAL equal-total targets r,c to probabilities. Keep the
same positive original cumulative seeds and recurrence

    z_n=Q_n^2/Q_(n-1), a_n=r/(K z_n),
    Y_n=Q_(n+1)=c/(K^T a_n).

Let astar be its derived positive balancing row factor. Use fixed
orthonormal Hadamard columns

    H1=(1,1,-1,-1)/2, H2=(1,-1,1,-1)/2,
    H3=(1,-1,-1,1)/2, H^T H=I, H^T ones=0.

Write t_l=E_r H_l and b_li=H_li-t_l. Then E_r b_l=0,
|b_li|<1 and max_i b_li-min_i b_li=1. Fix ONCE

    0<epsilon<=1/8.

For each original row i and sign label s in{+1,-1}^3 put

    pi(s|i)=product_(l=1)^3[1/2+s_l epsilon b_li]>0,
    Ktilde_(i,s),j=pi(s|i)*Kij,
    rtilde_(i,s)=pi(s|i)*r_i.                     (1)

Every pi is at least(1/2-epsilon)^3 and the eight pi sum to1.
Thus Ktilde has32 positive rows, but exactly the SAME distinct
positive row directions as K. Its column target remains c.

The fixed row gauge in(1) is essential for literal initialization:
sum_s Ktilde_(i,s),j=Kij. Using eight unchanged copies of K_i would
instead give8K at index0, so that ungauged convention is NOT used.
No target or seed is chosen afresh during the history.

## 2. Exact factors, all projected histories and one full information budget

At EVERY positive input z, direct cancellation in(1) gives

    atilde_(i,s)(z)=rtilde_(i,s)/(Ktilde_(i,s) dot z)=a_i(z),
    Ktilde^T atilde=K^T a,
    S_Ktilde(z)=c/(Ktilde^T atilde)=S_K(z).        (2)

Starting from the same cumulative seeds, all raw Q_n and z_n are
therefore IDENTICAL by induction, including their common scalars.
The positive matrix profiles and row-projected joints satisfy

    Jtilde_n,(i,s),j=pi(s|i)*J_n,i,j,
    J_n=diag(a_n)K diag(z_n),
    Atilde_n,(i,s),j=pi(s|i)*A_n,i,j.            (3)

The same fixed split applies to every column-normalized profile.
Together with sum_s Ktilde=K at initialization, the literal original
row/column scaling bridge of311 preserves the complete matrix history
when clone rows are summed. The column auxiliary is unchanged.

At the balancing state atilde_star,(i,s)=astar_i. Original inverse
row ratios are merely repeated:

    Rtilde_n,(i,s)=R_n,i=a_(n-1),i/a_n,i.

Hence ALL full original-r Jensen, EVEN and odd row-velocity functions
are unchanged by the lift. The clone target is NOT uniform.
On coherent repeated factors its proper potential is also EXACTLY

    U_Ktilde(atilde)=U_K(a),
    U_K(a)=sum_j c_j log(K^T a)_j-sum_i r_i log a_i.       (4)

For ANY two actual probability joints, splitting with the SAME pi
preserves their full KL in either orientation: log pi cancels and
sum_s pi=1. The same calculation preserves every actual column-
conditional row KL and original-row-conditional information Irow.
There is no new clone reserve. Three alternative cuts will always
be averaged with coefficient1/3, never added as three independent
copies of the full information budget.

## 3. Three literal half roots and their uniform likelihood spread

For each l partition the32 clones by s_l=+1 or-1. Its fixed group
masses are EXACTLY

    R_l,+ =sum_i r_i[1/2+epsilon b_li]=1/2,
    R_l,- =1/2.                                    (5)

At a current original factor a, use the actual target-conditional
clone weights rho_l,g,(i,s)=2r_i pi(s|i) in each group and set

    alpha_l,g=exp(E_rho_l,g log a_i),
    eta_l,(i,s)=a_i/alpha_l,g,
    L_l,g,j=sum_(s_l=g) eta_l,(i,s)*pi(s|i)*Kij.

This is the genuine geometric two-superrow model of the SAME
lifted history, not a separately initialized binary trajectory.
At the true current input its root row factors are alpha and

    sum_g alpha_l,g L_l,g=K^T a,
    Y_l,current=c/(L_l^T alpha_l)=Y_current.       (6)

Let A_i^j=a_i Kij/(K^T a)_j be the ORIGINAL posterior. The root's
coherent current posterior is

    Theta_l,j=alpha_l,+ L_l,+j/(K^T a)_j
             =1/2+epsilon sum_i b_li A_i^j.       (7)

In particular Theta_l lies in[1/2-epsilon,1/2+epsilon]. If
F(y)=U_K(astar exp(Hy))-U_K(astar), then

    E_c Theta_l-1/2
        =epsilon H_l^T(Ac-r)=epsilon partial_l F(y). (8)

All original targets are retained in F. Neither r nor the full
clone target was replaced by a uniform probability law.

The fixed current kernel odds are a row-gauge multiple of
Theta_l/(1-Theta_l). Its projective diameter therefore obeys

    Delta(L_l)<=2log[(1/2+epsilon)/(1/2-epsilon)].

For tau_l=tanh(Delta(L_l)/4), elementary logistic maximization gives

    tau_l<=2epsilon<=1/4.                         (9)

It also shows the posterior range at ANY scalar row-factor ratio
of this fixed root is at most tau_l. In particular the root always
has a small likelihood spread, independently of original K,r and
rank. A proportional root is allowed and has tau_l=0.

## 4. Coherent and true frozen clocks have distinct exact formulas

For the coherent original coordinates x=Pi0 log(a/astar)=Hy, the
geometric root ratio is

    xi_l=log(alpha_l,+/alpha_l,-)=4epsilon E_r[b_l log a].

Its increment on a true original row step hrow=Hh is

    Delta xi_l=4epsilon[H^T Cov_r H h]_l.          (10)

It is NOT simply h_l or the unweighted Hadamard coordinate. The
original target mean and covariance remain explicit.

For the literal OLD inverse ratios R_i=a_old,i/a_current,i, define

    B_l,g=E_rho_l,g(1/R_i), beta_l,old=alpha_l,g/B_l,g.

For the true FUTURE ratios Rplus_i=a_current,i/a_next,i define

    T_l,g=E_rho_l,g Rplus_i, beta_l,barfuture=alpha_l,g/T_l,g.
                                                               (11)

Both are direct denominator cancellations at the SAME true OLD
and FUTURE inputs; no fictitious root past is assigned. At the
actual NEW projected step hrow=Hh, Rplus=gamma exp(-hrow), and

    delta_l=log(beta_l,barfuture,+/beta_l,barfuture,-)-xi_l
           =-log T_l,+ +log T_l,-.

Let nu_h,i=r_i exp(-(Hh)_i)/E_r exp(-Hh), m_l(h)=E_nu_h H_l.
The raw common gamma cancels only in this difference, giving

    delta_l(h)=-2atanh[2epsilon(m_l(h)-t_l)],
    partial_j delta_l(h)
       =4epsilon Cov_nu_h(H_l,H_j)/
                         [1-4epsilon^2(m_l(h)-t_l)^2].     (12)

The denominator is strictly positive since |m_l-t_l|<1 and
2epsilon<1. This clock is the CURRENT frozen model at the TRUE
future input; it is not(10)'s next coherent-model coordinate.

For ANY positive four-row probability nu, Cov_nu is a positive
complete-edge Laplacian. Its Hadamard transform has the same six
edges(0,1,1),(1,0,1),(1,1,0),(1,-1,0),(1,0,-1),(0,1,-1).
Its diagonal dominance slack, e.g. on axis1, is

    2min(nu0*nu3,nu1*nu2)+2min(nu0*nu2,nu1*nu3)>0.

Thus BOTH the fixed coherent matrix4epsilon H^T Cov_r H in(10)
and the ROW Jacobian in(12) are strictly diagonally dominant.
On the honest compact original step box, their strict slacks and
row sums have positive lower and finite upper bounds. Integrating
(12) from0 to h proves: if |h_l|=||h||_infinity and h!=0, then

    sign delta_l=sign h_l,
    a_delta|h_l|<=|delta_l|<=b_delta|h_l|,          (13)

for fixed positive original-data constants. Tied dominant axes are
included. This follows from the displayed positive row slack,
without using any unattained intermediate input as an iterate.
At a proportional selected root, actual delta_l=0 directly, so(13)
forces the actual dominant NEW step to be zero. No zero contrast
is divided out.

## 5. One channel gives small coarse information and the actual OLD clock

Define fixed channels C_l from the ORIGINAL four row labels to two
labels by C_l(+|i)=1/2+epsilon b_li, C_l(-|i)=1/2-epsilon b_li.
Let T pick l uniformly and then its label, so(Tf)_(l,g)=(C_l f)_g/3.
For arbitrary positive probabilities f,h on the FOUR original rows,
d=f-h has sum0. Direct calculation gives

    chi2(Tf||Th)=(epsilon^2/3)sum_l
       (H_l^T d)^2/[1/4-epsilon^2(b_l^T h)^2].

Since |b_l^T h|<1, H is orthonormal on sum-zero vectors, and

    chi2(f||h)>=||d||_1^2>=2||d||_2^2,

we obtain the global all-prior contraction

    chi2(Tf||Th)<=eta chi2(f||h),
    eta=2epsilon^2/[3(1-4epsilon^2)]<=1/90.       (14)

The first lower bound is weighted Cauchy, and the second follows
by separating the equal positive and negative masses of d. Fisher
quadratic integration along h+t(f-h) proves the SAME inequality
for KL in either orientation. In particular it is the average of
the three binary KL comparisons, not three separate budgets.

At a current coherent joint, C_l A_current and C_l A_next are
indeed the two temporal coarse posteriors. Equation(14) applies
pointwise before averaging with the SAME actual column weights.
It does NOT replace the CURRENT frozen-model FUTURE posterior by
C_l A_next: the former is proportional to Theta_l,g/T_l,g from(11),
with the CURRENT within-label posteriors. Those additional model
comparisons keep their real costs and references.

For an actual original R put

    hminus_i=r_i/[R_i E_r(1/R)], splus_i=r_i R_i/E_r R.

The physical OLD root momentum from(11) is exactly swap(C_l hminus).
The actual outgoing arithmetic root momentum is C_l splus. A half
target is invariant under swapping its two labels. Therefore(14)
applied to r,hminus gives the actual harmonic OLD RMS bound

    (1/3)sum_l[(1+K_l,OLD)^2-1]
                   <=eta[(1+K_full)^2-1],
    sqrt[(1/3)sum_l(1+K_l,OLD)^2]-1
       <=sqrt[1+eta K_full(K_full+2)]-1<=sqrt(eta)K_full. (15)

Here K_full=Kproj_r(logR); no uniform full-row target is used.
The HALF-root one-sided Jensen is exactly log(1+K_l). KL contraction
similarly pays each ORIGINAL row-Jensen orientation through its
proper channel: physical OLD uses J_r(-logR), while outgoing
arithmetic uses J_r(+logR). The complementary within-label KL is
the remainder of the SAME chain rule. It is not extra damping.
Within each label there are all FOUR original directions, so no
binary-child theorem295 is imported there.

## 6. The whole HALF-root chord has a legitimate small net-force coefficient

Consider one NONPROPORTIONAL frozen root of(9), at any physical
scalar row ratio xi and genuine positive lag ratio q. Its target is
rho=1/2. Use the same234 definitions

    C_xi(u)=Cov_c(Theta,log[1+u(Theta-1/2)]),
    mu=the actual target reverse-projection multiplier,
    nu=the actual positive lag multiplier in(-2,2),
    E_fibre(xi;q)=Pi(xi)+J_half(q-xi).

The existing WHOLE original chord derivative is exactly

    partial_xi H=[4 hbar] partial_xi E_fibre,
    hbar=integral_0^1 C_xi'((1-t)nu+t mu)dt>0.    (16)

This E_fibre uses ONE-SIDED row Jensen, not the EVEN kinetic K.
At half targets only, J_half=log(1+K_half). No gradient of K is
silently substituted for the original chord coefficient.

Because the physical target half lies between the posterior
extremes and their range is at most tau_l, |Theta-1/2|<=tau_l.
A legal lag has B_lag=1+nu(Theta-1/2)>=1-2tau_l. The finite pair
formula gives

    C_xi'(nu)<=tau_l^2/[4(1-2tau_l)^2],
    C_xi'(mu)=Var_(c/B_target)(Theta)<=tau_l^2/4.

C_xi' is convex on the positive interval: each pair reciprocal
product1/[B_j(u)B_k(u)] is positive log-convex. Both endpoint
multipliers belong to that interval. Its convexity and(9) yield

    0<4hbar<=tau_l^2/(1-2tau_l)^2<=1/4.         (17)

Thus a small NET coefficient really holds for these constructed
physical HALF roots, unlike a bound imported from separate target
and momentum multipliers at arbitrary high contrast.

It is still a varying coefficient. The literal Port comparing an
unforced and actual next ratio at fixed genuine lag is the oriented
integral of(16). If it crosses the unique E_fibre minimum, positive
and negative variations have different weights. In particular(17)
does NOT imply Port<=Delta E_fibre/4 when Delta E_fibre is signed.
The exact negative part, moving model, Pi/target-normal and input
forcing remain. At a proportional model H and Port are0 directly;
no ratio of vanishing scalar derivatives is used there.

## 7. Aggregate strict root loss has the original unique zero at every rank

Use the already proved two-row WHOLE chord storage H_L(current,old),
its strict unforced loss411 and its direct zero at a proportional L.
At original x,xold in the compact positive produced-input image set
X of383, construct the three L_l at x and use the SAME true OLD
input representing xold. Formula(11) shows their projective old
profiles depend only on the original row pair, not input fibres.

For each l put

    E_l=H_Ll(Y_l,current,Y_l,old),
    zhat_l=Y_l,current^2/Y_l,old,
    Y_l,unforced=S_Ll(zhat_l),
    Loss_l=E_l-H_Ll(Y_l,unforced,Y_l,current)>=0.  (18)

Every unforced comparison uses its OWN fixed model and true old
profile. There is no substituted independent lag. For nonproportional
L, either E_l=0 or Loss_l=0 forces the balanced scalar pair, by411.
In particular E_c Theta_l=1/2 and B_l,+=B_l,-. At a proportional
root its force is0 directly. Its old constraint ALSO holds on the
honest old cone, rather than being inferred from a degenerate curve:
A_current^T b_l=0 and

    E_r[b_l/R]
       =sum_j z_old,j (K^T a_current)_j
                                      (A_current^T b_l)_j=0. (19)

Now suppose all E_l vanish, or all Loss_l vanish. Equation(8) gives
H^T f=0. Since sum f=0, f=0, so strict original U convexity yields
x=0. The old conditions, including(19) at proportional roots, give

    B_l,+-B_l,-=4epsilon E_r[b_l/R]=0 for all l.

Set u_i=r_i/R_i-r_i E_r(1/R). It has sum0 and H^T u=0; hence u=0.
Thus R is common and xold=x=0. Conversely at(0,0), every current
root is balanced and its true old profile agrees, so all E and Loss
are0. We have proved EXACT common zeros

    (1/3)sum_l E_l=0 iff (x,xold)=(0,0),
    (1/3)sum_l Loss_l=0 iff (x,xold)=(0,0).        (20)

No ordinary rank, nonzero individual contrast, uniform original
r or heavy/reset architecture premise was used.

The continuity and compactness arguments of378/383 apply to this
smooth positive two-row family on the SAME original four-row
parameter space. For clarity their only needed proportional-root
fact here is a VALUE bound, not a smooth inverse: if d is the log
likelihood spread of L, physical xi ranges over an interval of
length d; normalized target force is O(d) uniformly on the compact
true-input boxes, hence V_chord=O(d^2), while column chord kinetic
is at most d^2/8. Thus E_l,Loss_l extend continuously by0 at d=0.
The auxiliary inputs zhat_l lie in another positive compact box,
not an asserted self-map of the actual input set. These are the
same elementary binary VALUE facts proved in378/383. No new
all-rank C2 potential or inverse extension is invoked.

## 8. The balanced-root failure criterion preserves the literal supply

At honest time n define the ACTUAL frozen-model Port and whole
next-model reset by

    Port_l,n=H_Lln(Y_l,barfuture,Y_l,current)
                          -H_Lln(Y_l,unforced,Y_l,current),
    Reset_l,n=E_l,n+1-H_Lln(Y_l,barfuture,Y_l,current).

Current output coherence(6) and the original recurrence give the
literal drive

    z_(n+1)=zhat_l*exp(droot_l),
    droot_l=log(Y_l,old/Q_n).

Direct subtraction, without a kinetic/potential replacement, gives

    E_l,n+1-E_l,n=-Loss_l,n+Port_l,n+Reset_l,n.    (21)

All three targets are half, so every original fixed scale
4R_l,+R_l,- equals1. Average(21) with coefficient1/3.

The original rank-free local basin and produced-output continuity
are unchanged by(2). Consequently any nonconvergent ORIGINAL history
avoids one fixed neighborhood of the zero row pair on its compact
honest tail. By(20) and continuity, its aggregate Loss is at least
one positive constant at every honest step. Since aggregate E is
bounded, (21) proves that every remaining failure forces

    liminf_T (1/(T-e))sum_(n=e)^(T-1)
               (1/3)sum_l(Port_l,n+Reset_l,n)>0. (22)

Thus a nonpositive lower mean of THIS SAME balanced-root supply
on every original history would close the desired four-direction
case. That estimate remains UNPROVED. Equation(22) is a new exact
half-root representation of the main obligation, not its solution.
It does not replace whole reset by a cubic endpoint expression
without separately proving that comparison for this family.

## 9. Remaining references and scope

The construction removes unequal binary-root target masses from
ALL THREE comparisons at arbitrary ORIGINAL r. It does NOT make
the full original or clone target uniform, transfer207's full-row
Heven convexity to arbitrary r, or change the original matrix.
Taking epsilon smaller also shrinks root storage/loss; the small
constants(14),(17) are not automatic loop-gain absorption.

The fixed-label channel applies to coherent original posteriors.
The true frozen OLD/FUTURE posteriors and model changes in(11)
keep their distinct references.234's force uses one-sided Jensen;
279's actual EVEN law and negative current-p Bregman are different
objects, even at half where their LOG values agree. Net Port can
cross its minimum. All shape, target-normal, input forcing and
negative-work terms remain, and all three cuts share one budget.
No binary-child tau bound is applied to a sixteen-row label group.

The SAME original positive initialization, factors, auxiliary,
individual marginals and common total are retained. Restore the
physical total by the original probability-work scale as usual.
Universal convergence for at most four distinct row directions,
including aperiodic histories, remains OPEN. No standalone
publication, specialized Lean, solver/period verdict, numerical
or native mathematical execution, commit/push or README edit is
claimed. Full independent before-use reviews are required.
