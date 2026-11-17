# Global inertial convergence for an order closure with bounded directions

Agent2, 2026-11-17 UTC. Full general proof before specialization.
This is an all-history theorem for an exact closure operator. Its
application below is to the unbiased large-contrast limit, not to the
finite positive matrix map. No solver, period search or numerical
experiment is involved.

## 1. The abstract closure and the actual inertial history

Let J be finite and nonempty. Use coordinatewise order on R^J and
write 1 for the constant vector. Suppose C:R^J->R^J satisfies:

    x<=y => Cx<=Cy,
    C(x+t*1)=Cx+t*1 for every real t,
    Cx>=x,
    C(Cx)=Cx.                                         (1)

Assume also that its image is bounded projectively: for some fixed
anchor j0 and finite real constants L_j,U_j,

    L_j<=Cx_j-Cx_j0<=U_j for every x,j.               (2)

These assumptions are about the single actual C; an unrelated sequence
of closure operators is not allowed. Start at arbitrary full real
vectors x_0,x_1 and iterate literally

    x_(n+2)=C(2*x_(n+1)-x_n).                         (3)

We will prove convergence in EVERY fixed projective anchor, with
finite total variation after the output prefix. No fixed-point
uniqueness is assumed.

Order and translation in (1) imply full maximum-norm nonexpansiveness.
If d=max_j|x_j-y_j|, then y-d*1<=x<=y+d*1, so

    Cy-d*1<=Cx<=Cy+d*1.

Thus C is continuous. Every x_n for n>=2 belongs to Fix(C), by
idempotence and the actual output formula (3).

## 2. A fixed maximal velocity coordinate

For n>=1 set v_n=x_n-x_(n-1). At every n>=2, extensiveness gives

    v_(n+1)=C(x_n+v_n)-x_n>=v_n.                      (4)

Write M_n=max_j v_nj. Since x_n is a fixed point of C, order and
translation give the complementary bound

    C(x_n+v_n)<=C(x_n+M_n*1)=x_n+M_n*1,
    v_(n+1)<=M_n*1.                                  (5)

Choose an actual coordinate iStar attaining M_2, and put M=M_2.
Equations (4),(5) imply by induction that for every n>=2,

    M_n=M,
    v_n,iStar=M,
    v_nj<=M for every j.                              (6)

Indeed (4) preserves the value at an old maximal coordinate while
(5) prevents any coordinate from exceeding it. The SAME iStar remains
maximal forever. In particular

    x_n,iStar=x_2,iStar+(n-2)*M.                       (7)

This is a derived common linear drift. It is not an imposed zero-
drift or literal periodic-scalar condition.

## 3. Monotone bounded projective coordinates and finite variation

Anchor at this one fixed iStar and define y_n=x_n-x_n,iStar*1. For n>=2,

    y_(n+1),j-y_nj=v_(n+1),j-M<=0.                    (8)

The coordinates are bounded below by (2). More explicitly, because
x_n is an output,

    L_j-U_iStar<=x_nj-x_n,iStar<=U_j-L_iStar.           (9)

Every y_nj is therefore monotone and bounded, hence has a finite
limit y*_j. Finitely many coordinates give convergence in maximum
norm. Also C(y_n)=y_n by translation and C(x_n)=x_n. Continuity of
C yields C(y*)=y*.

The path has finite total variation, not merely vanishing increments.
For N>=2, (8) gives the telescoping identity

    sum_(n=2)^N |y_(n+1),j-y_nj|=y_2j-y_(N+1),j.

Passing to the limit and summing the finitely many j proves

    sum_(n>=2) ||y_(n+1)-y_n||_1
                         =sum_j(y_2j-y*_j)<infinity. (10)

For any other fixed anchor k, pi_k x_n=y_n-y_nk*1. This converges
to pi_k y*, and its total variation is finite by the triangle
inequality (at most (1+|J|) times the right-hand side of (10)).
Equations (7),(8) also show that the full vectors
x_n-(n-2)*M*1 converge to the fixed point y*+x_2,iStar*1.

Thus EVERY original pair in (3) converges projectively to a fixed
direction. In particular no nonconstant projectively periodic orbit
exists, of any period: its convergent periodic direction sequence
would have to be constant. This is a consequence of the whole-history
argument, not an assumption about possible periods.

## 4. Apply the theorem to the unbiased physical limiting map

For finite nonempty row/column sets and any finite real cost array a,
define

    A_i(z)=max_j(a_ij+z_j),
    R_j(u)=min_i(u_i-a_ij),
    C=R A.                                            (11)

These are exactly the full limiting column map of the
[physical biased-limit note](../biased_tropical_limit/PROOF.md)
when rho=gamma=0. Both order and additive translation are immediate.
For every z,j, A_i(z)>=a_ij+z_j, so R A z>=z. Conversely
R_j(u)<=u_i-a_ij for every i,j, hence A R u<=u. Applying these two
inequalities gives

    A R A z>=A z and A R A z<=A z,
    A R A=A, C^2=R A R A=R A=C.

For any u and columns j,k, minimum comparison gives

    min_i(a_ik-a_ij)<=R_j(u)-R_k(u)
                              <=max_i(a_ik-a_ij).      (12)

This proves (2), uniformly over the full image. All assumptions of
the general theorem are now derived from the SAME finite array a.
Consequently its exact unbiased inertial limiting recurrence has
global projective convergence and finite anchored variation for
arbitrary initial pairs and every finite positive shape.

The fixed direction need not be unique. The conclusion is about C,
not an arbitrary biased map gamma+R(Az-rho), for which idempotence
and the fixed-current step (5) need not hold. In particular it does
not dispose of the unequal-bias strata of the one scoped witness
query.

## 5. What this means, and does not mean, for finite positive data

There is a useful uniform limiting statement even for arbitrary fixed
positive targets r,c of total one. Let K_L,ij=exp(L*a_ij), with r,c
independent of L, and define the literal full scaled log map D_L.
Put M_i=A_i(z), B_j=max_i(a_ij-M_i) and

    s_i=sum_h exp(L*(a_ih+z_h-M_i)),
    t_j=sum_i r_i*exp(L*(a_ij-M_i-B_j))/s_i.

Then 1<=s_i<=|J| and r_min/|J|<=t_j<=1. Exact substitution gives

    D_L,j(z)=C_j(z)+[log c_j-log t_j(z)]/L.             (13)

Thus its full error from C is uniformly at most B/L, with

    B=max(log(1/c_min),log(|J|/r_min)).

This proves that the same unbiased closure is the limit for fixed
unequal target values too; such constants do not create nonzero
exponential biases.

For any ONE fixed integer p>=1, suppose a sequence L_k->infinity has
actual finite-L projective p-periodic words. Their scaled anchored
log phases lie in one compact box: the exact output ratio bounds
have endpoints

    log(c_j/c_j0)/L+min_i(a_i,j0-a_ij),
    log(c_j/c_j0)/L+max_i(a_i,j0-a_ij).

Every subsequential phase limit satisfies the unbiased C recurrence,
by (13) and continuity. It is projectively p-periodic, hence constant
by Section3. Compactness therefore proves that the maximum separation
of the scaled phases tends to zero. If it did not, a subsequence with
separation bounded below would give a nonconstant limiting word.

This is an obstruction to a nonzero leading-scale periodic witness
with fixed targets, not an exclusion of finite-L cycles. Their unscaled
amplitude could be o(L), and their periods need not stay bounded. The
finite-L errors in (13) are not summable over an infinite history;
global finite-L convergence is NOT inferred from them. A continuum
of limiting fixed directions also prevents a silent unique-limit
robustness claim. No rank-three convergence result or counterexample,
new query, successor-period program or numerical control is asserted.
