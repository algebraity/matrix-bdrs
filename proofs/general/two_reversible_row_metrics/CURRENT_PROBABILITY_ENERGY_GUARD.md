# Exact work and a reused obstruction for the current-probability kinetic

Agent4, 2026-11-16 UTC. Complete derivation before any specialized
implementation. The candidate here is genuinely distinct from the old
Jensen energy and from the mu-weighted moving Bernoulli kinetic. Its
one-step descent is nevertheless refuted by the already certified
two-column plateau input, with an elementary quantitative comparison.
No new numerical energy evaluation or parameter search is used.

## 1. The precise energy and its relation to the old Jensen gap

Use the probability normalization of the categorical momentum proof.
In logarithmic row factors define

    F(t)=sum_j c_j log(sum_i K_ij exp(t_i)),
    p(t)=grad F(t), U(t)=F(t)-r dot t,
    D_F(u,t)=F(u)-F(t)-p(t) dot(u-t),
    K_p(v)=log(sum_i p_i exp(-v_i))+p dot v.

The candidate is `E(t,u)=U(t)+K_(p(t))(t-u)`. It descends to independent
projective row representatives; subtracting the fixed minimum of U
does not affect any step difference. Let a=exp(t), b=exp(u). Since
`sum_i p_i exp(u_i-t_i)=sum_j c_j (K^T b)_j/(K^T a)_j`, exactly

    K_(p(t))(t-u)=J(t,u)+D_F(u,t),                         (1)

where J is the old projective column-barrier Jensen gap with this
current/lag convention. Thus E is `old E1 + D_F(u,t)`, not old E1
itself. Nonnegativity of this additional divergence does not determine
its change between successive pairs.

## 2. The exact general step law

For a next logarithmic row state s put d=s-t, p'=p(s), and
`R_j=(K^T exp(s))_j/(K^T exp(t))_j`. Direct finite summation gives

    sum_i p'_i exp(-d_i)=sum_j c_j/R_j,
    F(s)-F(t)=sum_j c_j log R_j.

Consequently the energy difference is exactly

    E(s,t)-E(t,u)
      =J_out+(p'-r) dot d-K_p(t-u),                       (2)
    J_out=log(sum_j c_j/R_j)+sum_j c_j log R_j>=0.

The displayed sign of J_out is Jensen, not a descent sign for (2).
This identity holds for any positive next state; the actual row update
is retained in its following specialization.

Use the SAME-current posterior Gram from CATEGORICAL_MOMENTUM:
`p=p(t)`, `M=sum_j c_j P^j(P^j)^T`, incoming v=t-u,
`pi proportional to p exp(-v)`, `q=[M diag(1/p)]pi`, and
`ell=log(p/q)`, `f=log(r/p)`. The actual outgoing velocity is
`d=f+ell` modulo a constant. Hence (2) becomes

    Delta E=J_out+(p'-r) dot log(r/q)-K_p(v).              (3)

Alternatively the exact conditional-channel loss
`Loss=K_p(v)-K_p(ell)` gives

    Delta E=Delta U-Loss+Force+Transport,                 (4)
    Force=log(sum_i p_i q_i/r_i)-KL(p||r),
    Transport=K_(p')(d)-K_p(d),
    Loss>=(1/Gamma(K))*K_p(v).

Equations (2)--(4) account for both changes of measure and all force
work. None permits discarding their signed terms. The counterguard
below shows they cannot be paid pointwise by Delta U even in two rows
and two columns, including on a genuine compatible-pair image.

## 3. The existing certified plateau step

Set epsilon=2^-40 and use exactly the data of the earlier
[plateau energy obstruction](../../2xn/plateau_energy_obstructions/PROOF.md):

    k=(epsilon,epsilon^-1), c=(1/4,3/4),
    r=(1/4,3/4), rho=1/3,
    current x=1, previous y=3^-6=1/729,
    z=F_rho(x,y).

Here F_rho denotes the ACTUAL two-row scalar recurrence, distinct
from the log-row convex function F in Sections 1--2. The exact outgoing
ratio is already recorded as

    z=176261384499813813281463119/2176066477230038058428007.

For the representative t=(log x,0), u=(log y,0), the present kinetic
is exactly `psi_(p_0(t))(log(x/y))`, where
`psi_b(v)=log(1-b+b exp(-v))+b v`. The old separately certified energy
is `E_mu=U+mu(t)*K_(p(t))(t-u)`, where
`mu=Var_c(P_0)/[p_0(1-p_0)]` for the first-row column probabilities.
That frozen certificate proves `Delta E_mu>1/2` on this exact step.
It used 180-decimal-digit directed arithmetic and exact endpoint
comparisons. This new argument inherits that audited result; it does
not recalculate a numerical energy or a logarithm.

At current x=1, direct fractions give

    p_0=(3+epsilon)/[4(1+epsilon)],
    mu=3(1-epsilon)^2/[(3+epsilon)(1+3epsilon)],
    1-mu=16epsilon/(3+10epsilon+3epsilon^2)<16epsilon/3.

The incoming velocity is `6log3`. Its logarithmic term in psi is
strictly negative, so `K_current<6log3<12`. The last bound follows
from the elementary integral inequality `log3<2`. At the outgoing
state `0<=mu_next<=1` and `K_next>=0`. Therefore, exactly,

    Delta E=Delta E_mu+(1-mu_next)K_next
                          -(1-mu_current)K_current
       >1/2-64epsilon=1/2-2^-34>49/100.                  (5)

The only new sign comparisons are rational or elementary logarithmic
bounds. They do not rely on the sign of an uncomputed integral or an
uncertified decimal. The physical two-column iteration is already
known to converge, so (5) rejects an energy target, not convergence.

## 4. This SAME pair actually belongs to D1

The old certificate only asserted individual attainable directions.
Here is an additional explicit history proof for its SAME incoming
pair, using no new energy test. Put

    A=(epsilon+y)^2, B=(1+epsilon*y)^2,
    N=A(1-3epsilon)+3epsilon*B*(epsilon-3),
    D=epsilon*A*(3epsilon-1)+3B*(3-epsilon),
    older o=N/D.                                             (6)

Clearing the positive two moment denominators in the scalar inverse
lag formula gives `F_rho(y,o)=1` exactly. To verify all positivity
and image premises without a computed predecessor approximation,
note `epsilon<1/16`, `0<y<1`, `A<4`, `1<B<4` and
`y^2>2^-20`, because `729^2<2^20`. These imply

    5<D<36,
    N>A/2-9epsilon*B>y^2/2-36epsilon,
    N-(epsilon/3)D>y^2/2-48epsilon>0.

The denominator's lower bound uses
`D>6-4epsilon>5`; its upper bound uses `3epsilon-1<0`.
Also `N<A<4`, so `o<4/5<1`. It follows that

    epsilon/3<o<1<1/(3epsilon).

The previous state y lies strictly in this same absorbing interval
`I=[epsilon/3,1/(3epsilon)]`. Thus

    (1,y)=G(y,o) belongs to D1=G(I^2).                     (7)

The strict margin in (5) occurs on this genuine D1 pair. This is a
finite history verification for the inherited fixture, not a proposed
sequence of progressively deeper image tests.

## 5. Two literal original updates and the use boundary

For the SAME Kbar with rows k and 1, put
`q_j(w)=c_j/(1+k_j w)` and choose

    M0=diag(y,1)*Kbar*diag(q(y)),
    auxiliary_initial=q(y)/q(o).

All entries, marginals and starts are positive rational, and M0 has
exact column sums c. In its first literal original update the
cumulative row direction relative to Kbar is `F_rho(y,o)=1`; the
column output is proportional to q(1). The next literal update has
row ratio `F_rho(1,y)=z`, which is exactly the previously certified
plateau step. The scalar gauge of the first column output cancels
from this next projective ratio. In the original matrix's own ratio
chart the ratios become y*k and all row log parameters translate
by minus log y. The potential changes only by a constant, p is
transported by the same translation, and both velocities are unchanged.
Therefore (5) is the same energy difference for that original input.

The energy U+K_p(v) is distinct from old E1, but the inherited plateau
certificate plus the elementary comparison already rejects its
one-step decrease even in `m=n=2`, and hence cannot support a universal
pointwise decrease statement in the requested `m<=3` families. This
does not reject a multistep or cumulative work estimate, the categorical
lag damping theorem, or either actual two-column or balanced-row
convergence. No new energy experiment, simulation, periodic query,
restricted convergence family, formal client or README claim is made.

This closes this particular total-energy branch. The genuine open
task is to pay the SAME-kernel force and transport charges cumulatively,
or supply a different justified global argument for three rows/columns.
