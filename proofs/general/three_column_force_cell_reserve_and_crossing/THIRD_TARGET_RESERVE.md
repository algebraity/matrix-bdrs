# The third target mass supplies extra actual force-cell entropy loss

Root, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
This strengthens the published actual three-column force-cell theorem
f4198c25. Its kinetic functions, history and targets are unchanged.
The new reserve is derived from the existing damping, not added to it
a second time. Global switching work is still unproved. All independent
full mathematical gates are required before adoption. No mathematical
program, coefficient evaluation, solver, CAS or compiler is used.

## 1. SAME actual force-cell data and a sharper edge bound

Fix ANY strictly positive finite m-by-3 K and arbitrary positive
equal-total original targets. Commonly normalize both targets to
probabilities r,c and put alpha=min_a c_a>0. Keep the published
actual variables, for honest n>=3,

    v_next=v-g_next, f_next=p_next-c,
    g_next=Pi log(p_next/c), J_next=Jeff(c,p_next),
    Delta P=f_next dot v_next-DP,
    DP=D_Psi(p_next,p_current)>=0.

Every positive cumulative starting pair is allowed. No inverse of
gradPsi is used. Orient each next-force tree edge a->b from positive
force to negative force, with zero-force leaves handled by zero flows.
Its flow F, logarithmic gap d and weight w satisfy

    0<=F<=min(p_a-c_a,c_b-p_b),
    d=log(p_a/c_a)-log(p_b/c_b)>0, w=F/d,
    J_next=sum_edges w*d^2.

For F>0 let M_ab=c_a+c_b=1-c_l, where l is the third label.
Both endpoints have force magnitude at least F, so EXACTLY

    d>=log(1+F/c_a)-log(1-F/c_b)
      =integral_(c_b-F)^(c_b) M_ab/[t*(M_ab-t)] dt
      >=4F/M_ab.

The integration interval lies in(0,M_ab), since F<c_b and c_a>0.
The last inequality is t*(M_ab-t)<=M_ab^2/4. Consequently the
ENTIRE actual marginal domain satisfies

    0<=w<=M_ab/4=(1-c_l)/4<1/4.                  (1)

At F=0, w=0 and(1) is immediate. At p_next=c all flows and J
are zero. This is a bound on the same physical next-edge weight;
neither its target nor its marginal is replaced by a binary process.

## 2. The scalar damping has an exact uniform minimum

Retain beta=1/4, k(t)=beta*max(t,0)^2/2 and

    q_w(t)=k(t)-w*t^2/2, 0<=w<=beta.

For every real t and d>=0, define D_w(t,d)=q_w(t)-q_w(t-d).
We prove the sharper global inequality

    D_w(t,d)>=w*(beta-w)*d^2/(2*beta).           (2)

If t<=0, both arguments are nonpositive, so
D_w=w*(d^2-2t*d)/2>=w*d^2/2, which implies(2).
If t>=d, both are nonnegative, giving
D_w=(beta-w)*(2t*d-d^2)/2>=(beta-w)*d^2/2,
again implying(2). In the remaining interval 0<=t<=d the identity is

    D_w(t,d)
      =[(beta-w)*t^2+w*(d-t)^2]/2
      =(beta/2)*(t-w*d/beta)^2
                       +w*(beta-w)*d^2/(2*beta).

This proves(2), including w=0, w=beta and d=0, without a sign
assumption on the actual velocity. The lower bound is the exact
minimum in t; it is attained at t=w*d/beta.

At an actual edge, (1),(2) give the data-derived reserve

    D_w(t,d)>=c_l*w*d^2/2>=alpha*w*d^2/2.        (3)

The SAME edge velocity obeys t_next=t-d by the actual recurrence.
No derivative or monotonicity of the time-varying weight is assumed.

## 3. Full actual cell loss, with the reserve counted once

For ANY force-sign pattern sigma admissible for the NEXT marginal,
retain precisely the published six FIXED kinetic functions

    K_sigma(v)=sum_(a positive,b negative) max(v_a-v_b,0)^2/8,
    E_sigma=P(u)+K_sigma(v).

The published exact identity is

    Delta E_sigma=-J_next/2-DP-D_sigma,
    D_sigma=sum_edges D_w(t,d)>=0.

By(3), with each edge's own complementary label l,

    D_sigma>=(1/2)*sum_edges c_l*w*d^2
             >=alpha*J_next/2.

Thus define the genuinely nonnegative remainder

    Dhat_sigma=D_sigma-alpha*J_next/2>=0.

The strengthened exact same-branch identity is therefore

    Delta E_sigma
       =-(1+alpha)*J_next/2-DP-Dhat_sigma.        (4)

An edgewise stronger version keeps c_l separately and the sum of
the nonnegative remainders in(3). Equation(4) does not add a new
Jeffreys loss to the old D_sigma; it partitions that SAME damping.
Zero leaves, velocity zero crossings and p_next=c remain included.

For uniform original column targets, c_l=alpha=1/3 on every edge.
The coefficient of the SAME Jeffreys entropy is then 2/3 in(4),
instead of the original 1/2, with the same fixed kinetic functions.
This applies at every actual step of every positive m-by-3 kernel,
without small velocities, constant edge weights or a fixed pattern.

## 4. Exact cumulative consequence and the unpaid switch charge

Choose actual admissible sigma_n at each n with a fixed tie rule.
Keep the same-current-velocity switch work

    S_n=K_(sigma_next)(v_n)-K_(sigma_n)(v_n).

Equation(4) gives exactly

    Esel_next-Esel_current
      =S_n-(1+alpha)*J_next/2-DP_n-Dhat_(sigma_next),n.

Let V be the actual data-derived velocity bound after the honest
produced prefix. The published difference between canonical and
selected energies has endpoint range width5V^2/8. Therefore on
every honest finite block,

    sum T_n
      =sum S_n-(alpha/2)*sum J_next-sum Dhat_next
                                      +R_end-R_start,
    sum T_n<=sum S_n-(alpha/2)*sum J_next
                              -sum Dhat_next+5V^2/8.   (5)

All pattern changes, actual next marginals and the conditional-loss
orientation are retained. No sign, boundedness or summability of
sum S_n follows from(5). This is an additional explicit reserve
available to a future switch-work proof, not that proof itself.

The result uses the same original K, targets, arbitrary positive
pair and honest indices. Common target normalization does not
change the recurrence. Its entropy and potential use that same
normalization throughout. It supplies no new terminal, future-entry
hypothesis, arbitrary component target, independent edge history,
all-start general convergence, numerical radius or specialized Lean
certificate. Earlier frozen sources and README remain unchanged.
