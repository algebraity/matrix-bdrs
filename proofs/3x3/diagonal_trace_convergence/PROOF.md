# An explicit three-column convergence criterion from a delayed physical trace

Root, 2026-11-17 UTC. Complete derivation BEFORE use or specialized
implementation. This is a shorter alternative to the moving-tree work
in the proved near-diagonal theorem. It uses an ACTUAL delayed trace,
not a matrix inverse, an independent channel, or a fabricated history.
It preserves every earlier source and result. Independent full reviews
are required before promotion. No code, arithmetic control or trajectory
is used.

## 1. Literal kernel, actual recurrence and the finite entry criterion

First take a strictly positive3x3 matrix K with Kjj=1. Let

    alpha=min_(i!=j)Kij>0, beta=max_(i!=j)Kij,
    chi=beta^2/alpha, tauE=1/65536.

Here and below the same three labels identify rows and columns.
The original targets are BOTH C/3 at any C>0. Their common scale
cancels in the column response, so use raw ones for that response.
For arbitrary positive Q0,Q1 define the SAME actual history

    z_n=Q_n^2/Q_(n-1), Q_(n+1)=S_K(z_n), n>=1,
    R_j,n=Q_j,n/Q_j,n-1, T_n=sum_j R_j,n,
    K_n=-(1/3)*sum_j log nu_j(z_n)>=0,

where nu_j(z)=sum_i Kij*zj/(Kz)_i has raw total3.

The main sufficient conditions are the following FINITE inequalities:

    chi<1/82944, beta<=tauE/1152,
    B=log(1/alpha), N=ceil(2048sqrt3*B)+1,
    d=min(1/[4096*(N+1)],tauE/1536,1/16),
    4chi<=d^2/(288N).                           (1)

Under(1), every positive cumulative starting pair and every original
positive auxiliary converge, with positive factors of the SAME K
and BOTH original uniform margins C/3. We derive this conclusion
in Sections2--6. Since alpha<=beta, chi>=beta; thus(1) gives
0<alpha<=beta<1, B>0 and well-defined positive N,d.

## 2. One positive trace and a universal lower bound

Put O=K-I, so O has zero diagonal and nonnegative off-diagonal
entries. For n>=2, define the ACTUAL previous-input row weights

    w_j,n=1/(K z_(n-1))_j>0,
    D_n=K^T*w_n, Q_j,n=1/D_j,n.

These equalities follow directly from the previous ordinary output.
No inverse of K is used or assumed. Define the delayed positive trace

    A_n=sum_j (K z_(n-1))_j/Q_j,n-1
        =sum_j 1/(Q_j,n-1*w_j,n)
        =sum_j R_j,n*D_j,n/w_j,n.               (2)

Since Kjj=1 and K is positive, Dj>=wj, hence A_n>=T_n>0.
The normalized storage is

    Gamma_n=log A_n-(1/3)*sum_j log R_j,n>=log3. (3)

The lower bound uses T/(product R)^(1/3)>=3, or equivalently the
already proved uniform relative-entropy identity. Gamma is a
function of the actual finite history; it is not asserted to be
a memoryless function of two arbitrary profiles. Common geometric
gauges Q_n->a*b^n Q_n multiply A_n and every R_j,n by b, so(3)
is projectively invariant. Its value is finite for every positive
history after the stated ordinary-output prefix.

## 3. Exact circulation identity, including its sign

At one current time omit the n index, put w=w_n,D=D_n,R=R_n and

    f=O^T*w, D=w+f,
    sigma_j=(O^T*D)_j/Dj
           =sum_(i!=j)Kij*Qj/Qi>=0.

The next trace, defined by the NEXT actual input z=Q*R, is exactly

    A_(n+1)=sum_i (Kz)_i/Qi
            =sum_j Rj*(1+sigma_j).              (4)

This is just a finite sum interchange at the SAME physical Q,R,K.
Combining(2),(4) and O^T*D=f+(O^T)^2*w proves the exact identity

    A_(n+1)-A_n
      =sum_j [Rj/(wj*Dj)]*
                   [wj*((O^T)^2*w)_j-fj^2].    (5)

Every denominator is positive. The bracket can have either sign;
we do NOT assert a global nonnegative square loss for general K.
When O^2=0, its first term vanishes and(5) is precisely the
nonpositive square law of the identity/wall/fork/star supports.
The direct formula(2) remains positive even when graphwise guarded
interaction coordinates would be undefined.

## 4. The entire circulation error has a uniform physical bound

This section needs only beta<=1. Every entry of K then lies in
[alpha,1]. For EVERY positive z and every i,j,

    (Kz)_j/(Kz)_i<=1/alpha.

Consequently wi/wj<=1/alpha for the actual w in(2). Every row sum
of O^T is at most2beta, so every row sum of (O^T)^2 is at most
4beta^2. Therefore

    ((O^T)^2*w)_j/wj<=4beta^2/alpha=4chi.       (6)

Drop ONLY the negative fj^2 terms in(5) and use wj<=Dj:

    A_(n+1)-A_n
      <=sum_j Rj*((O^T)^2*w)_j/Dj
      <=4chi*sum_j Rj*wj/Dj
      <=4chi*T_n<=4chi*A_n.

Thus A_(n+1)<=(1+4chi)A_n. The actual product identity is

    sum_j log(R_j,n+1/R_j,n)=3K_n.

It holds for every positive bare input and is not a periodic-orbit
condition. Substituting in(3) gives the CLOSED actual every-step law

    Gamma_n-Gamma_n+1
       >=K_n-log(1+4chi)>=K_n-4chi, n>=2.       (7)

No entropy cutoff, selected graph, domain transport, matrix inverse,
shadowing estimate or uncharged switching term is present. The
fixed positive error4chi is retained and must be paid, not summed
away over an infinite history.

## 5. Curvature, force detection and actual finite terminal entry

The explicit reviewed curvature proof17ce5680 applies pointwise
with epsilon=beta and a_ij=Kij/beta. Then amax=1,amin=alpha/beta,
and epsilon*amax^2/amin=chi. Thus(1) derives the actual GLOBAL
0<Hess V<=7/8 for

    V(x)=sum_i log(1+sum_(j!=i)Kij*exp(xj-xi)).

The SAME global W construction and invariant terminal E=W+|v|^2/2
of3e4297a6 apply, with V<=W<=8V and tauE=1/65536. Their proofs
use this curvature bound, not a qualitative epsilon-limit argument.

There is also a direct actual absorber with the B in(1). Every
ordinary output ratio is a weighted average of ratios of entries
of K; since all entries lie in[alpha,1], every produced profile
has log diameter<=B and mean-zero norm<=sqrt3*B.

The finite detector98405727 uses only this actual position bound,
the off/diagonal entry upper bound beta, and the proved curvature/
terminal facts. Its calculations therefore give the SAME N,d in(1):
N consecutive actual forces of norm<=d force the FIRST output
into E<=tauE. Explicitly bounded-position telescoping gives outgoing
velocity<=5/4096<1/256. Cycle cancellation gives off-probability
mass<=12d+9beta and output W<=384d+288beta<=tauE/2. Thus the
outgoing kinetic energy and W together are at most tauE.

Equivalently, every N-step block avoiding that terminal set has
sum K_n>=d^2/72. Since(7) implies the weaker K_n/2-4chi bound,
the last condition in(1) pays its FULL fixed error. Every avoiding
block would decrease Gamma by at least d^2/288>0, contradicting
Gamma>=log3 after sufficiently many blocks. This proves finite
terminal entry for EVERY positive start. The invariant terminal
then proves entire actual-tail convergence to the unique balanced
direction. There is no supplied entry or future-velocity premise.

## 6. Original matrix, row normalization and nonvacuity

The delayed trace is also a literal function of the ORIGINAL state.
At original time t=n-1>=1, let X_t be its current matrix and v_t
its auxiliary. The actual scaled-output identity gives

    v_t,j=R_j,n,
    X_t,jj=(C/3)*Q_j,n/(K z_(n-1))_j,
    A_n=(C/3)*sum_j v_t,j/X_t,jj.                (8)

Thus Gamma_n is exactly

    log[(C/3)*sum_j v_t,j/X_t,jj]
                            -(1/3)*sum_j log v_t,j.

This requires no reconstruction from a hypothetical past. The
finite-history expression(2) proves its identity with the actual
current matrix/auxiliary, after the honest first-output prefix.

The literal deterministic original seed is Q0=1/v0,Q1=ones.
Common C/3 target scaling cancels from S. The exact cumulative
and original output identities give the same limit as in the
reviewed near-diagonal proof:

    Mstar_ij=(C/3)*Kij*qstar_j/(Kqstar)_i.

Its factors are positive; row sums and the stationary raw column
posterior give BOTH original C/3 margins. The SAME K and original
auxiliary initialization are retained.

For a general positive original matrix H, set Kij=Hij/Hii.
Positive row scaling cancels exactly in S and in the first original
row normalization. With the SAME original auxiliary, the complete
matrix histories of H and K consequently agree from their first
output onward. Hence(1) tested on this row-normalized K is also
a sufficient convergence criterion for H. Its limit factors for K
give factors for H by dividing the row factors by Hii.

The criterion is nonvacuous for every fixed positive off-diagonal
pattern: Kii=1,Kij=epsilon*a_ij gives chi=epsilon*amax^2/amin,
B=log(1/(epsilon*amin)), N of order log(1/epsilon), and d of
inverse-log order. Thus all inequalities in(1) hold for every
sufficiently small positive epsilon. Unlike that asymptotic
corollary, (1) is a finite pointwise test for the original entries;
no fixed-pattern parameterization is required if it is directly met.

This complete analytic derivation requires independent full gates
before promotion or formal use. No numerical threshold was evaluated,
and full specialized Lean verification is not supplied here. The
criterion does not settle arbitrary positive3x3 or all3xn/mx3.
