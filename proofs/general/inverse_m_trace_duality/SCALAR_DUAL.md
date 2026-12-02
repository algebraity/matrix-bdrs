# One scalar concave certificate for the unequal-clock trace objective

Agent2, 2026-11-17 UTC. Complete finite derivation BEFORE use.
This is a separate companion to the full quadratic-dual source39f3a078;
that source's bytes remain unchanged. Both complete mathematical sources
require their independent gates before adoption. The entropy sign remains
OPEN. No scalar root, parameter, coefficient, solver or orbit is evaluated.

## 1. The same positive class, objective and exact scalar function

Let a be a strictly positive finite probability vector and k>max_i a_i.
Set

    d_i=1-a_i/k>0, P=diag(d)+a*a^T/k.

This P is strictly positive, symmetric stochastic. Fix a positive
probability z and define

    u_i=sqrt(z_i), v=P^2 z>0,
    A(p)=sum_i z_i*(Pp)_i^2/p_i,
    B(p)=v dot p,
    H0=sum_i a_i*d_i*z_i>0.

For any fixed real comparison threshold s define

    Hmin(s)=max_i [k*(s*v_i-d_i^2*z_i)/(2a_i)],
    E_i(s,H)=d_i^2*z_i+2a_i*H/k-s*v_i,
    Phi_s(H)=H0+sum_i a_i*u_i*sqrt(E_i(s,H)),
    G_s(H)=Phi_s(H)-H, H>Hmin(s).                    (1)

All square-root arguments are STRICTLY positive on this exact open domain.
The finite maximum exists because the label set is nonempty and finite.
There is no other admissibility branch, physical input or threshold
normalization hidden in(1).

We prove the exact enlarged-prior equivalence

    [A(p)/B(p)>=s for EVERY positive p]
       IFF [there EXISTS H>Hmin(s) with G_s(H)>=0].   (2)

The former domain is the same enlarged positive-prior comparison used
in39f3a078. It is sufficient for an actual produced prior but does not
declare that every comparison p is physically produced.

## 2. The constructive implication, with the actual positive branch

For any H>Hmin(s) put

    x_i=d_i*u_i+sqrt(E_i(s,H))>0.

Let Hx=sum_i a_i*u_i*x_i. Since sum a_i*d_i*u_i^2=H0,
Hx=Phi_s(H). The quadratic dual coordinate from39f3 is

    R_i(x)=2[P(u*x)]_i-x_i^2
          =2d_i*u_i*x_i+2a_i*Hx/k-x_i^2.

Completing THIS coordinate square gives the exact identity

    R_i(x)-s*v_i=(2a_i/k)*G_s(H), EVERY i.          (3)

Thus G_s(H)>=0 constructs a positive quadratic certificate. To see its
consequence directly, without a duality-gap assumption, symmetry gives

    A(p)-p dot R(x)
       =sum_i p_i*[u_i*(Pp)_i/p_i-x_i]^2>=0.

Equation(3) therefore proves A(p)>=s*B(p) for every positive p.
If G_s(H)>0 the comparison has a STRICT positive common margin:
A/B>=s+(2/k)*G_s(H)*min_i(a_i/v_i)>s.

## 3. Necessity and the unique scalar maximum

The complete quadratic-dual proof39f3 establishes the following facts
by boundary coercivity and an explicit Hessian/Laplacian argument.
The minimum sstar=min_(p>0) A(p)/B(p) is attained at a unique positive
probability pstar (equivalently on B=1 up to its common positive scale).
For

    xstar_i=u_i*(Ppstar)_i/pstar_i,

its exact gradient equation is R_i(xstar)=sstar*v_i for EVERY i.
These facts retain both trace terms at the SAME old prior.

Put Ap=a dot pstar>0 and Hstar=sum_i a_i*u_i*xstar_i>0. The special
rank-one form of P gives the essential branch sign, not a guessed root:

    xstar_i=d_i*u_i+(a_i/k)*Ap*u_i/pstar_i>d_i*u_i.  (4)

Consequently at threshold sstar,

    E_i(sstar,Hstar)=(xstar_i-d_i*u_i)^2>0,
    Phi_sstar(Hstar)=Hstar.

If A/B>=s for all positive p, then s<=sstar. Keeping this SAME Hstar,

    E_i(s,Hstar)=E_i(sstar,Hstar)+(sstar-s)*v_i>0.

Thus Hstar>Hmin(s) and Phi_s(Hstar)>=Hstar. This proves necessity in(2).
If s<sstar the last inequality is strict, because every a_i,u_i,v_i
is positive. It uses no independently chosen physical prior or marginal.

The scalar maximum in(2) is unambiguous. Direct differentiation on its
whole open domain gives

    G_s'(H)=sum_i a_i^2*u_i/[k*sqrt(E_i(s,H))]-1,
    G_s''(H)=-sum_i a_i^3*u_i/[k^2*E_i(s,H)^(3/2)]<0. (5)

As H decreases to Hmin(s), at least one E_i decreases to zero, so
G_s' tends to positive infinity. As H tends to infinity, G_s' tends
to-1 and G_s(H) tends to negative infinity. Therefore there is exactly
ONE maximizing Hhat(s)>Hmin(s), determined by the strictly decreasing
left side of

    sum_i a_i^2*u_i/[k*sqrt(E_i(s,Hhat))]=1.        (6)

The maximum is attained strictly inside the square-root domain. In
particular no equality case at a zero radicand has been discarded.
Equations(2),(3) and the strict necessity observation yield

    max_H G_s(H)>0 IFF s<sstar,
    max_H G_s(H)=0 IFF s=sstar,
    max_H G_s(H)<0 IFF s>sstar.                    (7)

At sstar, Hstar=Hhat(sstar): substituting(4) into(6) reduces its
left side to (a dot pstar)/Ap=1. The scalar fixed-point and tangent
conditions thus recover the actual minimizing comparison prior.

## 4. Recovery, shared-entropy target and remaining open sign

For clarity, if s,H satisfy BOTH G_s(H)=0 and G_s'(H)=0, define

    W=sum_i a_i*u_i/[k*sqrt(E_i(s,H))]>0,
    Ap=1/W,
    p_i=a_i*Ap*u_i/[k*sqrt(E_i(s,H))].

Then sum p=1, and(6) gives a dot p=Ap. Therefore
u_i*(Pp)_i/p_i=d_i*u_i+sqrt(E_i)=x_i. Equations(3) and the exact
gradient imply the positive stationary minimizer on the normalized
slice; the full quadratic-dual convexity proves s=sstar. Recovery
introduces neither a free radial clock nor an independently reweighted
component target.

For THREE labels the proposed true quarter-entropy threshold is

    rho=z*P(1/(Pz)), sum rho=3,
    s=(rho0*rho1*rho2)^(1/4)>0.

The precise unfinished inequality is G_s(Hhat(s))>=0 for these SAME
P,z,rho, or equivalently finding any admissible H with G_s(H)>=0.
It is the exact enlarged-prior trace comparison, not the older
Minkowski-relaxed sufficient bound(7) in e4d1eff0. The stronger
componentwise Dirichlet-root test in39f3 remains only one possible
construction and is not required by this scalar equivalence.

No entropy sign, three-clock convergence, actual cumulative-work
absorption or arbitrary-PSD closure follows just from the reduction.
An enlarged-prior failure would still need its physical-domain check
before any actual-history conclusion. No new query, backend change,
numerical/scalar campaign, coefficient program, specialized Lean or
frozen-source edit is proposed or performed.
