# Both cycle matchings increase on the same actual step

Agent2, 2026-11-17 UTC. Complete analytic corollary BEFORE use of the
reviewed d236c068 obstruction. No new example, numerical evaluation,
execution, or orbit search is used. This addresses the proposed second
matching of the SAME t=1 cycle, not a new convergence claim.

## 1. The second trace is physical

Retain K_s=I+P+sP^2, with (Pz)_i=z_(i+1), and the exact positive history
of CYCLIC_TRACE_ENTROPY_OBSTRUCTION.md. Both the identity matching
K_ii=1 and the forward matching K_i,i+1=1 have unit entries. With actual
previous row prior w=1/(K_s*zprev) define

    A_D=sum_j1/(Qprev_j*w_j),
    A_F=sum_j1/(Qprev_j*w_(j-1)).                (1)

Relabeling rows by the forward matching preserves the uniform-target
ordinary response exactly. Thus A_F is the same actual delayed-trace
construction for that relabeling, with the SAME raw Q and velocities.
Finite sum interchange gives its next value

    B_F=sum_i(K_s*zcurrent)_i/Q_(i+1).           (2)

For the SAME actual original matrix, its literal current expression is

    A_F=(C/3)*sum_j v_j/X_(j-1),j.

The unrenormalized velocity product identity is the same for BOTH
matchings. No channel or history is chosen independently.

## 2. Exact values at the already constructed boundary step

Use the prior paper's r>=2, k=2r-1, c=k/(2r), h=k^2/(4r^4),
current Q=(c,c,k/2), previous H=(c^2,h,h),
w=(1,1/k,1/k), and current z=(1,r^2,r^4). Equations(1)--(2) give

    A_F=k/c^2+(k+1)/h
       =4r^2/k+4r^4*(k+1)/k^2,
    B_F=(2/k)*(r^5+r^4+r^3+r^2+2r).            (3)

In particular B_F>2r^5/k. Moreover

    A_F/(r^4/k)=4/r^2+4+4/k
                <=1+4+4/3<9.

Together with the reviewed bounds for the identity matching,

    A_D<=9r^4/k, B_D>2r^5/k,

we have SIMULTANEOUSLY

    B_D/A_D>2r/9, B_F/A_F>2r/9.                 (4)

The very same physical bare input has product nu>1/(4r^2). At r=1024,
each matching's normalized Gamma therefore increases by more than
log(4/3), on the SAME actual step with both profiles already produced.

## 3. Fixed positive combinations do not cancel this circulation

Let F be any positive-valued, coordinatewise monotone, positively
one-homogeneous function on the positive quadrant. Examples are a
nonzero nonnegative weighted sum, a fixed weighted geometric mean,
minimum, and maximum. Equation(4) implies

    F(B_D,B_F)>= (2r/9)*F(A_D,A_F).

Hence for the corresponding normalized storage

    Gamma_F=log F(A_D,A_F)-(1/3)*sum_j log R_j,

the full entropy identity gives

    Gamma_F,next-Gamma_F
      >(1/3)*log(2r/729)>log(4/3), r=1024.      (5)

For each fixed continuous F in this class, finite-iterate continuity
preserves a strictly positive gain for every sufficiently small
positive s. These are strictly positive full-rank circulants and the
same fixed original seed as in the prior paper. A state-dependent
signed correction, a storage with different velocity dependence, or
a cumulative work law is not addressed by(5). No convergence or
divergence conclusion is inferred.
