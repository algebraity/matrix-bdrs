# Positive rank-two kernels have the same reflected-input geometry

Agent4, 2026-11-16 UTC. Complete before-use proof of the coordinator's
rank-two bridge. It applies inside3x3,3xn and mx3, as well as every
other positive rank-two shape. It is a reduction and a global
effective-input damping identity, NOT a convergence theorem.

## 1. Two extreme actual row directions give a positive factorization

Let K be a strictly positive finite m-by-n matrix of ordinary rank
exactly two. Normalize each row by its entry in one fixed column j0.
The normalized rows lie in the affine line obtained by intersecting
the two-dimensional row space with the hyperplane v_j0=1. They
are not all equal, by the rank hypothesis.

Choose the two attained endpoints p,q of this finite set along that
line. Both are strictly positive ACTUAL row directions, with
p_j0=q_j0=1. Every normalized row is uniquely
(1-theta_i)p+theta_i q with0<=theta_i<=1. Hence exactly

    d_j=p_j>0, k_j=q_j/p_j>0,
    s_i=K_i,j0>0,
    A_i=s_i(1-theta_i)>=0, B_i=s_i theta_i>=0,
    K_ij=d_j(A_i+B_i k_j).                        (1)

Every A_i+B_i=s_i>0. At the first endpoint row B_i=0,A_i>0;
at the other A_i=0,B_i>0. All k_j are positive, and at least two
are distinct: if k were constant, the anchor column would make
that constant one and p=q, contradicting rank two. Zero individual
A_i or B_i are allowed and essential; no zero K entry is introduced.

## 2. The positive column gauge preserves the same original dynamics

Fix strictly positive physical marginals r,c. Equality of their
totals is needed only for the final balanced-limit interpretation,
not for the algebraic reduction or reflected-input inequalities.
Put Khat_ij=A_i+B_i k_j, so K=Khat diag(d). For positive z the
ordinary column map is

    S_K(z)=c/[K^T(r/(Kz))].

Direct cancellation proves

    S_K(z)=diag(1/d) S_Khat(diag(d)z).             (2)

For the actual cumulative-column recurrence
Q_(n+1)=S_K(Q_n^2/Q_(n-1)), define Qhat_n=d*Q_n componentwise.
Then exactly

    Qhat_(n+1)=S_Khat(Qhat_n^2/Qhat_(n-1)).       (3)

All quantities remain positive. This is a genuine positive column
gauge conjugacy, not an original-algorithm transposition. For the
deterministic seed of any prescribed original input K and positive
start v, Q0=1/v,Q1=1 gives Qhat0=d/v,Qhat1=d. The numerical seed
matrix Khat diag(Qhat1) is exactly K and the auxiliary ratio
Qhat1/Qhat0 is exactly v. Thus(3) retains the SAME actual input
and start; no unproved realizability premise is inserted.

## 3. A positive decreasing scalar output response

For any positive extrapolated column vector w, put

    W=sum_j w_j>0, m=(sum_j k_j w_j)/W.

Then Khat w has ith entry W(A_i+B_i m). Every denominator below
is positive. Define

    U(m)=sum_i r_i A_i/(A_i+B_i m)>0,
    V(m)=sum_i r_i B_i/(A_i+B_i m)>0,
    Phi(m)=V(m)/U(m)>0.                          (4)

The endpoint rows prove the displayed strict positivity. The
ordinary positive row update and subsequent column output are

    a_i=r_i/[W(A_i+B_i m)],
    S_Khat(w)_j=W*c_j/[U(m)+V(m)k_j]
                 =[W/U(m)] c_j/[1+k_j Phi(m)]. (5)

Thus every column-map output lies on the SAME positive profile
curve q_j(x)=c_j/(1+k_j x), with x=Phi(m)>0. In a general rank-two
matrix x is a DUAL COEFFICIENT ratio, not the ratio of any two
chosen physical rows. It becomes the ordinary row ratio in the
special two-row pure-endpoint model.

Let Rr=sum_i r_i. The exact identities

    U(m)+m V(m)=Rr,
    V'(m)=-D(m), D(m)=sum_i r_i B_i^2/(A_i+B_i m)^2

give

    Phi'(m)=-[Rr D(m)-V(m)^2]/U(m)^2<0.          (6)

Finite weighted Cauchy proves nonnegativity of the bracket. It
is strictly positive because B_i/(A_i+B_i m) is zero at one
positive-mass endpoint row and1/m at the other. This also gives
Phi(m)->infinity as m->0+ and Phi(m)->0 as m->infinity. For
example m V(m) tends to the positive total mass of pure-B rows
at zero, while U stays bounded below by the pure-A mass; at
infinity U has that same positive lower bound and V=O(1/m).
Thus Phi is a smooth strictly decreasing bijection(0,infinity)
onto(0,infinity).

## 4. The actual scalar profile recurrence and its prefix

After two column outputs both members of the positive pair are
projectively on q(x). The parameter is unique: proportionality
of c/(1+kx) and c/(1+ky) at two distinct k values forces x=y.
Common positive profile gauges cancel from the mean of k under
the extrapolated weights. Consequently the actual parameters obey

    x_next=F_rank2(x,y)=Phi(M_x(y)),
    M_x(y)= [sum_j c_j k_j(1+k_j y)/(1+k_j x)^2]
                     /[sum_j c_j(1+k_j y)/(1+k_j x)^2]. (7)

No equal-total assumption is needed for this algebraic profile
reduction. In the pure two-row endpoint case A=(0,1),B=(1,0),
Phi(m)=rho/m, recovering the usual two-row map exactly.
With mixed rows Phi need not equal rho/m. Results requiring that
particular physical two-row formula, including its period-six
exclusion, cannot simply be imported into(7).

The physical scalar range has closure

    I_rank2=[Phi(kmax),Phi(kmin)].                 (8)

Strict endpoint inequalities hold for every positive output,
since both extreme k classes have positive extrapolated weights.
The recurrence is strictly increasing in x and strictly decreasing
in y, by the same finite covariance identities for M_x and(6).

For completeness its ordinary diagonal T(x)=Phi(M(x)) has a
strictly increasing bounded log representation with slope below
one. Write normalized row probabilities r_i/Rr and

    eta_i(m)=B_i m/(A_i+B_i m) in[0,1],
    p_r=sum_i(r_i/Rr)eta_i.

Then

    -m Phi'(m)/Phi(m)
         =Var_r(eta_i)/[p_r(1-p_r)] in(0,1].

The upper bound uses eta_i^2<=eta_i; p_r is strictly between zero
and one because both endpoint rows have positive mass. The
corresponding column elasticity -x M'(x)/M(x) lies strictly
between zero and one at distinct positive k values, by the
already proved finite two-row variance identity. Their product
is the actual log derivative of T and is strictly below one.
Its bounded range in(8) and the strict restoring difference give
one positive fixed scalar. This is an ordinary-diagonal result,
not convergence of the inertial profile recurrence.

## 5. The global extended arc and the effective reflection are unchanged

Use l=kmin,b=kmax,Delta=b-l and the SAME affine forms

    beta_j=(k_j-l)/Delta, L_j(t)=1+beta_j t,
    t in(-1,infinity).

The [complete global arc proof](../../2xn/global_arc_reflection/PROOF.md)
constructs, from the probabilities c_j/(sum_l c_l) and beta alone,
an onto-real increasing arc h,
an ordinary mean M_beta and a unique matched input R_x(y).
Its probability mean match and positive-square covariance proof
do not use the special output response rho/m.
This normalization is only for the finite mean/arc statistics:
common positive scaling of c cancels from those means, and common
profile factors cancel from the scalar recurrence. The actual
updates and original marginals remain the given r,c.

For the present model replace that response, in the affine chart,
by the SAME physical decreasing function

    Phitilde(v)=Delta*Phi(l+Delta*v)
                               /[1+l*Phi(l+Delta*v)], v in(0,1).

It is positive, smooth and strictly decreasing, with range a
compactly bounded subinterval of the physical chart(0,Delta/l).
Equations(5),(7) give exactly

    Ftilde_rank2(x,y)=Phitilde(M_beta,x(y)),
    Ttilde_rank2(t)=Phitilde(M_beta(t)),
    Ftilde_rank2(x,y)=Ttilde_rank2(R_x(y)).        (9)

The input column profiles remain positive throughout the extended
chart even if the reference row coefficients used to describe
their affine span have a negative component. The actual update
in(5) still uses the original positive Khat and produces positive
physical row factors. No negative physical matrix is introduced.

Therefore the entire reflected-input geometry transfers unchanged:
with q=h(x),r=h(y),

    h(Ftilde_rank2(h^-1 q,h^-1 r))
        =Darc_rank2(q+theta(q,r)(q-r)),
    Darc_rank2=h o Ttilde_rank2 o h^-1.

For at least three distinct profile ratios,0<theta<1 off the
diagonal; for exactly two it is the exact reflection theta=1.
Every reflected input is defined, and the ordinary diagonal is
strictly increasing. The attenuation depends only on c and the
profile curve, while Phi carries the additional physical row data.

## 6. What this gives inside the requested small shapes

Every positive rank-two3x3,3xn or mx3 model has this same scalar
profile and extended arc reduction. Its intrinsic canonical pair
dimension is two, despite three actual rows or columns. Rank-one
models are separate constant-direction cases. Rank-three models
in those shapes retain intrinsic pair dimension four; nothing in
the scalar common-mean/SOS proof implies a matrix contraction for
them.

If the actual profile parameters in(7) were proved to approach a
positive scalar, the normalized cumulative column profiles would
converge. Equation(2) and the accepted SAME-original limit transfer
would then give positive limiting factors and both prescribed
marginals, when the original marginal totals agree. That scalar
convergence premise is NOT discharged here.

In particular global input attenuation does not by itself prove
that Darc_rank2 contracts, that the new implicit potential has a
finite work budget, or that all rank-two models converge. Nor is
rank two an authorization to import two-row-only periodic or
energy formulas with Phi=constant/m. This is a positive-factorization,
exact-prefix and global reflection bridge; its specialized Lean
and independent exact implementation checks are separate gates.
No query, period-series, production source or README claim is changed.
