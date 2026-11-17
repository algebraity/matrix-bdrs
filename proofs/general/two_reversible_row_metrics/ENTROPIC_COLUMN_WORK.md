# Direct entropic dual work for the general full-rank three-column problem

Agent4, 2026-11-16 UTC. Complete before-use derivation of a SAME-kernel
work identity and its precise missing global budget. This concerns
arbitrary positive full-column-rank m-by-3 data, including the general
rank-three 3-by-3 case. It is not a restricted-family convergence
theorem, a claim that the budget holds, or another periodic exclusion.
It complements the [projective row work law](PROJECTIVE_BREGMAN_WORK.md).

## 1. Fixed log gauge and the actual intermediate column marginal

Let K be strictly positive with three linearly independent columns.
The prescribed positive marginals have a common total. Divide both
by that total for the following probability calculations and call
them r,c, so sum_i r_i=sum_j c_j=1. This does not change the ordinary
column map S_K or its actual cumulative-column recurrence. The
original matrix completion retains the original marginal total.

Fix the Euclidean plane E={x in R^3:sum_j x_j=0} and the projection
Pz=z-(sum_j z_j/3)*1. Define, on the ENTIRE plane,

    F(x)=sum_i r_i log(sum_j K_ij exp(x_j)),
    a_i(x)=r_i/(K exp(x))_i,
    nu_j(x)=exp(x_j)*(K^T a(x))_j.

The vector nu(x) is a positive probability vector: it is exactly
the column marginal after applying the prescribed row projection
to K diag(exp x). It is not the column marginal of the subsequent
column-normalized actual matrix, which is c.

With

    p^i_j(x)=K_ij exp(x_j)/(K exp x)_i,

one has nu=sum_i r_i p^i, the full ambient gradient of F is nu,
and its gradient on E is Pnu. Write Delta for the open probability
simplex {p_j>0,sum_j p_j=1}; its tangent plane is also E.

The SAME ordinary log-column map is exactly

    T(x)=P log S_K(exp x)
        =x-P log(nu(x)/c),
    S_K(Q)=c/[K^T(r/(KQ))].                     (1)

No normalized-row replacement kernel, transposition, changed
physical marginal or nonlinear reference map is inserted in (1).

## 2. A global finite-dimensional convex dual with strict curvature

The Hessian A(x)=F''(x), restricted to E, is

    A=sum_i r_i[diag(p^i)-p^i(p^i)^T]>0.

Every row probability is strictly positive, so its variance is
positive in every nonconstant direction. Put

    C_nu=diag(nu)-nu nu^T.

The exact covariance decomposition gives

    C_nu-A=sum_i r_i(p^i-nu)(p^i-nu)^T>0 on E.  (2)

For strictness, zero variance would give p^i dot h=alpha for
every i. This is K diag(exp x)(h-alpha*1)=0. Full column rank
forces h=alpha*1; h in E then forces h=0. Thus 0<A<C_nu on E.

For every p in Delta, F(x)-p dot x has one minimizing x(p) in E.
Here is the complete existence argument. If k0=min_ij K_ij>0,

    F(x)-p dot x>=log k0+max_j x_j-p dot x
                >=log k0+p_min*osc(x).

On E this tends to infinity with ||x||, so a minimum exists by
finite-dimensional compactness. Strict positive Hessian gives
uniqueness. The critical equation Pnu=Pp and the two unit sums
give nu(x(p))=p exactly. The positive Hessian and the implicit
function theorem give a smooth inverse p -> x(p) throughout
Delta. Thus this is a global parametrization of actual positive
intermediate marginals, not a local inverse premise.

Define on Delta

    Fstar(p)=p dot x(p)-F(x(p)),
    H(p)=sum_j p_j log(p_j/c_j),
    Psi(p)=Fstar(p)-H(p).                       (3)

All gradients and Hessians below use the Euclidean tangent plane
E. Direct differentiation gives

    grad Fstar(p)=x(p), Hess Fstar(p)=A(x(p))^-1,
    grad H(p)=P log(p/c), Hess H(p)=C_p^-1.

For the last inverse, C_p P diag(1/p)h=h for h in E; hence the
restricted Hessian of entropy is precisely C_p^-1. Inversion
reverses the strict positive quadratic-form order in (2). For
completeness, the elementary identity

    h^T A^-1 h=max_z[2h dot z-z^T A z]

shows it: insert z=C_p^-1 h and use C_p-A>0 for nonzero h.
Consequently

    Hess Psi=A^-1-C_p^-1>0 on E.                (4)

This is a strictly convex SAME-kernel mirror potential on the
whole positive simplex. It is not presumed quadratic, and its
curvature is not bounded by a fixed matrix independently of the
state. Rank deficiency would remove the strictness/invertibility
used here; no such extension is silently assumed.

## 3. The exact actual recurrence in these dual variables

Combining (1),(3) proves the global factorization

    T(x)=grad Psi(nu(x)), nu(x)=grad F(x),        (5)

where the second equality means the full probability gradient.
The map grad Psi is one-to-one on the convex simplex by (4), and
is locally a diffeomorphism. Its image J=T(E) is open in E.
Every actual column output belongs to J; neither convexity of J
nor surjectivity onto all of E is asserted or required.

Let x_n be the mean-zero log direction of the actual cumulative
column vector Q_n. The deterministic original seeds are
Q0=1/v_initial,Q1=1 and, exactly,

    x_(n+1)=T(2x_n-x_(n-1)).

After a column output define p_n=(grad Psi)^-1(x_n). In literal
physical terms,

    p_(n+1)=nu(2x_n-x_(n-1)).                   (6)

This is the intermediate column marginal of the row projection
of the ACTUAL extrapolated input, not an arbitrarily chosen
probability vector. Since grad Fstar(p_(n+1)) is that same input,
(3),(5),(6) give the exact implicit mirror recurrence

    grad Psi(p_(n+1))-2grad Psi(p_n)
                   +grad Psi(p_(n-1))
                        =-grad H(p_(n+1)).      (7)

Both earlier p states exist after the elementary output prefix.
The gradients are all in the fixed plane E. Equation (7) does
not replace the fixed kernel by a sequence of reference models.

The target is p=c. At that point grad H(c)=0 and
x_star=grad Psi(c)=x(c). The exact equation nu(x_star)=c says
that the positive row-normalized matrix already has the correct
column marginal, so S_K(exp x_star)=exp x_star. The balanced
column direction is unique by the strict convex minimization
in Section 2; no unproved global dynamical statement is used.

## 4. An exact entropy/kinetic work identity

For any differentiable convex W on Delta let

    D_W(u,v)=W(u)-W(v)-grad W(v) dot(u-v).

On unit-mass probabilities D_H(u,v)=KL(u||v). Consider the
nonnegative projective-pair quantity

    E_n=H(p_n)+D_Psi(p_(n-1),p_n).              (8)

No descent of (8) is asserted. Put u=p_(n-1),p=p_n,w=p_(n+1),
v=grad Psi(p)-grad Psi(u), and
v_next=grad Psi(w)-grad Psi(p). Equation (7) says
grad H(w)=v-v_next. Expand H at its NEW point w:

    H(w)-H(p)=(v-v_next) dot(w-p)-D_H(p,w).

Also v_next dot(w-p)=D_Psi(w,p)+D_Psi(p,w).
Adding the kinetic difference in (8) cancels D_Psi(p,w) and
gives the exact work law

    E_(n+1)-E_n=C_n-KL(p_n||p_(n+1)),            (9)
    C_n=v dot(w-p)-D_Psi(w,p)-D_Psi(u,p).

The three-point identity equivalently writes the remaining term
using only four divergences of the SAME Psi:

    C_n=D_Psi(w,u)-2D_Psi(w,p)
                       -D_Psi(p,u)-D_Psi(u,p).  (10)

If Psi were quadratic with positive Hessian B, (9) would have
the ordinary nonpositive acceleration work

    C_n=-(1/2)||w-2p+u||_B^2.

The actual mirror potential varies with the state. Convexity
alone does not give that sign: even the abstract one-dimensional
strictly convex W(t)=exp(-t), at u=-1,p=0,w=1, has the expression
in (9) equal to 1-exp(-1)>0. This tiny abstract guard does NOT
satisfy the physical entropy recurrence and refutes no actual
convergence theorem. It only forbids dropping the variable
curvature work on the strength of convexity alone.

## 5. The precise remaining global inequality and its full consequence

All actual normalized column outputs lie in a fixed compact box:
for every positive Q, S_K(Q)_j/S_K(Q)_h is c_j/c_h times a
positive weighted average of K_ih/K_ij. These fixed positive
ratio bounds are independent of Q. Therefore after the output
prefix, 2x_n-x_(n-1) lies in a fixed compact subset of E. Its
continuous positive marginal nu is uniformly separated from
the boundary of Delta. Thus all later p_n lie in one compact
positive simplex region, where every derivative used above is
bounded. This establishes the actual history domain for a budget.

A sufficient global estimate, with finite A>=0 and eta>0
independent of N, is

    sum_(n=l)^N C_n
       <=A+(1-eta)sum_(n=l)^N KL(p_n||p_(n+1)).  (11)

This is the target, not a proved inequality. If it held for the
actual SAME-kernel history, summing (9) and E>=0 would give a
finite sum of consecutive KL divergences. Continuity, compactness
and strict positivity then give p_(n+1)-p_n ->0. Smoothness of
grad Psi on the compact region gives v_next,v ->0. Equation (7)
therefore yields grad H(p_(n+1))->0. The only zero is c, so
compactness forces the entire sequence p_n->c and x_n->x_star.

The actual matrix completion is the same as in the projective
row work proof: its positive cumulative extrapolated column
direction tends to exp x_star; the continuous original scaling
formula gives the SAME balanced input matrix with both prescribed
ORIGINAL marginals. No literal auxiliary scalar limit is required.
This implication covers aperiodic as well as all periodic histories.

## 6. Direct small-shape meaning and safeguards

For full-column-rank m-by-3 data, including arbitrary rank-three
3-by-3 matrices, (7)-(11) are an exact two-dimensional mirror
formulation of the GENERAL problem. The potential Psi encodes
the same original K and r, while H has the prescribed c. They
are not two independent selectable metrics. A proof of (11)
must use that physical link and the actual generated sequence
(6); an arbitrary triple of simplex points is insufficient.

Nothing here proves (11), pointwise descent of (8), unrestricted
convergence, a new restricted convergence family, or a new
periodic-orbit exclusion. No direct transposition gives the
three-row/many-column algorithm from this three-column formula.
The rank-deficient cases require their own canonical treatment.
The [older Jensen/Bregman obstruction](ROW_BREGMAN_ENERGY_TARGET.md)
also remains valid; this note does not rename that refuted
energy as a positive result. No numerical test, solver condition,
formal client, production input or README change is introduced.
