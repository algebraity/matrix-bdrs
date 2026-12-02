# Global convergence from reflected rows in three columns

Agent2, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
This is a concrete all-history client of the reviewed fixed-column-pair
sector theorem. It does not assert convergence for arbitrary positive
three-column kernels. No computation, code or frozen-source edit is used.

## 1. Literal data, targets, and the all-input assertion

Let I be a nonempty finite row set, and let sigma:I->I be an involution.
Fix a strictly positive I-by-3 kernel K satisfying, for EVERY row i,

    K_(sigma i),0=K_i1, K_(sigma i),1=K_i0,
    K_(sigma i),2=K_i2.                                  (1)

Fix strictly positive original row targets r with r_(sigma i)=r_i.
The individual column targets are (c,c,d), with c,d>0 and

    sum_i r_i=2c+d=:C.                                   (2)

There is no uniform-row-target hypothesis. Distinct reflected row pairs
may have unrelated first two coefficients and unrelated third-column
coefficients. Fixed rows of sigma necessarily have K_i0=K_i1.

Suppose the following explicit coefficient condition holds:

    ((K_i0-K_i1)/(K_i0+K_i1))^2 <= 11/16   for EVERY i.   (3)

For positive z define the ACTUAL ordinary response, at these same raw
targets, by

    m_i(z)=sum_j K_ij*z_j,
    D_j(z)=sum_i r_i*K_ij/m_i(z),
    S(z)_j=c_j/D_j(z), c_0=c_1=c, c_2=d.

We will derive, for every positive z and t=log(z_0/z_1),

    log(S(z)_0/S(z)_1)=lambda(z)*t,
    0<=lambda(z)<=11/16.                                (4)

When t=0 the first expression is exactly zero, so lambda may be defined
to be zero there. Thus (4) has no missing tie branch and no restriction
to produced profiles, bounded inputs, a selected axis or a local domain.

Once (4) is established, the fully reviewed SECTOR_CRITERION.md yields
convergence of ALL positive cumulative pairs and of the SAME original
matrix iteration for EVERY positive auxiliary vector. Sections 3--4
spell out the fixed column, individual margins and gauge binding.

## 2. Each reflected pair has two damping halves with its own denominators

Fix one row i and one positive z. Write

    a=K_i0>0, b=K_i1>0, h=K_i2*z_2>0,
    m=a*z_0+b*z_1+h,
    m'=b*z_0+a*z_1+h=m_(sigma i)(z),
    kappa=abs(a-b)/(a+b) in[0,1).

All these are the actual denominators at THIS z. In particular h is
not kept fixed between different inputs or between different row pairs.
The scalar function

    psi_ab(s)=log[(a*exp(s)+b)/(b*exp(s)+a)]

has psi_ab(0)=0 and, on the whole real line,

    psi_ab'(s)=(a^2-b^2)/[a*b*(exp(s)+exp(-s))+a^2+b^2],
    abs(psi_ab'(s))<=abs(a-b)/(a+b)=kappa.                (5)

The denominator is at least (a+b)^2, which proves the bound. Scalar
mean value therefore gives abs(psi_ab(s))<=kappa*abs(s), including
a=b. If A,B,h are positive, (A+h)/(B+h) lies between1 and A/B.
Apply this to A=a*z_0+b*z_1, B=b*z_0+a*z_1. With the same t as above,

    abs(log(m/m'))<=abs(psi_ab(t))<=kappa*abs(t).         (6)

Define the two positive paired contributions

    U_i=r_i*(a/m+b/m'),
    V_i=r_i*(b/m+a/m').

Their ratio has a SECOND exact half-map identity:

    V_i/U_i=(a*m+b*m')/(b*m+a*m'),
    log(V_i/U_i)=psi_ab(log(m/m')).                     (7)

Consequently abs(log(V_i/U_i))<=kappa^2*abs(t). The sign is also
exact, without assuming that either half-map is increasing:

    V_i-U_i=r_i*(a-b)^2*(z_0-z_1)/(m*m').               (8)

For a<b both halves reverse their respective order and (8) still has
the correct restored sign. For a=b the paired contributions agree.
For a fixed row of sigma this last case holds automatically.

Now sum over ALL rows; no choice of representatives or parity of I is
needed. Using the bijection sigma and (1), together with r_sigma=r,

    sum_i U_i=2*D_0(z), sum_i V_i=2*D_1(z).             (9)

For example the second summand in sum U is
sum_i r_i*K_i1/m_(sigma i), which becomes D_0 after replacing
i by sigma i. This is why row targets must be preserved by sigma.

If t>=0, equations(3),(7),(8) give

    U_i<=V_i<=exp((11/16)*t)*U_i

for every i. Positive summation and (9) give the SAME inequalities for
D_1/D_0. If t<=0 the bounds instead read
exp((11/16)*t)*U_i<=V_i<=U_i, and the same positive summation applies.
Finally S_0/S_1=D_1/D_0 because the two INDIVIDUAL column targets are
equal. Taking logarithms proves (4), including t=0. Neither the other
row pairs nor the third-column entries need to be comparable.

## 3. The complete cumulative-history theorem and its actual fixed column

Take any strictly positive cumulative seeds Q_0,Q_1 and use the literal
second-order recurrence

    Q_(n+2)=S(Q_(n+1)^2/Q_n), n>=0,                     (10)

with coordinatewise operations. Positivity holds at every step.
Let x_n=log(Q_n0/Q_n1). Equation(4) gives a gain lambda_n in[0,11/16]
at the actual bare input, with

    x_(n+2)=lambda_n*(2*x_(n+1)-x_n).

The reviewed dimension-free real pairStorage contracts by99/100 for
EVERY such gain and arbitrary initial real pair. Thus x_n and x_(n+1)
converge to zero along the whole history. The rest of the generic sector
theorem uses the positive compact absorber, the exact tied-column merge
with grouped kernel (K_i0+K_i1,K_i2) and targets (2c,d), and its derived
rank-at-most-two ALL-pairs theorem. An actual cluster's own merged orbit
converges to the common fixed column; the derived local basin then gives
finite entry and convergence of the original full pair. No fixed-point,
rank, velocity, local-attraction or entry premise is left in this client.

Here the common fixed column can also be identified directly by ONE
strictly monotone scalar equation. Put a_i=K_i0,b_i=K_i1,e_i=K_i2,
and define, for R>0,

    F(R)=sum_i r_i*e_i*R/(a_i+b_i+e_i*R).

Every summand has positive derivative
r_i*e_i*(a_i+b_i)/(a_i+b_i+e_i*R)^2. Therefore F is continuous and
strictly increasing, with limits0 at R down to0 and C at R to infinity.
Since 0<d<C, there is a unique R>0 satisfying F(R)=d.

Let q=(1,1,R). At this exact q, (1) implies D_0(q)=D_1(q), while

    D_0(q)+D_1(q)=C-F(R)=2c,
    R*D_2(q)=F(R)=d.

Hence D_0(q)=D_1(q)=c and S(q)=q literally. Its normalized anchored
representative at column2 is u=(1/R,1/R,1). The generic ALL-pairs theorem
may choose a priori its own positive normalized fixed column ustar.
Apply that theorem to the stationary pair (u,u): the pair is constant,
so uniqueness of a Hausdorff limit identifies ustar=u. Consequently
EVERY pair in(10) has Q_n/Q_n2 tending to this exact u, not merely some
profile depending on its seed.

## 4. SAME original input, explicit positive factors and arbitrary gauges

For the SAME literal positive K and any original positive auxiliary v,
the actual constructor uses Q_0j=1/v_j,Q_1j=1. It is covered by (10).
The original-projective R1 theorem therefore gives the literal matrix
limit

    Mstar_ij=r_i*K_ij*q_j/(a_i+b_i+e_i*R).              (11)

The positive row factors are r_i/(a_i+b_i+e_i*R); the positive column
factors are q_j. Every row sum is its own r_i. The column2 sum is F(R)=d;
reflection gives equal column0/1 sums, whose sum is C-d=2c. Thus BOTH
individual original margins are exactly r and (c,c,d). Arbitrary C>0
is retained, and no column factor, auxiliary or input matrix is reset.

This remains true for arbitrary positive row and column gauges

    H_ij=A_i*K_ij*B_j, A_i>0,B_j>0,

at those SAME original individual targets. The actual response identity is

    S_H(z)_j=B_j^(-1)*S_K(B*z)_j.                       (12)

It follows by cancellation of A_i in each row denominator; the remaining
B_j is outside the column sum. For an arbitrary cumulative H-history,
Z_n=B*Q_n satisfies the literal K-recurrence because
Z_(n+1)^2/Z_n=B*(Q_(n+1)^2/Q_n). Its seeds remain arbitrary positive.
In particular the original H constructor becomes Z_0=B/v,Z_1=B,
which need NOT be an all-ones current vector. ALL-pairs convergence,
not an invented canonical initialization, justifies the transfer.

For the original H iteration, the positive limiting factors are exactly

    row_i=r_i/[A_i*(a_i+b_i+e_i*R)],
    column_j=q_j/B_j.

They produce the SAME numerical Mstar in(11), so BOTH original individual
margins are preserved. This is exact gauge conjugacy at finite steps,
not a perturbation or a change of targets. Finite relabeling of rows and
columns simply relabels the corresponding targets, factors and limit.

## 5. Cross-shape scope and remaining open work

The result applies directly to positive m-by-3 kernels with arbitrarily
many distinct reflected row pairs and fixed rows, provided (1)--(3)
hold. Arbitrary third-column coefficients, positive reflected row masses,
and the third column target d are allowed. The number of rows is not
bounded and no matrix-rank/PSD hypothesis is supplied. Three or more rows
can give genuine rank3; the theorem also includes any rank loss.

The concrete three-row K=[[a,1,1],[1,a,1],[1,1,e]] is its special case,
but (1) does not require additional rows to duplicate those three rows.
The sector proof also works with any common upper bound r<=11/16 in(3),
without changing the conclusion. If all first two row coefficients agree,
their output tie is exact and the gain is zero.

This is an additional concrete client of the already closed abstract
sector theorem, not a new generic sector threshold. It does not control
arbitrary nonsymmetric kernels, large reflected-pair contrasts outside(3),
non-reflected individual row targets or unequal first two column targets.
It proves no unrestricted positive small-shape theorem or positive cyclic
itinerary. No specialized Lean implementation is claimed or requested here.

Direct reviewed inputs are SECTOR_CRITERION.md acc8ddfe (including the
rank-two-neighborhood PROOF.md c851c811 Section2 ALL-pairs bridge),
the unchanged ComplementPairStorage01ea13bb real-pair lemmas, and the
literal original-constructor/projective-R1 definitions. All original
normalizations, two-output/compactness prefixes and source scopes are
inherited exactly as described above. No computation or experiment is used.
