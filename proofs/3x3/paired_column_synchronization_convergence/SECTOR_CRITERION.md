# Global convergence from one synchronized pair of three columns

Agent2, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
This proves an abstract all-pair criterion for positive m-by-3 kernels
and derives it for a literal full-rank positive three-by-three family.
There is no supplied work, future-velocity, entry, local-basin or
periodic-exclusion premise in the concrete theorem. No code, parameter
campaign or numerical evaluation is used. Earlier sources stay fixed.

## 1. Statement, literal recurrence and the concrete new family

For a finite positive m-by-3 kernel K and positive original targets
r,c of equal total, let

    S_K(z)=c/[K^T(r/(Kz))],
    Q_(n+1)=S_K(Q_n^2/Q_(n-1)), n>=1.

Both initial cumulative profiles are arbitrary positive. All vector
operations in the recurrence are componentwise. A global sector for
ONE fixed column pair means the following inequalities at EVERY z>0:

    d=log(z1/z2)>=0 ==> 0<=log(S_K(z)1/S_K(z)2)<=r0*d,
    d<=0 ==> r0*d<=log(S_K(z)1/S_K(z)2)<=0,
    r0=11/16.                                      (1)

The two inequalities include d=0 and require exact output equality
there. Under(1), EVERY positive initial pair converges to the unique
positive scaling direction of K, and the literal original matrix
sequence converges with positive factors and BOTH original marginals.
Sections2--4 derive this conclusion from(1), with every auxiliary
global and local ingredient supplied by existing proved sources.

The concrete theorem has NO assumed sector. Let

    K=J+diag(b,b,d), b>0,d>0,
    [b/(b+2)]^2<=11/16,                            (2)

and prescribe BOTH original marginals C/3 for ANY C>0. Section5
derives(1) directly from this SAME K. Thus every positive original
auxiliary and every positive cumulative initial pair converge for
ALL matrices(2), with no restriction at all on the third enhancement d.
For example, the whole exact range0<b<=4 satisfies(2), since
[b/(b+2)]^2<=4/9<11/16. No finite parameter is selected or tested.
This includes arbitrarily large contrast as d grows; it is not a
neighborhood-radius or small-perturbation conclusion.

## 2. The already proved common norm applies globally to this sector

We use ONLY the exact real-pair norm from Section3 of the complete
`proofs/3x3/symmetric_complement_convergence/PROOF.md`. Its proof is
independent of that kernel's response, small-gap tube and label word.
For completeness its fixed objects and conclusion are

    rho=99/100, A_t=[[2t,-t],[1,0]], A=A_(11/16),
    P0=[[1,-11/16],[-11/16,11/16]],
    N(v)=sup_(j>=0) rho^(-j)*|(A^j v)1|,
    N(A_t v)<=rho*N(v), EVERY real v,0<=t<=11/16. (3)

This is a finite genuine norm: A^T P0 A=(11/16)P0 and
11/16<rho^2 bound all powers; observations at j=0,1 make it
positive definite. Index shifting contracts A. The source proves
|(A^j(0,1))1|<=rho^(j+1) at ALL nonnegative integers, which
contracts A_0 too. Every A_t is a convex combination of A_0,A;
the norm triangle inequality proves(3). Thus(3) is not a presumed
joint stability fact or a common quadratic-form assumption.

For the actual history put D_n=log(Q_n,1/Q_n,2). The SAME bare
input has logarithmic pair difference2D_n-D_(n-1). Condition(1)
therefore gives an actual number0<=t_n<=11/16 with

    D_(n+1)=t_n*(2D_n-D_(n-1)).

When the bare difference is zero take t_n=0, using its exact output
equality. Apply(3) at every n, with no smallness or entry condition:

    N(D_n,D_(n-1))<=rho^(n-1)*N(D_1,D_0), n>=1.

Consequently D_n->0 for the WHOLE sequence of every positive pair.
The background coordinate and every later gain may vary arbitrarily;
they were not frozen or assigned a fictitious scalar recurrence.

## 3. The synchronized axis has an exact positive two-column dynamics

Let L be the positive m-by-2 kernel and grouped targets

    L_i0=K_i1+K_i2, L_i1=K_i3,
    r_group=r, c_group=(c1+c2,c3).

At an axis input z=(x,x,y), the row denominators of K and L agree.
Let D_j=sum_i r_i*Kij/(Kz)_i. Condition(1) at its zero input gap
gives S_K(z)1=S_K(z)2=:xplus. Hence

    D1=c1/xplus, D2=c2/xplus,
    S_L(x,y)0=(c1+c2)/(D1+D2)=xplus,
    S_L(x,y)1=c3/D3=S_K(z)3.                     (4)

This derivation uses the ACTUAL individual target vectors. It does
not silently give each duplicated column the grouped target mass.
Componentwise extrapolation commutes with (x,y)->(x,x,y) for two
axis profiles. Thus the FULL recurrence restricted to that axis is
exactly the recurrence for L at its positive grouped targets.

The already complete all-positive rank-at-most-two theorem
`proofs/general/rank_two_arc_reflection/CHORD_GLOBAL_CONVERGENCE.md`
applies: L has two columns, positive entries and matching total.
Every positive initial pair on this axis therefore converges in
direction to one positive fixed column. No scalar convergence,
entry, factorization or kinetic premise is supplied here.

A positive fixed column of K exists and is unique in direction by
the convex scaling proof in
`proofs/general/local_convergence/PROOF.md`, Section1. At that
fixed column, (1) forces its own pair gap to be zero since r0<1.
It therefore belongs to this axis and equals the lifted fixed
direction in(4). If a positive projective fixed column has a scalar
eigenvalue, equal target totals force that eigenvalue to be one:
its actual row projection has total C, while its intermediate
column ratios give total C divided by that eigenvalue. Thus there
is no different projective equilibrium left implicit in(4).

## 4. Compact omega limits and actual local attraction close all histories

Anchor every log profile at column3. For a positive K the ordinary
output ratios obey the literal uniform bounds

    (c_j/c3)*min_i(K_i3/K_ij)
       <=S_K(z)j/S_K(z)3
       <=(c_j/c3)*max_i(K_i3/K_ij).              (5)

Indeed the column-denominator ratio is a positive weighted mean of
the fixed row entry ratios. Hence EVERY produced anchored log is in
one fixed compact rectangle B. After two ordinary outputs both
state components belong to B, and B times B is forward invariant.
Its boundary is at finite log values and still represents positive
profiles; no zero-containing scaling problem is introduced.

The continuous actual pair map consequently has a nonempty compact
omega-limit set Omega, which is forward invariant. Section2 proves
that BOTH state components of every point of Omega lie on the
pair-equality axis. For any y in Omega, its OWN whole forward orbit
stays in Omega and converges to the fixed pair ystar by(4) and the
two-column theorem. Closedness of Omega gives ystar in Omega.

The same universal positive-matrix local proof cited above derives
an open attracting neighborhood U of ystar for the FULL original
pair map, without any global convergence assumption. Its exact
linearized ordinary spectrum is self-adjoint with modes0<=mu<1;
the induced pair modes have a positive quadratic contraction norm,
including the nilpotent mu=0 case. Smoothness gives an actual open
contracting basin. A fixed linear change from its target-centered
gauge to column3 anchoring preserves that open basin.

Since ystar is an ACTUAL cluster point, the original orbit enters
U at a finite time. The local theorem then proves whole-sequence
convergence. This is not convergence of a summably forced scalar
surrogate or an assumption that compactness alone implies entry.
Every positive initial pair is covered by(5), including arbitrary
initial previous/current directions before the produced prefix.

## 5. Direct same-kernel sector for J+diag(b,b,d)

Use raw equal targets one; the original common C/3 cancels from S.
At any z>0 let

    m1=(1+b)z1+z2+z3, m2=z1+(1+b)z2+z3,
    m3=z1+z2+(1+d)z3, w_i=1/m_i.

If z1>=z2, then m1>=m2 and w1<=w2. The ACTUAL output pair is

    S1/S2=[w1+(1+b)w2+w3]/[(1+b)w1+w2+w3]>=1.

Dropping only the COMMON positive w3 reduces the denominator's
relative contribution and increases this ratio. With

    f_b(R)=[1+(1+b)R]/[(1+b)+R], R>=1,

we therefore have S1/S2<=f_b(m1/m2). Adding the common positive
z3 to m1,m2 also damps their ratio, so

    1<=m1/m2<=f_b(z1/z2).

The function f_b is increasing. These are SAME-input comparisons,
not truncation of the physical recurrence to two rows. In particular

    0<=log(S1/S2)<=psi_b(psi_b(log(z1/z2))),
    psi_b(t)=log f_b(exp t).

Writing a=1+b, direct differentiation on EVERY real t gives

    psi_b'(t)=(a^2-1)/[a(exp t+exp(-t))+a^2+1]
                <=(a^2-1)/(a+1)^2=b/(b+2)=kappa.

Since psi_b(0)=0, it is increasing and |psi_b(t)|<=kappa|t|.
Swapping the two SAME equal-parameter rows and columns proves
the corresponding negative-gap case; the third denominator and
targets are unchanged. Thus at EVERY positive input, including
exact ties,

    sign(log S1/S2)=sign(log z1/z2),
    |log(S1/S2)|<=kappa^2*|log(z1/z2)|.           (6)

The third enhancement d appears only in the positive common w3;
no bound on it was imposed. Condition(2) makes(6) the exact global
sector(1). Sections2--4 prove unconditional all-pair convergence
for the concrete family, rather than assuming its scalar or work law.

## 6. SAME original matrix, positive factors, gauges and limits of scope

An explicit positive fixed column and limit can also be supplied.
For t>0 let

    a_b(t)=[sqrt(1+4bt)-1]/(2b),
    a_d(t)=[sqrt(1+4dt)-1]/(2d).

Both increase continuously from zero to infinity, so there is one
unique k>0 with2a_b(k)+a_d(k)=1. Put v=(a_b(k),a_b(k),a_d(k)).
Then v_i+beta_i*v_i^2=k for beta=(b,b,d), and
(Kv)_i=k/v_i. The SAME K has the literal fixed column v, and its
limiting matrix and positive factors at the ORIGINAL total are

    Mstar=[C/(3k)]*diag(v)*K*diag(v),
    row_factor_i=C*v_i/(3k), column_factor_j=v_j.

Each row and column sum is exactly C/3. K is full rank, since
x^T K x=(sum x)^2+b*x1^2+b*x2^2+d*x3^2>0 for x!=0.
The original canonical cumulative seed Q0=1/v_initial,Q1=ones is
one of the arbitrary positive pairs already covered. The literal
cumulative matrix reconstruction, a smooth scalar-invariant
function of2u_n-u_(n-1), therefore converges to Mstar without
replacing the original auxiliary or restarting its history.

For any positive diagonal D,E, the row/column-gauged input H=DKE
has S_H(q)=E^-1 S_K(Eq), with the SAME targets. All positive pairs
conjugate, including H's honest canonical original seed, so the
same global result holds for H. Its positive factors are
C*v_i/(3k*D_i) and v_j/E_j; their product with H is exactly Mstar.
Both original prescribed margins and the original input H are
therefore retained. This is not a transposition of the dynamics.

The ABSTRACT criterion(1) is not asserted for every positive
m-by-3 kernel. The concrete all-pair theorem is exactly(2), its
positive gauges and any relabeling of the equal enhanced pair.
It leaves the remaining positive commuting parameters, arbitrary
three unequal enhancements, chiral kernels and unrestricted
positive3x3/3xn/mx3 convergence open. No specialized Lean, scalar
energy replacement, periodic exclusion, numerical certificate,
coefficient campaign, solver or frozen-source edit is claimed.
