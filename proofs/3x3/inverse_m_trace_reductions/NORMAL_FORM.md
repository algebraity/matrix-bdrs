# Every positive symmetric three-label inverse-M map has the clock form

Root, 2026-11-17 UTC. Complete finite derivation BEFORE use.
This identifies the exact domain of the current static entropy question.
It neither proves the entropy inequality nor identifies arbitrary physical
histories with this class. No solver, CAS, numerical coefficient, root,
orbit or compiler is evaluated. Independent full mathematical gates are
required before adoption.

## 1. Statement and precise class

Let P be a strictly positive symmetric stochastic three-by-three matrix.
Assume P is invertible and its inverse has nonpositive off-diagonal
entries. The inverse condition, rather than positive semidefiniteness
alone, is essential throughout.

There is a UNIQUE strictly positive probability vector a and k>0 such
that

    P=diag(d)+a*a^T/k, d_i=1-a_i/k>=0.                 (1)

Equivalently k>=max_i a_i. At most one d_i is zero. All d_i are
strictly positive exactly when EVERY off-diagonal entry of P^(-1)
is strictly negative. Thus the strict inverse-M part is EXACTLY the
unequal-clock class with k>max a, not a smaller subset of that class.

Conversely every a>0 with sum a=1 and k>=max a, with at most one
equality a_i=k, gives a strictly positive symmetric stochastic
invertible matrix with the stated inverse sign. The representation
is unique without any quotient by scale or relabeling.

All indices below are the three distinct labels i,j,l. Coordinate
square roots are the strictly positive real roots.

## 2. Positive definiteness follows from the inverse sign

Put L=P^(-1)-I. Stochasticity gives P*ones=ones and hence
P^(-1)*ones=ones. Thus L has zero row sums. It is symmetric and
L_ij<=0 for i!=j, so, writing w_ij=-L_ij>=0,

    h^T L h=sum_(i<j) w_ij*(h_i-h_j)^2>=0.

Consequently P^(-1)=I+L is positive definite. Its inverse P is
positive definite as well, and det P>0. This establishes the sign
needed for the cofactor argument below; invertibility or stochasticity
alone would not justify it.

## 3. Explicit construction, signs and uniqueness

Define

    t_i=sqrt(P_ij*P_il/P_jl)>0, T=t_0+t_1+t_2,
    a_i=t_i/T, k=1/T^2.                              (2)

Since all off-diagonal entries are positive and P is symmetric,

    t_i*t_j=P_ij, a_i*a_j/k=P_ij, i!=j.

Stochasticity now fixes the diagonal:

    P_ii=1-t_i*(T-t_i)
        =(1-t_i*T)+t_i^2=d_i+a_i^2/k,
    d_i=1-t_i*T=1-a_i/k.                            (3)

For the complementary pair j,l, the exact three-by-three cofactor is

    (P^(-1))_jl
      =(P_ji*P_il-P_jl*P_ii)/det P
      =-P_jl*d_i/det P.                            (4)

The positive P_jl and det P show d_i>=0. They also show the precise
strict-sign equivalence in Section1. Thus k>=max a follows from
the declared inverse sign, rather than being imposed on a free clock.

If two d_i vanished, the diagonal matrix diag(d) would have rank
at most one. Its sum with a*a^T/k would have rank at most two,
contradicting invertibility. Hence there is at most one zero.

For uniqueness, any representation of the form(1) has
b_i=a_i/sqrt(k)>0 and b_i*b_j=P_ij for i!=j. These three equations
force b_i=t_i. The probability normalization sum a=1 then gives
sqrt(k)*T=1, so both a and k are exactly(2).

## 4. Converse, including the weak-sign boundary

Start from a>0, sum a=1, k>=max a and at most one d_i=0. Define
P by(1). Every off-diagonal entry is strictly positive, and each
diagonal is d_i+a_i^2/k>0. Symmetry is explicit and

    P*ones=d+a/k=ones.

For any nonzero h,

    h^T P h=sum_i d_i*h_i^2+(a dot h)^2/k>0.          (5)

Indeed equality would force h_i=0 at every positive d_i, of which
there are at least two. If a single zero d remains, the last square
and its strictly positive a_i force that remaining h_i=0 as well.
Thus P is positive definite and invertible. The same exact cofactor
formula(4) gives all inverse off-diagonal signs, including equality.
No Sherman-Morrison division by a zero d_i is needed.

## 5. Every weak inverse sign is a limit of strict inverse signs

Let P satisfy Section1, possibly with inverse off-diagonal zeros.
Keep L=P^(-1)-I and, for epsilon>0, set

    A_epsilon=I+L+epsilon*(3I-J),
    P_epsilon=A_epsilon^(-1),                       (6)

where J has every entry one. The matrix A_epsilon is symmetric
positive definite, has row sums one, and has STRICTLY negative
off-diagonal entries. Its inverse is symmetric stochastic.

For completeness this inverse is strictly positive. Choose a real
q>max(1,max_i (A_epsilon)_ii). Then

    N=I-A_epsilon/q

has strictly positive entries and row sums 1-1/q in(0,1).
Its infinity operator norm is this row sum. The convergent Neumann
series

    A_epsilon^(-1)=(1/q)*sum_(n>=0) N^n

therefore has strictly positive entries, since its n=1 term already
does. It is stochastic because A_epsilon*ones=ones.
Furthermore P_epsilon^(-1) has strictly negative off-diagonal
entries by construction, and P_epsilon tends to P as epsilon
decreases to zero, by continuity of inverse on invertible matrices.
By Sections1--4 each P_epsilon has the strict clock parametrization.

## 6. Exact implication for the static entropy question, and limits

For a positive probability z and any positive comparison p keep the
SAME finite functions

    A_P,z(p)=sum_i z_i*(Pp)_i^2/p_i,
    B_P,z(p)=(P^2 z) dot p>0,
    rho_P,z=z*P(1/(Pz)),
    s_P,z=(rho_0*rho_1*rho_2)^(1/4).                (7)

All these expressions and the ratio A/B are continuous in P on
strictly positive stochastic matrices. Consequently the following
is a CONDITIONAL reduction, not an asserted entropy inequality:

    If A/B>=s is proved for EVERY a>0, sum a=1,
    k>max a, positive z and positive comparison p,
    then it holds for EVERY P in Section1 and such z,p.

For strict inverse signs this is exactly the representation(2).
For weak inverse signs apply the proposed inequality at P_epsilon
and take its limit for each fixed positive z,p. Denominators stay
strictly positive at P. This covers every p without a uniform
convergence or optimizer-continuity assertion.

The exact quadratic and scalar dual sources39f3a078/c00dadeb can
therefore be understood, after their own independent gates, as a
route to the entire THREE-label positive symmetric inverse-M static
problem. Their missing shared-entropy sign is still missing. The
normal form proves no arbitrary-PSD closure, actual physical-prior
inequality, cumulative signed-T payment or general3x3/3xn/mx3
convergence. No fourth label or independent target has been added.
