# Finite total velocity impulse at the directed-path boundary

Agent2, 2026-11-17 UTC. Complete mathematical corollary BEFORE use.
This uses the whole-history PATH proof in PROOF.md,
SHA2ece2c629b90e9dad391c1f45dd1fee3b641911a2a27cd048793887380b830c4.
Independent full mathematical gates for both sources remain required.
No computation, positive-epsilon assertion or uniform scattering
constant is introduced. The main proof's bytes are unchanged.

## 1. The actual storage bounds every projective velocity ratio

Retain all literal notation and the actual positive starting pair of
PROOF.md: Q_n=(A_n,B_n,C_n), multiplicative velocities (r_n,h_n,k_n),
produced u_n=B_n/A_n and v_n=C_n*(A_n-B_n)/(A_n*B_n).
After a finite N the established actual budget is

    Gamma_n-Gamma_(n+1)>=K_n/2-e_n,
    Gamma_n=L_n+I_Gn>=log3,
    sum_(n>=N)e_n<infinity, sum_(n>=N)K_n<infinity.

Since I_Gn>=0 and K_n>=0, this implies one finite number H with

    L_n<=Gamma_n<=Gamma_N+sum_(j>=N)e_j=:H, n>=N.

For positive R=(r,h,k), put l_j=log R_j and
L=log(sum_j R_j)-(sum_j l_j)/3. If M=max l and m=min l,
the third logarithm is at most M and log(sum R)>=M. Hence

    M-m<=3L, max_j R_j/min_j R_j<=exp(3H)=:D.           (1)

This is a bound along the ONE actual trajectory; it has not been
claimed independent of the starting pair or of the crossing time N.

## 2. All three literal multiplicative velocities remain positive bounded

The main proof derives r_n increasing, k_n decreasing and, after
enlarging N, r_N>k_N. Combining these facts with (1) gives

    r_N/D<=r_n,h_n,k_n<=D*k_N, n>=N.                (2)

For the lower bound use r_n>=r_N and compare every coordinate with
r_n using (1). For the upper bound use k_n<=k_N and compare every
coordinate with k_n. In particular the monotone sequences have
finite positive limits r_infinity,k_infinity, with

    r_infinity>=r_N>k_N>=k_infinity.                 (3)

Thus no boundedness of incoming or middle velocity has been supplied
as a premise; it follows from the closed actual switched budget.

## 3. Both path positions and the total middle impulse are summable

The exact actual identities are

    r_(n+1)-r_n=u_n*h_n,
    k_n-k_(n+1)=k_n*v_(n+1).

Their nonnegative sums are finite by (3). The uniform positive
lower bound in (2) therefore yields

    sum_(n>=N)u_n<infinity,
    sum_(n>=N)v_n<infinity.                         (4)

For the middle velocity the exact produced-state equation is

    log h_n-log h_(n-1)
       =log(1-u_n)+log(1-v_n)-log(1-2v_n).

Eventually u_n,v_n<=1/4 by (4). The elementary bound
-log(1-t)<=2t on [0,1/2] proves

    |log h_n-log h_(n-1)|<=2u_n+4v_n.

Indeed log(1-v)-log(1-2v)>=0 and is at most -log(1-2v).
Thus the ENTIRE tail of log h has finite total variation. Its
limit h_infinity is finite and positive by (2). The logs of r,k
also have finite total variation because they are monotone and
bounded away from zero. Every actual projective log velocity
consequently has a finite total impulse.

## 4. Ordered outgoing velocities and the retained scope

The main proof gives u_n->0 and w_n=C_n/B_n->0. Their exact
successive ratios are

    u_n/u_(n-1)=h_n/r_n,
    w_n/w_(n-1)=k_n/h_n.

If h_infinity/r_infinity were greater than one, u_n would
eventually increase by a fixed factor greater than one, contrary
to u_n->0. The same argument for w gives

    r_infinity>=h_infinity>=k_infinity,
    r_infinity>k_infinity.                         (5)

Adjacent equalities in (5) have not been excluded. The actual raw
product identity also gives
product R_(n+1)/product R_n=exp(3K_n); its finite entropy sum is
consistent with the positive finite limiting product.

This proves finite total velocity impulse and an ordered outgoing
velocity triple for EVERY positive cumulative pair of the literal
nonnegative path. Its whole SAME-original matrix limit remains
(C/3)I with both prescribed margins. There are no finite positive
scaling factors of that boundary input yielding the limit. No
incoming-amplitude-independent impulse bound, finite-time contact
classification, positive-epsilon transfer or nonsymmetric positive
circulant convergence theorem is asserted.
