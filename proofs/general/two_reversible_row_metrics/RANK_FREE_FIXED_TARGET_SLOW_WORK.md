# Rank-free actual slow work and one invariant fixed-target energy terminal

Agent4, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
This extends the fixed-target quadratic slow-work law to EVERY finite
positive kernel, arbitrary rank and positive equal-total targets. It
also derives one invariant terminal energy sublevel for each fixed
model, using local upper curvature only. The conclusion is whole
original convergence AFTER ONE actual entry, or under an actual
eventually slow tail. It does not prove that every history enters.
No code, numerical criterion, solver or formal result is introduced.

## 1. The global bare-input chart does not require matrix rank

Let K>0 have finite nonempty row/column sets, and normalize the
ORIGINAL positive equal-total targets to probabilities r,c. Let
N be the number of columns and E the mean-zero Euclidean column
space. For a real column vector x put

    F(x)=sum_i r_i log(sum_j Kij exp(x_j)),
    nu_j(x)=exp(x_j)*sum_i r_i Kij/(K exp(x))_i.

Every row probability P^i_j=Kij exp(x_j)/(K exp(x))_i is positive.
The restricted Hessian

    A(x)=sum_i r_i[diag(P^i)-P^i(P^i)^T]

is positive definite on E: every nonconstant test has positive
variance in EVERY positive row probability. Matrix full column
rank is not needed for this fact.

For every interior probability p, the SAME coercive estimate

    F(x)-p dot x>=log(min K)+p_min*osc(x), x in E,

gives one unique minimizer bareLog(p) in E. The positive Hessian
and the finite-dimensional implicit function theorem give a smooth
global inverse nu(bareLog(p))=p. The zero-dimensional one-column
case is immediate and is also consistent with these definitions.

Thus Fstar(p)=p dot bareLog(p)-F(bareLog(p)) is smooth on Delta,
with tangent gradient bareLog and Hessian A^-1. Put

    H(p)=KL(p||c), Psi(p)=Fstar(p)-H(p).

The total covariance identity gives A<=C_p=diag(p)-p p^T on E.
Both A,C_p are positive definite there, so inversion gives

    HessPsi=A^-1-C_p^-1>=0.                            (1)

This proves smooth CONVEX Psi for every positive K. Strictness may
fail; gradPsi need not be injective. No inverse of gradPsi, or
unique probability marginal determined by its output, is assumed.

## 2. Actual probabilities and a finite convex dual potential

For the actual cumulative history let x_n be centered log Q_n.
Assign the literal intermediate, for each n>=1, by

    p_(n+1)=nu(2x_n-x_(n-1)).

Direct algebra of the ordinary map gives

    T(x)=x-P_E log(nu(x)/c)=gradPsi(nu(x)),
    x_(n+1)=gradPsi(p_(n+1)).                           (2)

No marginal is assigned by inverting gradPsi. After both earlier
outputs exist, let u_n=x_n=gradPsi(p_n), v_n=u_n-u_(n-1).
The actual input identity gradFstar(p_(n+1))=2u_n-u_(n-1) then
gives

    v_(n+1)=v_n-g_(n+1),
    g_(n+1)=gradH(p_(n+1))=P_E log(p_(n+1)/c).          (3)

Define the conjugate by the actual supremum over the open simplex,

    Psi^*(u)=sup_(p in Delta)[p dot u-Psi(p)],
    P(u)=Psi(c)+Psi^*(u)-c dot u.

This supremum is finite for EVERY u in E. Indeed convex support
at c bounds Psi below by Psi(c)+ustar dot(p-c), with
ustar=gradPsi(c), and Delta is bounded. Choosing p=c shows P>=0.
It is a finite convex potential. For ANY p with u=gradPsi(p),
convex support at p attains that supremum, giving exactly

    P(u)=D_Psi(c,p).                                  (4)

Thus the value is independent of which physical p represents u.
The vector p-c is a SUBGRADIENT of P at u. P need not be
differentiable; neither uniqueness of this subgradient nor strict
convexity of Psi is used below. The fixed target is derived:
nu(ustar)=c and T(ustar)=ustar, because gradH(c)=0.

## 3. Rank-free finite work and conditional slow-tail convergence

Let C_c=diag(c)-c c^T, cmin=min_j c_j>0, and use the SAME energy

    Q_n=P(u_n)+(1/2)*v_n^T*C_c*v_n>=0.

For a new actual marginal w=p_(n+1) and old p=p_n, direct
Fenchel/Bregman expansion, requiring convexity only, gives

    P(u_(n+1))-P(u_n)
       =(w-c) dot v_(n+1)-D_Psi(w,p).                 (5)

The abstract finite covariance and softmax estimates proved in
[FIXED_TARGET_QUADRATIC_SLOW_WORK](FIXED_TARGET_QUADRATIC_SLOW_WORK.md)
are independent of K and rank:

    h^T C_c h>=cmin||h||^2 for h in E,
    ||s_c(g)-c-C_c g||<=(1/2)||g||^2,
    s_c(g)_j=c_j exp(g_j)/(sum_k c_k exp(g_k)).

Their proof uses only pair variance and the second directional
derivative of softmax, so it applies to every finite column set.
Since w=s_c(g_(n+1)), (3),(5) derive EXACTLY

    Q_(n+1)-Q_n
      =[s_c(g)-c-C_c g] dot v_(n+1)
        -(1/2)g^T*C_c*g-D_Psi(p_(n+1),p_n),
    g=g_(n+1).

Consequently EVERY outgoing step with ||v_(n+1)||<=cmin/2 pays

    Q_(n+1)-Q_n
       <=-(cmin/4)||g_(n+1)||^2-D_Psi(p_(n+1),p_n).    (6)

All terms are actual. No Ψ inverse or gradient of P has been
substituted into this identity. If outgoing steps are eventually
this slow, sum (6): Q>=0 gives g_n->0, hence p_n=s_c(g_n)->c.
Smoothness of gradPsi at c gives u_n->ustar. This proves the
whole centered-column limit and, by the literal original scaling
formula, SAME-original matrix convergence with BOTH prescribed
original equal-total margins, regardless of matrix rank or shape.

## 4. A global Huber lower bound from local UPPER curvature only

Put r0=cmin/2. The affine closed E-ball about c of radius r0
lies inside Delta. Smoothness of Psi and finite compactness DERIVE
some finite L>=1 with

    ||HessPsi(p)||_op<=L throughout that ball.           (7)

No positive lower Hessian bound is required; (1) may be degenerate.
The ordinary second-order upper support estimate gives, for h in E
with ||h||<=r0,

    Psi(c+h)<=Psi(c)+ustar dot h+(L/2)||h||^2.

Use c+h as a competitor in the conjugate supremum. For ANY u in E,

    P(u)>=h dot(u-ustar)-(L/2)||h||^2.                 (8)

Maximize this explicit quadratic over the Euclidean h-ball. Writing
q=||u-ustar|| gives the GLOBAL derived bound

    P(u)>=q^2/(2L),                if q<=L*r0,
    P(u)>=r0*q-L*r0^2/2,           if q>=L*r0.          (9)

At q=0 take h=0. Otherwise choose h=(u-ustar)/L in the first
case, and h=r0*(u-ustar)/q in the second. Both competitors are
legitimate positive simplex points. This establishes the bound
without an inverse of gradPsi or differentiability of Psi^*.
In particular P<Lr0^2/2 implies ||u-ustar||<=sqrt(2L P),
and P has its UNIQUE zero at ustar even if Psi is not strict.

## 5. One invariant terminal sublevel on ACTUAL pairs

The actual positive-kernel ordinary map is order preserving and
homogeneous. Its raw log map is therefore infinity-norm
nonexpansive. Centering and finite Euclidean comparison imply

    ||T(x)-T(y)||_2<=b||x-y||_2,

where b>0 may be ANY fixed number with b>=sqrt(N). One can
choose b=N; for exactly three columns choose b=2. Hence for an
actual current u,v,

    ||v_next||=||T(u+v)-u||
        <=(b+1)||u-ustar||+b||v||.                     (10)

Fix the positive number derived from the SAME K,r,c,

    tau=min{L*r0^2/8,
            cmin^2/[32L*(b+1)^2],
            cmin^3/[32b^2]}.                          (11)

If ONE actual state has Q_n<=tau, nonnegativity and (9) give
||u_n-ustar||<=sqrt(2L tau). The fixed covariance lower bound gives
||v_n||<=sqrt(2tau/cmin). Thus (10)--(11) derive

    ||v_(n+1)||<=(b+1)sqrt(2Ltau)+b sqrt(2tau/cmin)
                              <=cmin/4+cmin/4=cmin/2.

Apply the actual work law (6). It yields Q_(n+1)<=Q_n<=tau.
Induction proves FORWARD INVARIANCE on actual positive pairs and
the derived slow bound at EVERY later step. Section3 then proves
whole original convergence after ONE entry, with no future-tail
or eventual-small-velocity premise left in this terminal conclusion.

In three columns the displayed tau simplifies, using b=2, to

    min{L*r0^2/8, cmin^2/(288L), cmin^3/128}.

The one-column dynamics are immediate: the centered space is zero,
and the first original row projection already has both target
margins. They are also consistent with the zero-dimensional bounds.

## 6. Honest prefix, original completion and remaining global problem

The first original output has intermediate p_2. Identity (3) and
the work laws use n>=3, when all earlier physical marginals exist.
A terminal entry or an eventual-slow condition is asserted only on
that honest prefix; any later tail can be increased to it. No
initial marginal is obtained from a nonexistent Ψ inverse.

For the SAME original positive K and auxiliary, canonical Q0=1/v,
Q1=ones satisfy the literal recurrence. Once u_n->ustar, their
positive normalized directions and actual extrapolated directions
converge to exp(ustar). The unchanged R1_original reduction has NO
rank premise and yields positive factors of SAME K and BOTH
original marginals at their ORIGINAL common total. Normalizing the
targets in the proof does not change this recurrence or total.

This proves actual rank-free slow work and existence of one
derived invariant terminal for EVERY fixed finite positive model.
It does NOT prove that every history enters that terminal or that
large-velocity excursions have finite total work. There is no
universal numeric tau, evaluated L, all-start convergence theorem,
new restricted-family claim, numerical energy test, compiler,
solver, formalization or frozen-source mutation in this proof.
