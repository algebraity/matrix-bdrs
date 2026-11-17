# A directed actual-energy work law for unequal target rows

Agent2, 2026-11-16 UTC. Complete analytic companion to the
[balanced global theorem](../balanced_logit_force_energy/GLOBAL_CONVERGENCE.md).
It proves descent of the SAME direct-logit-force energy for one
orientation of every actual jump at arbitrary positive row targets.
It does NOT prove convergence for unequal rows. The opposite-direction
excursion work is the remaining issue; no new restricted data family,
period series or numerical energy test is introduced.

## 1. Exact shifted response and actual energy

Fix any positive two-row finite-column kernel and positive equal-total
prescribed marginals. Normalize column masses to probabilities for the
following scalar analysis. Set

    rho=r0/r1>0, ell=log(rho),
    p(t)=sum_j c_j*k_j*exp(t)/(1+k_j*exp(t)),
    phi_ell(t)=logit(p(t))-ell.

The unique balanced scalar `t_star` solves `phi_ell(t_star)=0`.
For nonconstant ratios, put `alpha(t)=phi_ell'(t) in(0,1)`.
The actual current and lag raw log states `t,u` have

    G=phi_ell(t), v=t-u, Y=G-v,
    H=logit(alpha*L(G+ell)+(1-alpha)*L(Y+ell))-ell,
    d=t_next-t=-H, L(z)=exp(z)/(1+exp(z)).        (1)

This is the exact physical probability-mixture formula, since
`G+ell=logit(p(t))`. The force, its derivative and both mixture
arguments all come from the SAME column measure. The target shift
does not change the derivative or its strict physical curvature
bound. Define

    W_ell(t)=integral_(t_star)^t phi_ell(s) ds>=0,
    E_ell(t,u)=W_ell(t)+(t-u)^2/2.

The sharp physical envelope from the balanced reduction, whose proof
uses only the force derivative, remains valid after the constant
shift: for every actual nonzero displacement,

    W_ell(t+d)-W_ell(t)
       <G*d+J_alpha(|d|),
    J_alpha(D)=integral_0^D log(1-alpha+alpha*exp(s)) ds. (2)

No global descent is asserted for this energy at all unequal-row
pairs. The directed conclusion below is the precise statement.

## 2. Retain the entire feasible shifted domain

Fix `H>0`, `0<alpha<1` and a real `ell`. Solving(1) for the
other force argument gives

    Y_ell(G)=logit([L(H+ell)-alpha*L(G+ell)]/(1-alpha))-ell.

Its feasible domain is the open interval where the logit argument
lies strictly between zero and one. It contains `G=H`, with `Y=H`.
Its actual derivative is

    Y_ell'(G)=-alpha*L'(G+ell)
                              /[(1-alpha)*L'(Y_ell(G)+ell)]<0.

The scalar comparison objective is

    f_ell(G)=(G-Y_ell(G))^2+2GH-H^2.

For `G<=0`, the strict probability mean puts `Y_ell(G)>H`, so

    f_ell'(G)=2(G-Y_ell)*(1-Y_ell')+2H<0.

For `G>=H`, it puts `Y_ell<=H`, giving `f_ell'>=2H>0`.
Because the feasible domain is an interval containing H, every
feasible exterior point has a strictly improved feasible point in

    0<G<H<Y_ell(G).                             (3)

When a negative G is feasible, zero and a small positive
neighborhood are feasible too. At the other end, H and a small
neighborhood below it are feasible. Thus no missing endpoint or
assumed global inverse domain is hidden in this reduction. It does
not use a concavity assumption on shifted logistic inputs.

## 3. Compare a nonnegative target shift with the balanced case

Assume `ell>=0` and keep one feasible triple(3). Hold its two
force arguments G,Y fixed while varying a temporary shift `tau`:

    B_tau(G,Y)=logit(alpha*L(G+tau)
                             +(1-alpha)*L(Y+tau))-tau.

Let `p_tau=L(G+tau)`, `q_tau=L(Y+tau)` and
`r_tau=alpha*p_tau+(1-alpha)*q_tau`. Direct differentiation and
the exact probability-variance identity give

    d/dtau B_tau(G,Y)
      =-[alpha*(1-alpha)*(p_tau-q_tau)^2]
                                      /[r_tau*(1-r_tau)]<0. (4)

Every denominator is positive, and strictness holds because G<Y.
Since `B_ell(G,Y)=H`, equation(4) implies `B_0(G,Y)>=H`.
On the other hand `B_0(G,G)=G<H`, and `B_0(G,.)` is continuous
and strictly increasing. Hence there is a unique FINITE

    Y0 in(G,Y] with B_0(G,Y0)=H.                 (5)

This proves the unshifted feasibility that is required before using
the balanced inequality; it is not assumed. For ell>0, Y0<Y.
Since both differences from G are positive,

    (G-Y)^2+2GH-H^2
       >=(G-Y0)^2+2GH-H^2
       >2J_alpha(H).                           (6)

The last strict inequality is exactly the proved all-displacement
BALANCED scalar theorem, at the unchanged alpha,H and the newly
constructed feasible balanced pair G,Y0. Exterior points have a
strictly improved ordered point by Section2, so(6) holds for
EVERY feasible shifted G when ell>=0,H>0.

## 4. The directed physical work theorem and all sign guards

The simultaneous change

    (G,Y,H,ell) ->(-G,-Y,-H,-ell)

preserves the shifted mixture because `L(-x)=1-L(x)` and logit
changes sign on complementary probabilities. It preserves both
the square objective and `J_alpha(|H|)`. Thus(6) proves the
universal shifted scalar inequality whenever

    ell*H>=0,

with strictness when `H!=0`. At `H=0`, its equivalent original
quantity is exactly `-v^2/2`, independent of ell.

For nonconstant physical ratios, use `d=-H` in(1),(2). The actual
positive two-row step satisfies

    E_ell(t_next,t)-E_ell(t,u)<0                 (7)

whenever `ell*d<=0` and the pair is not the fixed pair. If `d=0`
but `v!=0`, the exact loss is `v^2/2`. If both vanish, (1) gives
`G=0`, so the pair is fixed. Constant-ratio models have a constant
scalar map and converge separately; they do not require the open
slope argument.

Explicitly, at `rho>1` ALL negative outgoing raw-log jumps pay
strict energy, regardless of the current/lag positions. At `rho<1`
ALL positive outgoing raw-log jumps pay strict energy. At `rho=1`
both orientations are covered, reproducing the global balanced
theorem. This proof never treats force and damping independently
and changes neither the original matrix nor its prescribed marginals.

## 5. The remaining unequal-row excursion budget

For an actual unequal-row history after its compact absorbing
prefix, split its steps into `ell*d<=0` and `ell*d>0`. Equation(7)
proves that the first group's energy changes are nonpositive and
strict off the fixed pair. No sign is established here for the
second group. A proof that their cumulative injection is paid by
the first group's losses or other SAME-kernel dissipation would
be a genuine next global argument; boundedness and alternating
directions alone do not prove that payment.

In particular this is not convergence of all unequal-row models,
an eventual one-sided assumption, a maximal period, or a replacement
for the actual excursion-work question. The earlier rho1000
logit-force calculation is only NON-DIRECTED numerical guidance:
no saved source or certified energy-increase receipt has been
located. That indication is not used in this proof and is not
reported here as an established counterexample to full descent.

No implementation calibration, solver call, numerical energy
search, full Lean binding, live-source edit or README change is
part of this analytic directed work law. Independent full reviews
and any exact controls are separate gates.
