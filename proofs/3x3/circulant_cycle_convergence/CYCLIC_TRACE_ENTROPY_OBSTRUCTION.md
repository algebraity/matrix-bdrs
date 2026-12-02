# The full entropy gain does not always pay the cyclic delayed trace

Agent2, 2026-11-17 UTC. Complete analytic derivation BEFORE use. This
paper tests the actual delayed trace of35135063, including its full
entropy gain. It gives a positive-history obstruction to universal
one-step descent of that particular Gamma. It does not assert a
nonconvergent orbit. No code, numerical evaluation, root approximation,
solver, or period search is used. All prior papers remain unchanged.

## 1. Actual cycle and the precise sign under consideration

Indices are modulo three, with (Pz)_i=z_(i+1). First use the literal
nonnegative boundary kernel K0=I+P and raw equal targets one. For every
positive input z,

    S(z)=1/[K0^T*(1/(K0*z))].

Every row and column of K0 has two positive entries, so all denominators
are positive. For an actual positive cumulative history,

    z_n=Q_n^2/Q_(n-1), Q_(n+1)=S(z_n),
    w_n=1/(K0*z_(n-1)), D_n=K0^T*w_n=1/Q_n,
    R_n=Q_n/Q_(n-1),
    A_n=sum_j R_j,n*D_j,n/w_j,n,
    Gamma_n=log A_n-(1/3)*sum_j log R_j,n, n>=2.

The exact product identity is

    product_j(R_j,n+1/R_j,n)=1/product_j nu_j(z_n),
    nu_j(z)=sum_i K0_ij*zj/(K0*z)_i.

Consequently, with A=A_n and B=A_(n+1),

    Gamma_(n+1)-Gamma_n
      =(1/3)*log[(B/A)^3*product_j nu_j(z_n)].     (1)

This includes the FULL actual KL term. A positive right side disproves
the possible one-step bound Gamma_next<=Gamma. It does not contradict
the proved bounds retaining a positive circulation error.

## 2. An exact matched current pair

Choose an integer r>=2 and set

    k=2r-1, c=k/(2r), h=k^2/(4r^4),
    z=(1,r^2,r^4), w=(1,1/k,1/k),
    Q=(c,c,k/2), H=(c^2,h,h).

All entries are strictly positive. Direct multiplication gives

    K0^T*w=(2r/k,2r/k,2/k)=1/Q,
    Q^2/H=(1,r^2,r^4)=z.                       (2)

Thus the desired outgoing bare input is exactly z. To ensure the row
prior w is physical, rather than an arbitrary positive vector, define

    b=(1/2,1/2,k-1/2), O=H^2/b.

Then b>0 and

    K0*b=(1,k,k)=1/w,
    S(b)=Q, H^2/O=b.                           (3)

In particular Q=S(H^2/O) is an actual output with the same H and O.
The matching in(2)--(3) is literal, including the common scale.

## 3. Both current and previous states are produced in one history

We also make H an earlier output in that SAME history. Put

    a=2c^2, b0=2c^2*h/(2c^2-h),
    zold=(a-b0/2,b0/2,b0/2).

Since h=c^2/r^2 and r>=2, one has 0<h<c^2, so 0<b0<a and
zold>0. Its row sums are

    K0*zold=(a,b0,a).

The resulting inverse output is

    K0^T*(1/(K0*zold))
       =(2/a,1/a+1/b0,1/a+1/b0)
       =(1/c^2,1/h,1/h)=1/H.                   (4)

Define Pold=O^2/zold>0 and start the cumulative recurrence at

    Q0=Pold, Q1=O.

Equations(3)--(4) give exactly

    Q2=H, Q3=Q, Q4=S(z).

Thus at n=3 both current Q and previous H are actual ordinary outputs
from one positive history. No separate admissible predecessor is
silently substituted, and no fake periodic scaling is imposed.

## 4. An entirely rational strict gain

At the current n=3, use (2) in the actual delayed trace. Direct summation
gives

    A=4r^2/k^2+8r^4/k.

For the NEXT delayed trace, the exact finite-sum identity is

    B=sum_i(K0*z)_i/Q_i
      =(2/k)*(r^5+r^4+2r^3+r+1).                (5)

For r>=2, the elementary inequality r^2*k>=4 gives

    A<=9r^4/k, B>2r^5/k, hence B/A>2r/9.        (6)

The actual raw bare-input masses are

    nu0=1/(1+r^2)+1/(1+r^4),
    nu1=r^2/(1+r^2)+1/(1+r^2)=1,
    nu2=r^2/(1+r^2)+r^4/(1+r^4).

They have sum three. In particular

    nu0>1/(2r^2), nu2>1/2,
    product_j nu_j>1/(4r^2).                   (7)

Combining(6)--(7) in(1) yields

    Gamma4-Gamma3>(1/3)*log(2r/729).            (8)

Take the literal integer r=1024=2^10. Since

    2r/729=2048/729>(4/3)^3

(cross multiplication gives2048>1728), the complete actual gain is

    Gamma4-Gamma3>log(4/3)>0.                   (9)

Only rational equalities and inequalities were used before taking the
strictly increasing logarithm. No asymptotic estimate is needed.

## 5. Strictly positive circulants and the SAME original start

Now fix r=1024 and the positive rational vectors Pold,O above. For

    Ks=I+P+sP^2, 0<=s<=1,

start its ACTUAL recurrence at Q0=Pold,Q1=O. Every fixed finite iterate
and its delayed trace are continuous in s at zero: the formulas are
finite sums, products, and reciprocals of positive quantities, whose
denominators remain positive at s=0. The logarithms in Gamma have
positive arguments there. Hence(9) gives an s0>0 such that for EVERY

    0<s<s0, s<1,

the SAME actual positive history still has Gamma4-Gamma3>0. Ks is
strictly positive, belongs to the requested circulant family with t=1,
and has determinant

    det Ks=2+s^3-3s=(1-s)^2*(s+2)>0.

This is an analytic positive-family obstruction; no numerical s0 or
evaluated finite-s certificate is supplied. The final claim is about
strictly positive full-rank kernels, not solely their boundary limit.

For the literal original dynamics take

    M_original,s=Ks*diag(O), v_original=O/Pold.

These are strictly positive for s>0. The exact cumulative seed is
seed(Ks,Q)=(M_original,s,v_original). Thus Gamma3 and Gamma4 above
are the literal original-state delayed trace at original times two
and three. With BOTH targets C/3 for ANY C>0 the common scale cancels
from S, so the same cumulative history and the same strict gain hold.
The original formula is exactly

    Gamma_n=log[(C/3)*sum_j v_(n-1),j/X_(n-1),jj]
                          -(1/3)*sum_j log v_(n-1),j.

This formula follows directly from the exact seed and scaled-output
identities with reference kernel Ks, whose diagonal equals one. The
original column-gauged matrix M_original,s itself is retained. Thus the
original matrix, auxiliary, and targets are explicitly bound; no
abstract prior or independent positive channel is used.

The conclusion concerns ONE STEP of this particular delayed storage,
even after both cumulative directions have been produced. It supplies
no periodic orbit, divergence, failure of eventual convergence, or
failure of a corrected or multistep energy. The remaining circulant
task is a genuine whole-history compensation mechanism or an actual
counterexample to convergence. Independent full mathematical gates
are required before using this new obstruction.
