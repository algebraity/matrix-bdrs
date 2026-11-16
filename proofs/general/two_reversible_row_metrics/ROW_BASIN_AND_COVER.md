# An explicit row-side local basin and a small-shape cover criterion

Agent4, 2026-11-16 UTC. Complete derivation before implementation.
This uses the [two-metric identities](PROOF.md) and the already proved
[local Lyapunov norm](../local_convergence/PROOF.md). It does not prove
that any required global cover exists or that every small-shape orbit
converges. No production assertion or numerical campaign is introduced.

## 1. Balancing is an exact row-coordinate conjugacy

Fix positive K,r,c with equal total R. Let
P=diag(a_star)K diag(q_star) be its unique balanced matrix, whose
positive factors exist by the cited local theorem. The right factor
cancels in the physical row Gram recurrence, and direct substitution
gives

    H_P(a,b)=a_star^{-1}*H_K(a_star*a,a_star*b).       (1)

All vector products and inverses in (1) are componentwise. Thus the
balanced row fixed direction is1. Normalize its log directions in
E={t:sum_i r_i t_i=0}, using the weighted orthogonal projection Pi.
The actual balanced row-pair map is exactly

    Psi(t,u)=(Pi log H_P(exp t,exp u),t).             (2)

It fixes(0,0). At this point both stochastic blocks of the preceding
proof equal

    J=diag(1/r)P diag(1/c)P^T.                       (3)

This is r-self-adjoint, positive semidefinite, stochastic and
r-stationary. Its projective spectrum lies in[0,b] for some b<1;
zero modes are allowed. Formula(1) is an actual same-model conjugacy,
not a claim that the original algorithm commutes with transposition.

## 2. Fixed-data constants without a spectral calculation

Let Gamma>=1 be the largest cross-ratio of K, equivalently of P.
Positive cross-multiplication and summation give

    P_ij >= r_i c_j/(Gamma R).

Using that lower bound on one factor in (3) yields
J_il>=r_l/(Gamma R). For t in E the exact variance identity gives

    <t,(I-J)t>_r
       =1/2 sum_il r_i J_il(t_i-t_l)^2
       >=||t||_r²/Gamma.

Together with positive semidefiniteness this permits
b=1-1/Gamma in[0,1). Choose

    rho=(1+b)/2, delta=(1-b)^2/2,
    C=sqrt(4/(1-b)+1/delta),
    s=(1+sqrt(rho))/2,
    tau=(1/8)log(1+(1-sqrt(rho))/(2C)),
    beta=sqrt(r_min)*tau/C.                          (4)

All denominators are positive, tau,beta>0, and sqrt(rho)<s<1.
The letter rho in (4) is a Lyapunov contraction constant, unrelated
to the two-row marginal ratio used in scalar proofs.

For(t,u) in E squared define

    Energy(t,u)=||t||_r²-2<t,Ju>_r+<u,Ju>_r
                            +delta||u||_r².         (5)

The existing modal proof applies to(3) with r replacing c. In detail,
on an eigenmode mu in[0,b], the first three terms transform under
[[2mu,-mu],[1,0]] by multiplication by mu. Their lower bound is
(1-b)t²; adding delta u² makes a positive definite form even at
mu=0. Since delta=(rho-b)(1-b), this gives

    Energy(t,u)>0 for(t,u)!=0,
    Energy(t,u)>=(1-b)||t||_r²+delta||u||_r²,
    ||A||_Energy<=sqrt(rho), A(t,u)=(2Jt-Ju,t).        (6)

Also2||h||_r+||k||_r<=C sqrt(Energy(h,k)), by weighted Cauchy.
These facts are fixed-point statements, not variable-metric
contraction claims.

## 3. Actual nonlinear row derivatives near the fixed point

Assume both||t||_infinity and||u||_infinity are at most tau0>=0,
and put a=exp t,bprev=exp u. In the notation of the preceding proof,
the balanced column sums give

    e^{-tau0}c_j<=La_j,Lb_j<=e^{tau0}c_j,
    e^{-3tau0}r_i<=d_i<=e^{3tau0}r_i.

Consequently, entry by entry,

    e^{-2tau0}B(1)<=B(a)<=e^{2tau0}B(1),
    e^{-4tau0}B(1)<=D(a,bprev)<=e^{4tau0}B(1),
    e^{-6tau0}J<=N(a,bprev)<=e^{6tau0}J,
    e^{-8tau0}J<=M(a,bprev)<=e^{8tau0}J.              (7)

The factors in each bound are respectively the positive column
weights, the current or previous row factor, and1/d_i; no comparison
between differently normalized reversible measures is suppressed.
Writing epsilon=e^{8tau0}-1, both |M-J| and |N-J| are bounded
entrywise by epsilon J. Jensen and r-stationarity of J imply

    ||(M-J)h||_r, ||(N-J)h||_r<=epsilon||h||_r.       (8)

Pi is orthogonal, and Energy(v,0)=||v||_r². Using the exact row
derivative(2M,-N), equations(6)-(8) therefore prove

    ||D Psi(t,u)-A||_Energy<=C(e^{8tau0}-1).          (9)

This is an actual fixed-r norm estimate. Pointwise self-adjointness
of M or N in a changing metric is not being substituted for it.

If sqrt(Energy(t,u))<=beta from(4), each component of t and u has
absolute value at most tau: use(6), r_min>0, and
C>=max(1/sqrt(1-b),1/sqrt(delta)). Equations(4),(6),(9) give

    ||D Psi||_Energy<=sqrt(rho)+(1-sqrt(rho))/2=s<1

throughout this closed convex energy ball. Integrating the derivative
along its segment from the fixed point proves invariance and

    sqrt(Energy(Psi^n(t,u)))<=s^n sqrt(Energy(t,u)).   (10)

Thus(4)-(5) give a completely explicit positive local row basin.
Its constants use r_min and Gamma, without a dependence on the
number of columns through the state dimension. The center a_star
is still the exact positive balancing factor; certifying an explicit
enclosure of that center is a separate computational obligation.

## 4. Same-original convergence and the finite prefix

For a prescribed original K and auxiliary initialization, the accepted
row reduction constructs actual canonical a^t for t>=1, with
X^t=diag(a^t)K diag(c/(K^Ta^t)). It obeys the row recurrence from
t>=2. Normalize log(a^t/a_star) by Pi. If any such consecutive pair
enters the energy ball, (1),(2),(10) imply a^t tends projectively
to a_star. The displayed matrix output is smooth and invariant under
row-factor scaling, so the SAME original matrices converge
geometrically to P with both prescribed marginals.

This is a basin-entry implication. It presumes neither a canonical
row representation of the initial column direction nor entry into
the basin for every start. The deterministic original two-image
prefix must be retained when counting row-pair iterations.

## 5. Explicit compact boxes for three rows or three columns

For any positive row pair, d_i in (1) of the preceding proof is
sum_j K_ij w_j with w_j=c_j Lb_j/La_j²>0. Anchor one row h. Then

    H_i/H_h=(r_i/r_h)*(d_h/d_i)

and d_h/d_i is a positive weighted mean of K_hj/K_ij. Thus every
new anchored log-row coordinate lies in the known closed interval

    L_i=log(r_i/r_h)+log min_j(K_hj/K_ij),
    U_i=log(r_i/r_h)+log max_j(K_hj/K_ij).            (11)

The inequalities are strict unless the corresponding two rows are
proportional. Let Drow be the product of these intervals for current
and previous directions. It is forward invariant and every row-pair
orbit enters it in two row-map steps. Degenerate intervals are
allowed; they do not create extra physical state dimensions. For
three rows this box has at most four real coordinates.

There is a direct column-side statement for at most three columns.
Since S_K(z)=c/[K^T(r/(Kz))], its new anchored output log ratios lie
in

    L_j=log(c_j/c_h)+log min_i(K_ih/K_ij),
    U_j=log(c_j/c_h)+log max_i(K_ih/K_ij).            (12)

The same positive weighted-mean proof gives a compact absorbing
column-pair box in at most four coordinates after two steps. Its
local target is supplied directly by the existing explicit column
basin theorem. This is not an original-algorithm transposition
argument. Both(11) and(12) use the correct fixed physical marginals.

## 6. A dimension-independent finite certificate, still unconstructed

Use either actual anchored pair map F above, its compact invariant
box D, and a closed local target Q proved to converge after entry.
The energy ball just constructed is in fact invariant, but only
convergence after entry is needed for the following criterion.

Let finitely many closed cells C_1,...,C_M cover D. Cells may overlap
each other and Q. Require a directed graph such that, for EVERY
z in C_i intersect(D minus Q), either F(z) is in Q, or F(z) belongs
to a cell C_j with an edge i->j. This is a universal image inclusion,
not a test of cell centers. Every uncertain branch must be retained;
a cell merely intersecting Q is not wholly terminal.

If this finite graph is acyclic, every actual orbit enters Q in at
most M+1 iterations after it enters D. Otherwise an avoiding orbit
selects successive permitted cells, making a directed path longer
than the finite acyclic graph allows. Together with two-step box
absorption,2+M+1 is a safe PAIR-MAP hitting bound. The original
canonical prefix of Section4 is additional on the row side.

This criterion works in four dimensions and avoids planar holes,
return sections, or fixed-point index. It covers periodic and
aperiodic avoiding sets alike IF all image inclusions and acyclicity
are certified. No cover, numerical execution, effective uniform cell
count, universal small-shape convergence theorem, or specialized Lean
client is supplied here. Constructing such certificates for arbitrary
physical data remains a mathematical/computational problem.
