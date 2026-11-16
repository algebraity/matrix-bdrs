# An exact binary velocity-information balance and its missing global budget

Agent2, 2026-11-16 UTC. Complete before-use derivation. This is a
re-expression of the SAME-model [conditional information identities](../threshold_jump_energy/ROW_CONDITIONAL_INFORMATION.md),
with a direct sufficient all-time budget and an explicit guard against
proving that budget from diagonal monotonicity alone. It introduces no
new decreasing energy, periodic exclusion, query, or unconditional
convergence theorem.

## 1. Fixed physical normalization and actual time indices

Fix finitely many positive ratios `k_j`, positive column probabilities
`c_j` summing to one, and `rho>0`. Let `a=rho/(1+rho)` and

    P_j(t)=k_j exp(t)/(1+k_j exp(t)), p(t)=sum c_j P_j(t),
    Y(t)=sigma(t)=t+log(rho)-logit(p(t)), f(t)=t-Y(t).

Then `logit(p(t))=log(rho)+f(t)`. The actual scalar map is

    F(x,y)=rho sum c_j(1+k_j y)/(1+k_j x)^2
                  /sum c_j k_j(1+k_j y)/(1+k_j x)^2.

For positive scalar histories set `t_(n+1)=log F(exp(t_n),exp(t_(n-1)))`.
For each step `n` write

    d_n=t_n-t_(n-1), v_n=Y(t_n)-Y(t_(n-1)),
    delta_n=t_(n+1)-2Y(t_n)+Y(t_(n-1)).

Thus `delta_n=d_(n+1)-v_n+f(t_n)`. Distinguish the INPUT
velocity `d_n` from the OUTPUT velocity `v_n` throughout.

Use the positive row conditionals and the same moment products

    pi_0^t(j)=c_j P_j(t)/p(t),
    pi_1^t(j)=c_j(1-P_j(t))/(1-p(t)),
    kappa_i(t,u)=sum_j pi_i^t(j)^2/pi_i^u(j).

Finite Cauchy gives `kappa_i>=1`. The actual map obeys
`delta=log(kappa_1)-log(kappa_0)`. Put

    K(t,u)=a log(kappa_0)+(1-a)log(kappa_1),
    K_r(t)=KL_Ber(a || p(t)),
    C(t)=a KL(pi_0^star || pi_0^t)
                         +(1-a)KL(pi_1^star || pi_1^t).

The balanced scalar `t_star` is the unique point `p(t_star)=a`.
All terms remain defined for constant physical ratios as well.

## 2. Exact elimination of the two moment products

For one step let `t=t_n`, `u=t_(n-1)`, `s=t_(n+1)`, `p=p(t)`,
`q=p(u)`, `v=Y(t)-Y(u)`, and `d=s-t`. The accepted common-column
identity is

    p exp(-v) kappa_0+(1-p)kappa_1
                                    =q exp(-v)+1-q.       (1)

Set `D=q exp(-v)+1-q`. Since `kappa_1=exp(delta)kappa_0`
and `delta=d-v+f(t)`, the odds identity in Section1 gives

    (1-p)exp(delta)=p exp(-v) exp(d)/rho,
    kappa_0=rho D/[p exp(-v)(rho+exp(d))].                (2)

All denominators are strictly positive, so no case is discarded.
Define the fixed-target convex function

    H_a(w)=log(1-a+a exp(w))-a w,
    psi_a(d)=H_a(-d)=log(1-a+a exp(-d))+a d,

and the incoming term

    L(t,u)=log(1-p(u)+p(u)exp(-v))+a v.                   (3)

This incoming term need not be nonnegative. Taking logarithms in(2),
using `K=log(kappa_0)+(1-a)delta`, and substituting
`psi_a(d)=log(rho+exp(d))-(1-a)d-log(1+rho)`, gives exactly

    K(t,u)+psi_a(s-t)=K_r(t)+L(t,u).                     (4)

Indeed the remaining static expression is
`-log(p)+log(a)+(1-a)f(t)=KL_Ber(a||p)`. Thus(4) is an
identity of the actual physical step, not an inequality for an
independent forcing term.

The same calculation can be expressed entirely through the fixed
convex function `H_a`:

    K_r(t)=H_a(f(t)),
    L(t,u)=H_a(f(u)-v)-H_a(f(u)).                        (5)

These formulas involve the same target parameter `a`; replacing it
by the current row mass would change the identity.

## 3. Exact all-block balance, including every boundary term

Let `H_n` be the positive row-normalized powered conditional matrix
from the linked proof, with target row masses `(a,1-a)`, and let
`m_n` be its column marginal. Its actual column projection is
`B(t_(n+1))`, where `B_0j(t)=c_j P_j(t)` and
`B_1j(t)=c_j(1-P_j(t))`. Write

    D_n=KL(c || m_n)>=0, L_n=L(t_n,t_(n-1)).

The already established exact information balance is

    C_(n+1)-2C_n+C_(n-1)=K_n-K_r(t_(n+1))-D_n.          (6)

Define a bounded-on-compact boundary expression

    Z_n=K_r(t_n)+psi_a(d_n)+C_n-C_(n-1).                (7)

It need not be a nonnegative energy. Combining(4) with(6), without
dropping or shifting any term, proves

    Z_(n+1)-Z_n+D_n=L_n-psi_a(d_n).                    (8)

Consequently every finite block `n=l,...,N` satisfies

    sum_(n=l)^N D_n
       =sum_(n=l)^N [L_n-psi_a(d_n)]+Z_l-Z_(N+1).      (9)

Equivalently, if the next input velocity is retained instead, the
boundary on the right is
`K_r(t_l)-K_r(t_(N+1))-[C_(N+1)-C_N-C_l+C_(l-1)]`.
This is the same identity. A return to the same side of the fixed
point does not make either boundary vanish. For an exact periodic
word both do vanish, but that special case is not required below.

## 4. A complete conditional route to SAME-original convergence

Every positive scalar orbit enters the compact interval
`[rho/k_max,rho/k_min]`; all the functions in(7) are continuous
there. Hence `Z_n` is uniformly bounded along the tail. Suppose,
as an ADDITIONAL unproved hypothesis for this actual orbit, that

    sup_(N>=l) sum_(n=l)^N [L_n-psi_a(d_n)] < infinity.  (10)

Equation(9) then bounds all partial sums of the nonnegative `D_n`.
Thus `sum D_n<infinity` and `D_n->0`.

There is a direct same-step consequence that needs no inverse
diagonal, no lower bound on `Y'`, and no separate forcing-decay
premise. Column normalization gives the exact KL identity

    D_n=KL(B(t_(n+1)) || H_n).

Split this matrix KL by its two row marginals. Since `H_n` has row
masses `(a,1-a)` while `B(t_(n+1))` has row masses
`(p(t_(n+1)),1-p(t_(n+1)))`, finite conditional KL nonnegativity
gives

    D_n>=KL_Ber(p(t_(n+1)) || a).                       (11)

For completeness, each row contributes its row mass times the KL
of its normalized positive row, plus the scalar marginal term;
summing is exactly(11). It follows that `p(t_n)->a`. The function
`p` is strictly increasing even if all ratios coincide: its derivative
is `sum c_j P_j(t)(1-P_j(t))>0`. Compactness and uniqueness of
`p(t_star)=a` therefore give `t_n->t_star`.

The accepted exact scalar reduction and its SAME-original transfer
then imply convergence of the original positive-input matrix
iteration, with positive scaling factors and both prescribed
equal-total marginals. Common mass normalization of `c` leaves
the scalar map unchanged. Hypothesis(10) has NOT been proved for
all physical histories. This section is a conditional convergence
criterion covering aperiodic histories as well as periodic ones.

## 5. A diagonal-only cyclic shortcut is false

The relation `0<=Y'<1`, or even knowing that `Y` is the diagonal
of a positive physical model, does not justify the cyclic estimate
`sum L_n<=sum psi_a(d_n)` for arbitrary state words. Here is an
exact two-column guard:

    k=(1/256,256), c=(1/2,1/2), rho=1/100,
    x_0=1,x_1=2, repeated cyclically.

For its actual physical diagonal `T(x)=exp(Y(log x))`, exact
rational calculation gives

    p(1)=1/2, p(2)=22187/44118,
    T(1)=1/100, T(2)=21931/1109350.

The exponential of the two-step sum of the incoming terms is

    product [1-p_prev+p_prev*T_prev/T_current]
                                      =66049/58824>11/10.

The corresponding exponential of `sum psi_a(d_n)` is

    (1-a+a/2)(1-a+2a)=10251/10201<101/100.

Their exact difference is `70761025/600063624>0`. The terms linear
in velocities cancel in both cyclic sums. This word has NOT been
asserted to satisfy the actual recurrence, and the positive
two-column model itself converges. It shows precisely why any
proof of(10) must exploit actual transitions or additional
same-kernel constraints, rather than only the physical diagonal
and a generic convex rearrangement assertion.

## 6. Relation to the rejected Jensen energies and the open gap

No new pointwise energy should be inferred from(8). Define
`V_0(t)=sum c_j log(1+k_j exp(t))-a t`. Since
`C(t)=V_0(t)-V_0(t_star)-K_r(t)`, one obtains the exact identity

    L_n-psi_a(d_n)
      =J(exp(t_n),exp(t_(n-1)))-psi_a(d_n)
                                      -(C_n-C_(n-1)),  (12)

where

    J(x,y)=log(sum c_j(1+k_j y)/(1+k_j x))
                         -sum c_j log((1+k_j y)/(1+k_j x)).

To verify(12), use `f(t_(n-1))-v_n=f(t_n)-d_n` in(5) and
expand the logarithms; the scalar factor `exp(-d_n)` cancels
inside this projective Jensen gap. In particular this reduction
does not revive either already refuted energy `V_0+J` or the
fixed-row kinetic energy `V_0+psi_a`.

There is an even shorter equivalent one-step form. Substitute
`L_n=J_n-(C_n-C_(n-1))` from(12) in(4), then in(6), and use
`V_0=C+K_r+constant`. The result is exactly

    V_0(t_(n+1))-V_0(t_n)+psi_a(d_(n+1))+D_n=J_n.       (13)

Here `psi_a(d_(n+1))` is precisely the minimizing projective
row-barrier divergence between the CURRENT and NEXT row directions.
Thus(13) is also the two-row/time-index specialization of the
[projective Bregman work law](../../general/two_reversible_row_metrics/PROJECTIVE_BREGMAN_WORK.md).
It is an exact re-expression of that work law, not an independent
new mechanism. Its input-versus-output velocity form can still be
used to state precisely which block comparison is missing.

The remaining question is the bounded signed cumulative difference
in(10) for ACTUAL histories. Neither positivity of the individual
conditional information terms, the existing paid-turn identity,
the fixed-current Hankel sign ordering, nor the false arbitrary-word
cyclic shortcut supplies that budget. No period bound, universal
two-row theorem, solver cut or production-query change is claimed.
