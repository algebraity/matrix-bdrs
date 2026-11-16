# Exact two-row projective work and paid turns

Agent3, 2026-11-16 UTC. Complete finite-dimensional specialization of
the accepted [projective Bregman law](../../general/two_reversible_row_metrics/PROJECTIVE_BREGMAN_WORK.md).
This is an explicit form of that same work, not a new energy or a
complete-return theorem. The [binary information balance](../binary_velocity_information/PROOF.md)
is an equivalent complementary form. All quantities below use one fixed
physical two-row model.

## 1. Physical normalization and the canonical step

Let the positive row and column masses have common total R. Write
`a=r0/R`, `1-a=r1/R`, `rho=a/(1-a)`, and `E` for expectation under
the positive probabilities `c_j/R`. Use kernel rows `(k_j)` and `(1)`;
positive column scaling reduces any positive two-row kernel to this
form without changing its physical row recurrence or projective work.

At positive current x and previous y, let z=F(x,y) be the actual next
ratio. Put

`P_j=k_j*x/(1+k_j*x)`, `p=E P`, `V=E(P-p)^2`,
`h=y/x`, `q=z/x`, `tau=1/[1+p(h-1)]`.

All denominators are positive, `0<p<1`, and `V>=0`. It is strictly
positive exactly when at least two physical ratio values differ.

The current row representative is A=(x,1), and the previous one is
B=(y,1). The projective gauge from the linked proof gives
`B_hat=tau B`: indeed `A^T Hess(Phi)(A) B=R[1+p(h-1)]`.
Write the same normalized next row vector as `H_hat=s(z,1)`. The
normalization `sum_i r_i A_i/H_hat_i=R` implies exactly

`s=a/q+1-a > 0`.

For the positive column ratios in the projective work law one has

`pcol_j=(K^T B_hat)_j/(K^T A)_j=tau[1+(h-1)P_j]`,
`qcol_j=(K^T H_hat)_j/(K^T A)_j=s[1+(q-1)P_j]`.

They satisfy `E pcol=E(pcol*qcol)=1`, by the SAME physical update.

## 2. Work is an exact two-row covariance

The projective work W from the linked law satisfies

`W/R=E qcol-1=-Cov(pcol,qcol)`.

Both column ratios are affine functions of the SAME P, so this becomes

`W/R=-tau*s*V*(h-1)*(q-1)`.                         (1)

No independent distribution or row metric was substituted. In particular,
the sign of W is exactly the sign of `(x-y)*(z-x)` when V>0. It is zero
if either scalar velocity vanishes. For constant physical ratios V=0
and W=0; no division by V is used.

There is also a useful exact Fisher form. Let

`Q=a/[a+(1-a)q]`, equivalently `Q=logistic(logit(a)-log q)`.

The scaled actual moment formula gives

`Q=p+V*(h-1)/[1+p(h-1)]`.                           (2)

For completeness, the numerator is
`E[P(1-P)]+h E[P^2]`; its denominator is `1-p+h p`.
Writing `E P^2=p^2+V` proves (2) by expansion. It is the exact actual
row-output probability, rather than an arbitrary memory variable.
The additional elementary identity

`s*(q-1)=(a-Q)/[Q(1-Q)]`

therefore turns (1) into

`W/R=(p-Q)*(a-Q)/[Q(1-Q)]`.                        (3)

All denominators in (2)-(3) are strictly positive. These formulas are
only a re-expression of the same physical gradient work.

## 3. The ordinary balancing potential decreases at every turn

Let

`U(x)=sum_j c_j log(1+k_j*x)-r0 log x`,

up to the irrelevant fixed column-gauge constant. The minimizing
projective row-barrier divergence in the exact work law is

`Dbar_psi/R=log s+a log q=KL_Ber(a || Q)=psi_a(log q)`.

This follows directly by substituting Q: if `den=a+(1-a)q`,
the expression is `log den-(1-a)log q`. The remaining divergence
`D_Phi(H_hat,A)` is nonnegative. Thus the SAME projective identity is

`U(z)-U(x)=W-R*psi_a(log(z/x))-D_Phi(H_hat,A)`.       (4)

At every actual reversal or rest step,
`(x-y)*(z-x)<=0`, equation (1) gives W<=0, hence

`U(z)-U(x)<=-R*psi_a(log(z/x))<=0`.                 (5)

The decrease is strict whenever z!=x. This is a statement about the
ordinary balancing potential U. It does not revive the refuted energies
formed by adding an incoming kinetic term to U.

For an explicit compact-box bound, suppose `|log(z/x)|<=L`. Put

`gamma=a(1-a)exp(-L)/[a+(1-a)exp(L)]^2 > 0`.

For `Q(w)=a/[a+(1-a)exp(w)]`,
`psi_a''(w)=Q(w)(1-Q(w))>=gamma` throughout `[-L,L]`, and
`psi_a(0)=psi_a'(0)=0`. Integrating twice proves the uniform paid-turn
bound

`U(z)-U(x)<=-(R*gamma/2)*[log(z/x)]^2`.             (6)

The absorbing positive row interval supplies such a finite L for every
fixed physical model. The constant is not asserted uniform over all
kernels or marginals.

## 4. A strict local reset at turns, including a flat outgoing step

Assume the physical ratios are nonconstant. Let s_star be the unique
positive diagonal fixed point. The derivative of U in log x is
`R[p(x)-a]`, so U has a unique minimum at s_star and decreases strictly
along a nontrivial interval directed toward it.

Consider any nonfixed actual turn pair (x,y). If z!=x, (5) already
gives `U(z)<U(x)`. If z=x, strict lag antitonicity implies x!=s_star:
otherwise `F(s_star,y)=F(s_star,s_star)` would force y=s_star.
The next step is then `w=F(z,x)=T(x)`, strictly between x and s_star,
so `U(w)<U(x)`.

Consequently

`max{U(x)-U(F(x,y)), U(x)-U(F(F(x,y),x))}>0`          (7)

at every nonfixed turn pair. On any compact positive pair box, restrict
to the closed turn section and exclude a fixed open neighborhood of
the fixed pair. If this set is nonempty, continuity and compactness
give a uniform positive lower bound in (7). Thus each such turn has
some observation one OR two steps later with a uniform potential
decrease. A fixed choice of two steps is not claimed for all pairs.

The constant-ratio case is handled separately by its constant actual
map and immediate convergence. It is not inserted into the strict lag
argument used in this section.

## 5. The full-return gap remains

The potential can increase on a same-direction step moving away from
the fixed point. A temporary decrease just after every turn does not
compare one complete return with the next. In particular, the adaptive
observations in (7) cannot be summed while discarding the intervening
positive work. Along a monotone scalar branch U has no interior maximum,
but this alone does not compare its two endpoint turn values.

The exact outstanding work is still (3), or equivalently the signed
block discrepancy in the binary information balance. The positive
Hankel lag transport can be used on monotone branches and the accepted
output-energy compensation can be used at turns, but no domination of
all complete-return charges is proved here. No unrestricted two-row
convergence, generic implicit-oscillator theorem, new period exclusion,
solver conclusion or specialized Lean claim follows from (1)-(7).
