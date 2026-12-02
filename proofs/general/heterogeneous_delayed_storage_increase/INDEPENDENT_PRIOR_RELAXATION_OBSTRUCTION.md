# The independent-prior relaxation is false; the actual produced prior is essential

Agent2, 2026-11-17 UTC. Complete analytic derivation BEFORE use.
This challenges ONLY the independent-p,z finite relaxation in scratch
a88482be. It does NOT exhibit an actual-history energy increase or a
nonconvergent matrix iteration. No parameter is numerically evaluated.

## 1. Exact positive data and the finite quantities

Use three labels, a_i=1/3, kappa=1/10^8, M>0, and

    sigma=(M,kappa*M,1),
    p=(1/100,87/50,5/4),
    z=(1/100,149/100,3/2).

Both E_a p=E_a z=1, and all clocks, vectors and entries of
H_ij=a_j+sigma_i*1_(i=j) are strictly positive. Use exactly the
previous scratch's stationary target

    T=1+E_a sigma=((1+kappa)*M+4)/3,
    pi_i=a_i*(1+sigma_i)/T,

and its finite A,B,rho. Define

    L=log(A/B)-E_pi log rho.

All logarithm arguments are positive. We prove L<0 for all
sufficiently large M, but also prove this p is NEVER a produced prior.

## 2. Exact asymptotic trace deficit

Let D=p0*z0+kappa*p1*z1>0. The already-derived exact identity gives

    A-B=E_a[(1-p)*(z-p)/(p*(1+sigma))].

The first two summands tend to zero. The third is exactly

    (1/3)*[(1-5/4)*(3/2-5/4)]/[(5/4)*2]=-1/120.

The literal expression for B also gives B/M->D/3. Hence

    M*(A/B-1)->-1/(40D),
    M*log(A/B)->-1/(40D).                            (1)

The latter follows from log(1+t)/t->1 at t=0. No program is used
to expand either expression.

We have p1<2,z1<2, so

    D<1/10000+4/10^8=2501/25000000<1/9000.

For the final inequality, 2501*9000=22509000<25000000. Therefore
the limit in(1) is STRICTLY less than -225.

## 3. The actual finite marginal entropy in this relaxation

The common V=E_a[(1+sigma)/(1+sigma*z)] tends to

    Vinf=(100+100/149+4/5)/3.

For high-clock labels0,1 the exact formula

    rho_i-1=z_i*V/(1+sigma_i)-1/(1+sigma_i*z_i)

shows rho_i=1+O(1/M). The third coordinate tends to

    R=(3/2)*[Vinf/2+1/(1+3/2)]=(3/4)*Vinf+3/5.

Since 100/3<Vinf<34, we have 1<R<27. For
Dlog(t)=t-1-log t, t>0, this implies 0<Dlog(R)<R<27.

Use the EXACT identity E_pi rho=1 to write the fixed-target KL as

    -E_pi log rho=E_pi Dlog(rho).

The high-clock contributions multiplied by M tend to zero, since
Dlog(1+t)=O(t^2). Also M*pi2->2/(1+kappa). Consequently

    M*[-E_pi log rho]->[2/(1+kappa)]*Dlog(R)<54.       (2)

Combining(1),(2), the exact limit of M*L is less than

    -225+54=-171<0.

Thus the relaxed independent-p,z inequality A/B>=exp(E_pi log rho)
is false for EVERY sufficiently large positive M. No selected finite
M, numerical logarithm, orbit, solver or coefficient computation is
needed for this conclusion.

## 4. This p cannot be produced, so no actual storage sign is refuted

For an ACTUAL canonical current prior normalize its preceding bare
input y by E_a y=1. Then y_i>0 and y0+y1+y2=3. Its reciprocal row
quantities and normalized prior necessarily satisfy

    w_i=(1+sigma_i)/(1+sigma_i*y_i), p_i=w_i/(E_a w).

In particular y0<3,y2>0 imply

    p0/p2=w0/w2
      =[(1+M)/(1+M*y0)]*[(1+y2)/2]
      >(1+M)/[2(1+3M)]>1/6.

But the proposed independent prior has p0/p2=1/125<1/6. It therefore
violates the actual produced-prior condition for EVERY M>0.

The raw trace reduction and nonnegative actual storage in a88482be
remain valid. The next actual global target must retain this physical
prior constraint, or use another genuine cumulative argument. This
paper is not an actual one-step energy counterexample, a deeper-image
campaign, a convergence failure or a change to any published theorem.
