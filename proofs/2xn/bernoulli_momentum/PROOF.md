# Bernoulli averaging form of the two-row recurrence

Coordinator, 2026-11-16 UTC. This is a reformulation of the previously
proved nonlinear momentum identity, prepared in response to the user's
request for universal two-row convergence. It supplies no global
convergence or divergence theorem. Its independent review and any
specialized Lean binding remain separate.

Normalize the column masses so that their sum is one. Let all column
ratios k_j, column masses c_j, and the row-mass ratio rho be positive.
Put a=rho/(1+rho). For positive current and previous ratios x,y, define

    A = sum_j c_j/(1+k_j*x)^2,
    B = sum_j c_j*k_j/(1+k_j*x)^2,
    C = sum_j c_j*k_j^2/(1+k_j*x)^2,
    z = rho*(A+y*B)/(B+y*C).

These are the exact matrix-derived quantities in the
[row-ratio reduction](../row_ratio_reduction/PROOF.md).

## 1. Exact probability averaging

Set Q=B+x*C and define

    p = x*Q,
    var = x^2*(C-Q^2),
    mu = var/[p*(1-p)],
    q = p*y/[x*(1-p)+p*y].

Then p,q lie strictly between zero and one, 0<=mu<1, and

    rho*x/(z+rho*x) = (1-mu)*p + mu*q.                 (1)

Here all identities are rational. To prove the bounds, put
P_j=k_j*x/(1+k_j*x). Then

    p=sum_j c_j*P_j,
    var=sum_j c_j*P_j^2-p^2 >= 0,
    p*(1-p)-var=sum_j c_j*P_j*(1-P_j) > 0.

Thus mu is a variance fraction in [0,1), positive precisely when the
column ratios are not all equal. Positivity gives the bounds for q.

For the identity, first note A+2*x*B+x^2*C=1. Therefore

    rho*x/(z+rho*x)
      = x*(B+y*C)/[A+(x+y)*B+x*y*C]
      = x*[Q+(y-x)*C]/[1+(y-x)*Q].

The last denominator equals sum_j c_j*(1+k_j*y)/(1+k_j*x)
and is strictly positive. Subtracting p=x*Q from the last expression
gives x*(y-x)*(C-Q^2)/[1+(y-x)*Q]. On the other hand,

    q-p = p*(1-p)*(y-x)/[x*(1-p)+p*y],

and x*(1-p)+p*y=x*[1+(y-x)*Q]. Multiplication by mu
gives exactly the same difference. This proves (1) without dividing
by a variance or by x-y, including equal states and repeated ratios.

## 2. Logarithmic position and velocity

Let t=log x, u=log y, s=log z, v=t-u, and w=s-t. Write
L(h)=exp(h)/(1+exp(h)) and h(t)=log[p(t)/(1-p(t))].
Then q=L(h(t)-v) and the left side of (1) is
L(log rho-w). Hence

    L(log rho-w) = (1-mu(t))*L(h(t))
                       + mu(t)*L(h(t)-v).             (2)

Differentiating p(t)=sum_j c_j*L(t+log k_j) gives

    p'(t)=p(t)*(1-p(t))-var(t),
    h'(t)=1-mu(t) in (0,1].                           (3)

The ordinary diagonal map has logarithm

    sigma(t)=log F(exp t,exp t)=t+log rho-h(t),
    sigma'(t)=mu(t) in [0,1).                         (4)

For v!=0 define

    beta(t,v) = [h(t)-logit((1-mu(t))*L(h(t))
                           +mu(t)*L(h(t)-v))]/v,

where logit(b)=log[b/(1-b)]. Set beta(t,0)=mu(t).
Equation (2) is exactly

    s = sigma(t) + beta(t,t-u)*(t-u).                 (5)

If the ratios are not all equal and v!=0, the probability on the
right of (2) lies strictly between L(h(t)) and L(h(t)-v).
The strict monotonicity of logit proves 0<beta(t,v)<1.
At v=0, differentiation of the displayed expression gives the
stated value mu(t), so beta is continuous there. When all ratios
coincide, mu=beta=0 and sigma is constant. On any compact set of
positive x,y the continuous beta consequently has a common upper
bound strictly below one.

## 3. Scope of this route

The exact two-row dynamics therefore consists of a bounded increasing
diagonal response with a strictly damped, state-dependent momentum
term. The two-column energy is not directly applicable to (5): beta
is not asserted to be sigma' or the derivative of a shared inverse
potential. Stability for arbitrary choices of beta in [0,1) is not
being claimed. The known projective-log and both Jensen energy
counterexamples remain valid. A new dissipation argument for the
specific coupled functions in (2)-(4) is still required to establish
the requested universal two-row theorem.

The [standalone exact checker](../../../code/2xn/bernoulli_momentum/check.py)
reproduces rational identities and boundary cases. Finite checks are
implementation evidence, not the proof of (1)-(5) or a convergence
certificate.
