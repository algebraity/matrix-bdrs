# A completed-square circulation bound for the actual delayed trace

Root, 2026-11-17 UTC. Complete derivation BEFORE specialized implementation
or use. This companion preserves the frozen217-line criterion35135063.
It gives an improved actual trace estimate for EVERY positive square
matrix, and a weaker sufficient convergence test in the same3x3 setting.
All new conclusions require independent full mathematical reviews. No
numerical calculation, trajectory, solver query or Lean code is used.

## 1. General positive square kernel and literal physical history

Let the dimension be an integer p>=2. Take any strictly positive p-by-p
kernel K with Kjj=1; there is no upper bound on its off-diagonal entries.
Use both uniform original target vectors C/p for any C>0. Their common
scale cancels from the raw response

    S_K(z)=1/[K^T*(1/(Kz))].

Every division is componentwise. Given arbitrary positive cumulative
starts Q0,Q1, use the actual recurrence

    z_n=Q_n^2/Q_(n-1), Q_(n+1)=S_K(z_n), n>=1,
    R_n=Q_n/Q_(n-1), T_n=sum_j R_j,n,
    nu_j(z)=sum_i Kij*zj/(Kz)_i,
    KL_n=-(1/p)*sum_j log nu_j(z_n)>=0.

Here sum_j nu_j=p; arithmetic-geometric mean proves the last sign.
From the honest ordinary-output prefix n>=2 put

    w_n=1/(Kz_(n-1)), D_n=K^T*w_n=1/Q_n,
    A_n=sum_j 1/(Q_j,n-1*w_j,n)
       =sum_j R_j,n*D_j,n/w_j,n,
    Gamma_n=log A_n-(1/p)*sum_j log R_j,n.

Because Kjj=1, Dj>=wj and A_n>=T_n>0. Arithmetic-geometric mean gives
Gamma_n>=log p. These quantities belong to the SAME actual history;
there is no arbitrary channel, supplied prior, or matrix inverse.
The proof below uses no bound on the ratios of entries of w.

## 2. Exact signed identity and the completed square

Write O=K-I and f=O^T*w, so D=w+f. All off-diagonal entries of O are
strictly positive. For each j define finite kernel constants

    b_j=sum_(i!=j) Kij*Kji,
    theta_j=max_(k!=j) [sum_(i!=j,k) Kij*Kki]/Kkj,
    delta_j=b_j+theta_j^2/4, delta=max_j delta_j.

The set in the maximum is nonempty because p>=2. Empty inner sums
are zero; in particular theta_j=0 when p=2. All constants are finite
and nonnegative, and b_j>0. Sum interchange gives, for EVERY w>0,

    ((O^T)^2*w)_j
      =b_j*wj+sum_(k!=j) [sum_(i!=j,k) Kij*Kki]*wk
      <=b_j*wj+theta_j*sum_(k!=j) Kkj*wk
      =b_j*wj+theta_j*fj.                       (1)

At the same actual current time the next delayed trace is

    A_next=sum_i (Kz)_i/Qi
          =sum_j Rj*(1+(O^T*D)_j/Dj).

Combining this with A=sum_j Rj*Dj/wj yields EXACTLY

    A_next-A=sum_j [Rj/(wj*Dj)]*
                       [wj*((O^T)^2*w)_j-fj^2]. (2)

The identity is independent of dimension. For clarity, its bracket comes
from wj*(O^T*D)_j-fj*Dj with O^T*D=f+(O^T)^2*w and Dj=wj+fj.
It can have either sign; no global square descent is asserted.

Retain the negative square in(2). By(1),

    wj*((O^T)^2*w)_j-fj^2
      <=b_j*wj^2+theta_j*wj*fj-fj^2
      =delta_j*wj^2-(fj-theta_j*wj/2)^2
      <=delta*wj^2.                             (3)

All denominators in(2) are positive. Thus

    A_next-A<=delta*sum_j Rj*wj/Dj
             <=delta*T<=delta*A,
    A_next<=(1+delta)*A.                         (4)

No physical cone or image-ratio estimate was discarded into a factor
1/min K. This bound is valid for every positive w, hence in particular
for the actual inverse row prior.

The literal response also gives R_next/R=1/nu(z). Therefore

    sum_j log(R_j,next/Rj)=p*KL_n,
    Gamma_n-Gamma_next>=KL_n-log(1+delta)
                      >=KL_n-delta, n>=2.       (5)

This is a universal positive-square-matrix step law. Its fixed error
is retained; no infinite work-budget or convergence conclusion is
inferred for arbitrary p or arbitrary K.

## 3. Simple entrywise bound and the improvement for three columns

Let alpha and beta be the minimum and maximum positive off-diagonal
entries of K, and chi=beta^2/alpha. Counting terms gives

    b_j<=(p-1)*beta^2,
    theta_j<=(p-2)*beta^2/alpha=(p-2)*chi,
    delta<=(p-1)*beta^2+((p-2)*chi)^2/4.          (6)

For p=3 this becomes the particularly simple bound

    delta<=2*beta^2+chi^2/4.                      (7)

For a fixed positive pattern Kij=epsilon*aij off the diagonal,
write b_j^a=sum_(i!=j)aij*aji and

    theta_j^a=max_(k!=j) [sum_(i!=j,k)aij*aki]/akj.

Then delta=epsilon^2*max_j[b_j^a+(theta_j^a)^2/4] EXACTLY. In contrast,
the older valid4chi error is of first order in epsilon. No limit over
histories or state-dependent epsilon threshold is involved.

Under chi<1/82944 one has beta<=chi, and consequently

    delta<=9chi^2/4<4chi.                        (8)

This compares the two explicit error bounds throughout the curvature
regime. The exact kernel-specific delta may be smaller than(7).

## 4. A complete strengthened positive3x3 convergence criterion

For p=3 take the SAME original targets C/3, and set

    tauE=1/65536,
    B=log(1/alpha), N=ceil(2048sqrt3*B)+1,
    d=min(1/[4096*(N+1)],tauE/1536,1/16).

The following finite conditions suffice:

    chi<1/82944, beta<=tauE/1152,
    delta<=d^2/(144N).                          (9)

One may replace the last condition by the stronger but simpler test
2beta^2+chi^2/4<=d^2/(144N). No runtime premise is part of(9).
The first condition implies 0<alpha<=beta<1, so B,N,d are well-defined
and positive. All constants depend only on the input matrix.

Here are the complete links from the reviewed physical lemmas to entry.
The explicit curvature proof17ce5680 applies with epsilon=beta and
amax=1, amin=alpha/beta. Its smallness parameter is exactly chi, so
it derives GLOBAL0<Hess V<=7/8 for the same actual potential

    V(x)=sum_i log(1+sum_(j!=i)Kij*exp(xj-xi)).

The global energy/terminal proof3e4297a6 then derives its actual dual
storage W with V<=W<=8V and the invariant attracting terminal set
E=W+||v||^2/2<=tauE. No supplied energy or basin premise is used.
Every produced output has log diameter at most B because every entry
of K lies in[alpha,1]; its mean-zero norm is at most sqrt3*B.
The finite-block detector98405727 uses precisely that position bound,
this global curvature/terminal calculus, and beta<=tauE/1152. It proves
that N consecutive actual forces of norm at most d put the FIRST
output into that terminal set. Its estimates are outgoing velocity
at most5/4096 and W at most384d+288beta<=tauE/2. Hence every N-step
block that avoids the terminal set has

    sum_(block) KL_n>=d^2/72.                    (10)

These are the same physically derived lemmas used in Sections5--6 of
the frozen criterion35135063; none depends on the old4chi trace bound.
Apply the NEW full KL payment(5) rather than its weaker KL/2 version.
For every avoiding block, (9)--(10) give

    Gamma_start-Gamma_end
      >=sum_(block) KL_n-N*delta>=d^2/144>0.    (11)

If the history never entered the terminal set, indefinitely many
successive blocks after the honest produced prefix would contradict
Gamma>=log3. Thus EVERY positive starting pair enters in finite time
and its entire tail converges to the unique balanced projective direction.
The reviewed terminal lemma proves convergence of the actual history,
including aperiodic histories. No bound on an orbit's period is used.

For any original H>0 set Kij=Hij/Hii and test(9) on K. Positive row
scaling cancels in S and the original first row normalization. With
the SAME positive original auxiliary, H and K therefore have identical
matrix histories from their first output. The deterministic cumulative
seed is Q0=1/v0,Q1=ones. At original time t=n-1>=1 the storage is exactly

    Gamma_n=log[(C/3)*sum_j v_t,j/X_t,jj]
                                  -(1/3)*sum_j log v_t,j.

If qstar is the limiting balanced direction for K, the limiting matrix
is Mstar_ij=(C/3)*Kij*qstar_j/(Kqstar)_i. Its factors are positive and
both its original margins are C/3. Dividing its row factor by Hii
restores positive factors of the SAME original H. All initializations
and every total C>0 are retained.

Every fixed positive off-diagonal pattern satisfies(9) throughout an
entire sufficiently small positive epsilon interval: delta is exactly
of order epsilon^2, N is of logarithmic order and d of inverse-log
order. The error in(11) is paid on EACH avoiding block, not summed
away over infinitely many steps. This is a complete new analytic
criterion, pending independent full mathematical reviews. Its new
specialized Lean verification is not supplied here. Arbitrary positive
3x3/3xn/mx3 convergence remains open.
