# A weak fixed binary kernel contracts its input-fibre and one-sided Jensen storage

Agent2, 2026-11-18 UTC. Complete private proof BEFORE use. Root
requested ONE fixed-model proof after the scalar calibration234 and
the weak-root431/328 work. This establishes a NEW unforced comparison
for the EXISTING scalar input-fibre potential Pi and its TRUE
one-sided half-row Jensen term. It does not borrow411's loss for the
different COLUMN storage, change original targets, or assert moving-
model/reset/Port signs. Proportional models are expressly outside
the energy's continuity assertion. No mathematical runtime is used.

## 1. Fixed half-root data and the physical comparison domain

Let L>0 have TWO rows and finitely many columns, with the SAME
fixed positive probability column target c and row target(1/2,1/2).
The model is NONPROPORTIONAL. Write

    k_j=L0j/L1j, ell=min_j k_j,
    d=log(max_j k_j/ell)>0,
    D_j(xi)=exp(xi)L0j+L1j,
    Theta_j(xi)=exp(xi)L0j/D_j(xi).

The genuine ordinary root row-factor ratio at a positive input z is
xi(z)=log[(L1 dot z)/(L0 dot z)]. Its image is the open interval

    I_L=(-log max k,-log ell), of length d.

Every such ratio has min Theta<1/2<max Theta. Use a compact family
of positive L with common bounds0<Lmin<=Lgj<=Lmax, allowing d to
approach0 but never assigning this scalar energy to a proportional
model. Fix an upper bound D>=1 for d on this family.

The current xi and genuine lag q are ordinary ratios at inputs in
one fixed positive compact normalized input set Z. Their ordinary
column profiles, up to a common factor, are

    Y(xi)_j=c_j/D_j(xi), Y(q)_j=c_j/D_j(q).

This row gauge is only a representative of each projective profile.
Its common factors cancel in all later scalar ordinary ratios.
They are not newly initialized component states.

At any real xi, normalize the two row factors to sum1. The resulting
denominator entries lie in[Lmin,Lmax], so normalized Y(xi) has the
uniform component floor

    betaY=cmin*Lmin/Lmax>0, cmin=min_j c_j.

Thus the positive unforced input Y(xi)^2/Y(q), after normalization,
has component floor at least betaY^3: its individual entries are at
least betaY^2 and their sum is at most1/betaY. This supplies a fixed
positive unforced-input box independently of d,xi,q. It is not a
claim that the original input box maps into itself.

For t_j=log(k_j/ell)/d, min t=0,max t=1 and

    omega=-(xi+log ell)/d,
    Theta_j(xi)=sig(d(t_j-omega)).

Exactly as in328, the positive component floors of the actual and
unforced inputs imply a uniform omega margin from0 and1. The own
balanced ratio xi_star also has such a margin, because c is positive
and sig' has a positive lower bound on[-D,D]. Choose one compact
normalized domain with all these margins, including intervals from
xi_star to current and to unforced ratios. Only scalar derivatives
at fixed L are used; min/max columns are not differentiated.

## 2. The true scalar input-fibre potential has inverse-square curvature

The original fixed-target reverse projection is

    phat_j=c_j/B_j, B_j=1+mu(Theta_j-1/2)>0,
    sum_j c_j(Theta_j-1/2)/B_j=0.

It is the unique positive-support solution, with sum c/B=1. Define
the ordinary row potential and the SAME input-fibre potential of241
by

    Prow(xi)=sum_j c_j log D_j(xi)-xi/2-min,
    Pi_L(xi)=Prow(xi)+KL(c||phat(xi)).            (1)

Their own balanced reference is xi_star, where E_c Theta=1/2,
mu=0 and Pi=Pi'=0. We rederive the scalar derivative to keep units
explicit. Put X=Theta-1/2 and s=1/4. The projection moment gives
E_c X=mu E_phat X^2. Differentiating the projection value gives

    d_xi KL(c||phat)=mu E_phat[Theta(1-Theta)]
                    =mu[s-E_phat X^2].

Adding Prow'=E_c X therefore proves EXACTLY

    Pi_L'(xi)=mu/4.                              (2)

This is not the existing COLUMN-chord derivative C_xi(mu).

To quantify curvature use the smooth normalized projection

    G_j=[sig(d(t_j-omega))-1/2]/d,
    u=d*mu,
    sum_j c_j G_j/(1+uG_j)=0.                   (3)

At d0 the extension is G_j=(t_j-omega)/4. On the compact normalized
domain, extreme G values have opposite signs with fixed magnitudes.
The support-positive multiplier u is uniformly bounded, and
1+uG>=cmin. Its scalar implicit derivative has a strict nonzero
denominator, as328 proves directly. Hence the branch is smooth in
normalized data, including d0, and its finite derivatives are bounded.

For completeness, direct implicit differentiation gives

    -partial_omega u
       = [sum_j c_j sig'(d(t_j-omega))/(1+uG_j)^2]
           /[sum_j c_j G_j^2/(1+uG_j)^2]>0.       (4)

The ratio has positive lower and finite upper bounds on the compact
normalized domain. Its denominator stays positive because min t=0,
max t=1; its numerator is strictly positive. Equations(2),(3) and
partial_xi=-(1/d)partial_omega imply fixed constants a,b>0 with

    a/d^2<=Pi_L''(xi)<=b/d^2                   (5)

on all required current/star and unforced/star intervals, uniformly
for every nonproportional model of the family. These constants may
depend on c, L bounds and the input-box margins, not on d itself.
The normalized extension was used only to obtain constants; no
continuous Pi model-value or inverse is asserted at d=0.

## 3. The actual two-input unforced response has derivatives of order d squared

The genuine same-model unforced bare input is projectively

    zhat_j=Y(xi)_j^2/Y(q)_j
           =c_j D_j(q)/D_j(xi)^2.

Let its ordinary row-factor ratio be

    Xi(xi,q)=log[(L1 dot zhat)/(L0 dot zhat)].      (6)

This is the exact two-input BDRS comparison, not Xi(2xi-q) or a
fictitious independent row recurrence. In particular

    Xi(xi_star,xi_star)=xi_star.                 (7)

Indeed L0 dot Y(xi_star)=exp(-xi_star)/2 and
L1 dot Y(xi_star)=1/2, so Y(xi_star) is an ordinary fixed profile.

We include the elementary likelihood/TV estimate. For probabilities
P,Q with positive likelihood ratio in[a,b], a<=1<=b, the chord
bound for the convex absolute value gives

    TV(P,Q)<= (b-1)(1-a)/(b-a).

If b/a<=R, maximizing the right side with b=Ra and using
Ra+1/a>=2sqrt(R) gives

    TV(P,Q)<=(sqrt(R)-1)/(sqrt(R)+1).

At R1 both distributions coincide directly. For the two conditional
row laws pi_g,j=Lgj zhat_j/(Lg dot zhat), the likelihood spread is
exactly exp(d). Hence

    TV(pi_0,pi_1)<=tanh(d/4)<=d/4.              (8)

Also range Theta(xi)<=d/4 for ANY real xi, by the global1/4
Lipschitz bound on sig. The same holds for Theta(q). Thus every
expectation difference of either test under pi_0,pi_1 is at most
d^2/16 in absolute value. Direct differentiation of(6) uses

    partial_xi log zhat_j=-2Theta_j(xi),
    partial_q log zhat_j=Theta_j(q),

and proves

    0<=partial_xi Xi<=d^2/8,
    -d^2/16<=partial_q Xi<=0.                   (9)

The signs follow because pi_0/pi_1 and either Theta test increase
with k_j. The pair covariance identity makes their expectation
difference nonnegative. The magnitude estimates alone suffice for
the contraction proof. They hold at every positive zhat; no
unattained integration point is asserted to be an actual iterate.

Let e=xi-xi_star, l=q-xi and eplus=Xi(xi,q)-xi_star. Integrating
(9) from the balanced pair in(7) to the actual pair gives

    |eplus|<=d^2(3|e|+|l|)/16
            <=d^2(|e|+|l|)/4,
    eplus^2<=d^4(e^2+l^2)/8.                   (10)

The path stays inside I_L squared if desired; positivity of the
profile formulas actually makes(9) valid on all real pairs.

## 4. A complete finite contraction of the fibre/Jensen storage

Use the TRUE one-sided half-target row Jensen

    Jhalf(v)=log cosh(v/2),
    Efibre_L(xi;q)=Pi_L(xi)+Jhalf(q-xi).          (11)

It is the function already calibrated in234. For half targets only,
Jhalf=log(1+Khalf); it is NOT Khalf or the COLUMN-chord kinetic.
Its derivative curvature is

    Jhalf''(v)=1/[4cosh(v/2)^2].

Since current and lag ratios are physical, |q-xi|<=d<=D. Put
j=1/[4cosh(D/2)^2]>0. Equations(5),(11) give

    Efibre_L(xi;q)>=a e^2/(2d^2)+j l^2/2.       (12)

The same fixed L after its UNFORCED step has the genuine pair
(Xi(xi,q),xi). Its storage has upper bound

    Efibre_L(Xi;xi)
       <=b eplus^2/(2d^2)+(e-eplus)^2/8.         (13)

The Pi upper bound is legitimate because Xi is produced by the
positive unforced input whose common compact box was proved in
Section1. Its interval to xi_star is one of the normalized intervals
in(5). No extrapolated ambient model coordinates enter the proof.

For d<=1, applying(10) and (u-v)^2<=2u^2+2v^2 in(13) gives

    Efibre_L(Xi;xi)
      <=[(9+2b)/32]e^2+[(2b+1)/32]d^2 l^2.

Define the fixed finite constant

    C=max((9+2b)/(16a),(2b+1)/(16j)).

Together with(12) this proves the full finite UNFORCED bound

    Efibre_L(Xi(xi,q);xi)<=C d^2 Efibre_L(xi;q). (14)

Choose a positive dstar<=min(1,D,1/sqrt(2C)). Then every fixed
NONPROPORTIONAL model with0<d<=dstar satisfies

    Efibre_L(Xi;xi)<=Efibre_L(xi;q)/2,
    Loss_fibre:=Efibre_L(xi;q)-Efibre_L(Xi;xi)
                                    >=Efibre_L(xi;q)/2.   (15)

At the balanced pair both sides vanish. At every other physical
pair the loss is strictly positive, since(12) has zero only when
e=l=0. More generally dstar may be reduced once to make Cd^2 any
prescribed positive contraction factor below1.

## 5. How the actual weak roots meet this FIXED-model comparison

For the431 family, the genuine current/OLD original inputs are in
a fixed positive box, and the root kernels are uniformly positive
on the original compact row box for0<=epsilon<=1/8. Section1's
unforced box therefore applies to all three roots independently of
epsilon, index and original start. The projection constants a,b,j,C
can be selected once on the normalized domain.431 gives

    d_l<=2log[(1/2+epsilon)/(1/2-epsilon)].

One SINGLE sufficiently small fixed epsilon makes every CURRENT
NONPROPORTIONAL root satisfy(14),(15) on its honest actual current
and TRUE OLD inputs. The model is held fixed throughout its one
unforced comparison; it need not be constant across actual times.

This statement deliberately makes no automatic continuous extension
of Efibre to proportional models. Pi contains the reverse-projection
value KL(c||phat). At weak nonproportional ratios its normalized
moment constraint can retain a positive projection value even when
the unnormalized posterior spread tends to0. At an exactly
proportional root that constraint becomes trivial. Thus unweighted
Pi need not converge to the natural zero proportional value.
The uniform constants in(14) do not repair that model-value issue.

A rank-specific cut-selection or a separate proportional strategy
is therefore required before applying this energy to a moving
all-rank family. Root owns that separate argument. This source
does not choose new cuts, modify actual dominant axes or change
the original history to avoid a proportional model.

## 6. Units, actual forcing and the remaining work

The new unforced loss in(15) is PROVED for Efibre. It was not
imported from411, which uses the different matched COLUMN-chord
storage H=Vcolumn+column variance. The existing literal COLUMN
Port, model reset, negative328 Bregman and positive387 crossing
prices cannot simply be relabelled as losses or gains for Efibre.

If this energy is used in a later forced ledger, its own Port must
be the difference Efibre_L(xi_truefuture;xi_current)
-Efibre_L(Xi(xi_current,q_trueold);xi_current), and its own model
reset must compare THAT same frozen future value with the next
coherent model's Efibre. Direct subtraction then gives an exact
ledger with Loss_fibre, but no sign of either new remainder follows
from(14). The target, normal and moving-minimum terms in Pi retain
their original references and scalar241 interpretation.

In particular Pi may be O(1) as the contrast shrinks, while the
existing COLUMN potential is O(d^2). The epsilon-squared crossing
price387 for the COLUMN storage is not automatically a price for
this fibre storage. Any information allocation would have to be
derived in these units and the same physical conditional orientation.

Weak fixed-model contraction alone is generic binary geometry and
does not identify a necessary-five-row threshold. The original
<=4 Hadamard DD must still enter an ACTUAL moving-model/forced
finite-block inequality. No whole-reset cancellation, global energy
descent, original convergence, new targets/seeds or multiple loss
budget is asserted. All original raw profiles, auxiliary, matrix
history and marginals remain fixed. No numerical, solver/CAS,
compiler, Lean, standalone publication or frozen-source/README
edit occurs. The main theorem remains ACTIVE and OPEN.
