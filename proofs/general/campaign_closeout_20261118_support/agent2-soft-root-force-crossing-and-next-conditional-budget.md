# Force crossings of the actual weak roots cost an arbitrarily small share of NEXT conditional information

Agent2, 2026-11-17 UTC. Complete private proof BEFORE use. Root
requested ONE full actual force-crossing payment after431/328/403.
The velocity-scaled kinetic below uses the NEW model at the TRUE
OLD input. Its whole reset and combined supply keep their literal
COLUMN-chord definitions. This is a small SAME-loss charge on an
explicit crossing set, not a new independent reserve or a proof of
the at-most-four-direction theorem. The inexpensive charge alone
is not row-count-specific; the strict-DD ordering of the remaining
signed domains is stated separately. No mathematical runtime is used.

## 1. One original history, one fixed weak lift and three actual forces

Keep a positive FOUR-row K, finite positive probability targets r,c
and the SAME positive original cumulative history

    z_n=Q_n^2/Q_(n-1), a_n=r/(Kz_n),
    Y_n=Q_(n+1)=c/(K^T a_n),
    J_n=diag(a_n)Kdiag(z_n)=A_n diag(p_n).

Use honest n>=4 throughout. All comparisons are equivariant under
the fixed diagonal gauges in431/356, including an explicit canonical
original start if needed. No raw common row factor is bounded.

Let astar be the original balanced row factor and H the orthonormal
four-row Hadamard matrix of431. Write

    x_n=Pi0 log(a_n/astar)=H y_n,
    h_n=y_(n+1)-y_n,
    log(a_(n+1)/a_n)=Hh_n+one raw constant,
    U(x)=sum_j c_j log(K^T[astar expx])_j-r dot x-constant,
    F(y)=U(Hy), f(y)=grad_y F(y)=H^T(Ac-r).

The scalar label function below is distinct from the vector force f.
For l in{1,2,3} let b_l=H_l-(E_r H_l)*ones. Then E_r b_l=0,
range(b_l)=1 and |b_li|<1. Apply exactly431's gauged soft label
lift with a SINGLE fixed parameter epsilon. It preserves the full
original history and every physical information budget. Each root
has the genuine half target; the full original r is not uniform.

There is a fixed epsilon0>0 such that for all0<epsilon<=epsilon0,
all three roots on the complete honest domain obey the physical-
interval scalar bounds in328. Take epsilon0<=1/8 and meet any
already fixed additional upper bounds once. The constants below
are chosen uniformly BEFORE selecting the final smaller epsilon.

At one actual step n abbreviate y=y_n, h=h_n, A=A_n, Aplus=A_(n+1).
Use the following THREE real ordinary forces for each l:

    F0_l=f_l(y), F1_l=f_l(y+h),
    Fbar_l=[E_c Theta_bar_l-1/2]/epsilon.          (1)

Here Theta_bar is the CURRENT frozen root's posterior at the TRUE
future input, not the coherent NEXT posterior. Its coherent current
posterior is Theta_0=1/2+epsilon A^T b_l, so its ordinary current
force divided by epsilon is exactly F0_l. The coherent NEXT force
has the same interpretation for the NEXT model and equals F1_l.
These are not the matched-column forces C, beta or their midpoints.

## 2. Strict-DD orders dominant NEW advances, with epsilon-uniform upper bounds

For a positive probability nu on the FOUR rows, write

    V(nu)=H^T[diag(nu)-nu nu^T]H.

Its six complete-edge directions have two coordinates of magnitude1
and one zero. Direct pairing as in269/431 makes V strictly row
diagonally dominant; for example its first slack is

    2min(nu0 nu3,nu1 nu2)+2min(nu0 nu2,nu1 nu3)>0.

Also V_ll=Var_nu H_l<=1/4. Hence each row has

    sum_j |V_lj|<=2V_ll<=1/2.                    (2)

For Hess F(y)=sum_j c_j V(A^j(y)), the same strict DD and the
upper bound1/2 hold. The entire row-log segment between y and y+h
lies in a fixed compact convex hull of the original honest row box.
U is defined on that whole hull, regardless of whether the segment
is produced by a bare input. Positive compactness therefore gives
a fixed lower row-DD slack sigmaU>0 on it.

The actual force increment is EXACTLY

    F1_l-F0_l=[integral_0^1 Hess F(y+t h)dt]_(l,.) h.

In particular, if |h_l|=||h||_infinity and h!=0,

    sign(F1_l-F0_l)=sign h_l,
    sigmaU |h_l|<=|F1_l-F0_l|<=|h_l|/2.          (3)

For the actual CURRENT-model future root clock retain

    delta_l=xi_bar_l-xi_current_l
       =-2atanh[2epsilon(E_(nu_h) H_l-E_r H_l)],
    nu_h,i=r_i exp(-(Hh)_i)/E_r exp(-Hh).

Its row derivative from431 is

    partial_j delta_l
       =4epsilon V(nu_h)_lj/
              [1-4epsilon^2(E_(nu_h)H_l-E_rH_l)^2].

The denominator is at least15/16. Along the compact t h segment,
V(nu_(t h)) has fixed positive row-DD slack sigmaR>0. Thus a
dominant l satisfies the SAME signed advance, and every l satisfies
the following upper bound without a dominance requirement:

    sign delta_l=sign h_l for a nonzero dominant h_l,
    |delta_l|>=4epsilon sigmaR |h_l| for that l,
    |delta_l|<=(32/15)epsilon ||h||_infinity.      (4)

All tied dominant axes are included. Proportional selected roots
have delta_l=0 directly, so a nonzero actual dominant step cannot
select such a root. No contrast is divided out.

For a physical root ratio, half lies between the posterior extremes
and their range is at most tau<=2epsilon. The SAME-model ordinary
force derivative is therefore

    3/16<=E_c[Theta(1-Theta)]<=1/4.              (5)

All scalar endpoints and their interval here are physical, by431.
Combining(4),(5) with the definition in(1) proves, for dominant l,

    sign(Fbar_l-F0_l)=sign h_l,
    |Fbar_l-F0_l|>=(3/4)sigmaR |h_l|,

and for EVERY l,

    |Fbar_l-F0_l|<=(8/15)||h||_infinity,
    |F1_l-F0_l|<=||h||_infinity/2.               (6)

These are TWO genuinely different force advances from the SAME F0.
The DD assertion is the specifically four-row sign/domain input.
The upper Lipschitz bounds are not by themselves a row-count theorem.

## 3. The crossing domain and its force-size price

Define the actual force-crossing event for l,n by

    Cross_l,n: min(F0_l,Fbar_l,F1_l)<=0
                                <=max(F0_l,Fbar_l,F1_l).  (7)

This includes a zero force and, in particular, opposite signs of
the frozen FUTURE and coherent NEXT forces. If h=0 then both
advances are zero; (7) forces all three values to be0.

At a DOMINANT NEW l, (3),(6) order both advances in the same
direction. On(7) each of the three force magnitudes is at most
(8/15)|h_l|. Thus after removing these cheaply priced crossings,
current, frozen-future and coherent-next selected ordinary forces
all have the SAME strict sign, and they advance in the selected
new-step direction. No sign of the whole reset follows yet.

There is also a useful estimate for ALL roots, without selecting a
dominant axis. From(6), every pair of the three values differs by
at most

    Lcross ||h||_infinity, Lcross=1/2+8/15=31/30.

If0 lies between their minimum and maximum, each absolute value is
bounded by their range. Therefore on(7), for every root,

    max(|F0_l|,|Fbar_l|,|F1_l|)
                          <=Lcross ||h||_infinity.       (8)

This last cheap estimate only uses Lipschitz continuity. It could
hold for other finite centered-label constructions. Its application
does not constitute a four-row threshold proof. DD supplies the
additional ordered signed domains in the dominant case.

## 4. The NEW-model true OLD column kinetic carries two epsilon factors

This step uses the NEXT coherent model L_(l,n+1), not the current
frozen model, and its TRUE OLD input z_n. Let alpha_plus,g be its
coherent current factor at z_(n+1). The same denominator identity
as431, with Rplus=a_n/a_(n+1), gives its factor at z_n:

    beta_old,g=alpha_plus,g/B_g,
    B_g=E_(rho_l,g)(1/Rplus_i).

The fixed conditional target weights rho_l,g are those of the SAME
lift; no component state has been chosen afresh. Since
1/Rplus is one raw scalar times exp(Hh), its OLD-current scalar
root gap is exactly

    chi_l=log(beta_old,+/beta_old,-)
                      -log(alpha_plus,+/alpha_plus,-)
       =-2atanh[2epsilon E_(r exp(Hh)/E_r exp(Hh)) b_l].  (9)

The raw scalar cancels in this ratio only. Differentiate(9) along
t h and use(2). This yields, for EVERY l,

    |chi_l|<=(32/15)epsilon ||h||_infinity.       (10)

For a dominant l it also has sign opposite h_l, by the same strict
DD argument. The sign is not needed for the following upper bound.

Along the physical scalar interval between these two ratios, the
NEXT fixed model's posterior range is at most tau<=2epsilon.
Its centered log-denominator derivative thus has c norm at most
range/2<=epsilon. Integrating it on the SAME model interval gives

    ||Pi_c(log Y_next,current-log Y_next,old)||_c
          <=epsilon |chi_l|
          <=(32/15)epsilon^2 ||h||_infinity.

Consequently the EXISTING NEXT column kinetic is bounded by

    Kcol_(l,n+1)
       <=(512/225)epsilon^4 ||h||_infinity^2.     (11)

This is stronger than a bare O(epsilon^4) compact bound: it vanishes
with the TRUE new row increment even if an earlier incoming row
velocity was large. It uses the new model at its true OLD input,
not a frozen-current profile, an arbitrary lag or a row-EVEN metric.
Proportional NEXT models have identical projective outputs and
zero column kinetic directly; all inequalities remain valid.

## 5. The crossing whole reset and combined supply are small next storage

The normalized scalar argument of328 supplies one fixed CV<infinity
such that |V_l''|<=CV on every interval between a coherent current
root ratio and its own balanced ratio, for ALL actual models and
all0<epsilon<=epsilon0. Both endpoints have the uniform normalized
margin proved there. This is a FIXED-model scalar bound, including
shrinking physical intervals; no C2 model extension is assumed.

For the NEXT model at its actual current input, ordinary force is
epsilon F1_l. Equation(5) gives distance to its own balanced ratio
at most (16/3)epsilon |F1_l|. Since V=V'=0 at that minimum,

    V_(l,n+1)<= (128CV/9)epsilon^2 F1_l^2.

At a proportional root V=0 directly. Together with(8),(11), on
Cross_l,n the complete NEXT storage obeys

    E_(l,n+1)<=Cstar epsilon^2 ||h||_infinity^2,
    Cstar=(128CV/9)Lcross^2+(512/225)epsilon0^2.   (12)

CV,Cstar and epsilon0 are independent of n, original starts and
the eventual smaller epsilon choice. The force-crossing price has
not replaced V by an unnormalized target potential or merely its
leading epsilon-limit approximation.

Keep the LITERAL431 definitions, with H>=0 at its own model,

    Reset_l,n=E_(l,n+1)-H_Ln(Y_barfuture,Y_current),
    Supply_l,n=Port_l,n+Reset_l,n
             =E_(l,n+1)-H_Ln(Y_unforced,Y_current).

Thus, without assigning a favorable model-reset or Port sign,

    max((Reset_l,n)_+,(Supply_l,n)_+)
                           <=E_(l,n+1)
                           <=Cstar epsilon^2 ||h||_infinity^2
                                  on Cross_l,n.          (13)

The negative328 Port Bregman was NOT used to pay(13). In particular
this remains compatible with the honest plateau356, where Port and
that Bregman vanish while Reset is positive. The needed NEXT
conditional information in the following section need not vanish.

## 6. The velocity price is the SAME exact NEXT physical conditional loss

Use the ORIGINAL fixed crossratio contrast

    Gamma=max_(i,k) max_j(Kkj/Kij)/min_j(Kkj/Kij)>=1.

Comparing row denominators at two positive inputs gives
max Rplus/min Rplus<=Gamma, so the range of Hh is at most logGamma.
For0<=t<=1 the probability r_t proportional to r exp(-tHh)
satisfies r_t,i>=r_i/Gamma. The minimum-variance formula therefore
gives Cov_(r_t)>=Cov_r/Gamma as quadratic forms. Taylor integration
of the ORIGINAL row Jensen yields

    Jplus=log E_r Rplus-E_r log Rplus
          >=Var_r(Hh)/(2Gamma)
          >=rmin ||h||_2^2/(2Gamma).             (14)

The last step uses H^T H=I,H^T ones=0 and rmin=min_i r_i>0.
There is no unbounded raw R factor in(14).

For completeness the global information constant in403 is literal.
At the actual future input let pi_next,i be the original conditional
row laws. Their likelihood ratios lie in[1/Gamma,Gamma]. Choosing
any row k gives the common-reset decomposition

    pi_next,i=(1/Gamma)pi_next,k
                        +(1-1/Gamma)pi_next,i'.

For Gamma>1 each residual is a probability. KL joint convexity and
data processing bound this channel's KL contraction by1-1/Gamma.
Apply it to r and splus=rRplus/E_rRplus. The two physical joints
r*pi_next and splus*pi_next have posteriors A_next and A_current.
Their exact column/conditional KL chain proves

    Jplus=KL(p_next||t_n)+Dplus_(n+1),
    Dplus_(n+1)=sum_j p_next,j KL(A_next^j||A_current^j)
               =D_Psi(p_next,p_current)>=Jplus/Gamma,
    t_n=normalize[c exp(v_n)].                  (15)

Combining(14),(15) gives the original-unit observer

    ||h||_2^2<=Cobs Dplus_(n+1),
    Cobs=2Gamma^2/rmin.                          (16)

When Gamma1, all actual projected row increments and relevant
comparisons are zero directly. This case requires no division by
a zero contrast or a nontrivial conditional observer.

Equations(13),(16) prove the requested UNIFORM small crossing price

    max((Reset_l,n)_+,(Supply_l,n)_+)
                  <=Cstar Cobs epsilon^2 Dplus_(n+1)
                               on Cross_l,n.             (17)

For ANY prescribed fraction eta>0 choose the SINGLE lift parameter

    0<epsilon<=min(epsilon0,sqrt[eta/(Cstar Cobs)]).

Then(17) is at most eta Dplus at EVERY honest time and every original
start, not merely at finitely many selected crossings. The choice
is made once from the original model, targets and eta.

The exact canonical-work occurrence is important. Our bare p_n is
the actual p_(n+1) in the rank-free logmean ledger192. Its next
loss is EXACTLY

    Lcanonical_(n+1)
          =Jeff(c,p_next)/2+Dplus_(n+1).

It occurs in Ecanonical_(n+2)-Ecanonical_(n+1)
=Tcanonical_(n+1)-Lcanonical_(n+1). Thus(17) may consume a chosen
fraction of THAT SAME next conditional term once. It supplies no
new loss, no assumed finite sum, and no payment for signed T.
The reverse conditional, Irow, row-log DU and fixed-c target-metric
work are not renamed Dplus.

## 7. The finite crossing reduction and the remaining signed domains

One may select a dominant NEW l at each actual step, including ties,
and apply(17) to its crossing terms. Alternatively average all three
actual cuts. Since each uses the SAME full Dplus and the coefficient
is1/3, the entire crossing contribution satisfies on every honest
finite block

    sum_n (1/3)sum_l 1_(Cross_l,n)*(Supply_l,n)_+
                           <=eta sum_n Dplus_(n+1).       (18)

The identical assertion holds with Reset_+ in place of Supply_+.
These are ALTERNATIVE allocations of the same retained term; if
both costs are separately retained, their sum costs2eta Dplus and
epsilon must be chosen accordingly. No three-cut budget is copied.

In the exact431 averaged root ledger, discard only the upper-bounded
crossing supplies. Its remaining finite-block inequality is

    sum_n Loss_avg,n
      <=E_avg,e-E_avg,T+eta sum_n Dplus_(n+1)
         +sum_n (1/3)sum_l 1_(not Cross_l,n)*Supply_l,n.   (19)

There is ONE storage endpoint. The next conditional sum remains the
same canonical budget, and all noncrossing supplies have their true
whole reset, target, lag, column marginal and signs. At a selected
dominant NEW l in that remaining set, DD says that the three ordinary
force signs agree and their two advances follow h_l. How that signed
structure pays the noncrossing outward/inward/return work is still
UNPROVED; (19) alone does not make either conditional sum finite.

The cheap crossing price did not itself use a uniquely four-row
obstruction: Lipschitz continuity and positive conditional floors
could give such a price for other finite centered-label families.
The specifically <=4 strict-DD geometry is needed in a further
ACTUAL signed-work bound, not claimed as a consequence of epsilon
smallness. Positive crossings have now been assigned an arbitrarily
small genuine same-loss fraction, rather than an unallocated finite
C or a constant at each phase switch. Nothing is charged merely for
the number of crossings or returns.

All original targets, initialization, raw history, factors, auxiliary
and margins remain those of431. There is no new numerical, solver,
CAS/compiler execution, standalone publication, Lean claim or frozen-
source/README edit. Universal <=4-direction convergence and the
necessary-five-direction theorem remain ACTIVE and OPEN.
