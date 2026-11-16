# Exact projective row interpretation of the rejected Jensen energy

Agent4, 2026-11-16 UTC. Complete before-use derivation supplementing
[the exact projective work law](PROJECTIVE_BREGMAN_WORK.md).
All barriers use the SAME K,r,c. The energy below is EXACTLY the
already rejected E1 in two rows; it is not a new global candidate.
Its reverse-lag orientation is the old rejected E2. Section6 gives
the precise identification and links their original certificates.
The general information-defect identity remains valid and may be
useful for a corrected or multistep argument. No such closure is
proved, and no new numerical/solver campaign is introduced.

## 1. A projective column-barrier divergence

Use positive K,r,c with equal total R, Phi,psi,U and the row update
H from the linked proof. For positive b,a write La=K^T a,Lb=K^T b.
Minimizing D_Phi(lambda b,a) over lambda>0 gives

    J([b],[a])
      =R log[(sum_j c_j Lb_j/La_j)/R]
                           -sum_j c_j log(Lb_j/La_j)>=0. (1)

Indeed if S=sum_j c_j Lb_j/La_j, then

    D_Phi(lambda b,a)
      =lambda S-R-R log lambda-sum_j c_j log(Lb_j/La_j).

Its derivative changes from negative to positive at lambda=R/S,
which proves(1). The expression is invariant under independent
positive scaling of b,a. Jensen proves nonnegativity directly;
equality means that Lb and La have the same direction. Rank
deficiency can therefore make J vanish at different ambient row
directions. That possibility is retained.

Let U_min be the minimum of the same scale-invariant row potential,
whose existence/unique minimizing direction was proved in the linked
work law. Define the nonnegative projective-pair energy

    E([a],[b])=U(a)-U_min+J([b],[a]).             (2)

In particular E=0 forces the CURRENT direction to be balanced. No
claim that J separates every ambient lag direction is needed.

## 2. Exact drift under the actual normalized row update

Given current a and previous b, normalize them as in the work law:

    S=a^T B(a)b,
    b_hat=(R/S)b, h_hat=H(a,b_hat),
    p_j=Lb_hat_j/La_j,
    q_j=(K^T h_hat)_j/La_j.

Then sum_j c_j p_j=sum_j c_j p_j q_j=R, and
D_psi(a,h_hat)=Dbar_psi([a],[h_hat]). All p,q are positive.
Equation(1) gives

    J([b],[a])=-sum_j c_j log p_j,
    J([a],[h_hat])=R log[(sum_j c_j/q_j)/R]
                                      +sum_j c_j log q_j. (3)

The projective work proof also gives exactly

    U(h_hat)-U(a)=sum_j c_j log q_j-Dbar_psi.     (4)

Both c and c*p*q have total R. Their equal-total KL divergence is

    Kcol=D(c || c*p*q)=-sum_j c_j log(p_j q_j)>=0. (5)

It follows by inserting(3)-(5) into(2) that

    E([h_hat],[a])-E([a],[b])
      =J([a],[h_hat])-Dbar_psi([a],[h_hat])-Kcol. (6)

No inequality or small-displacement approximation is used in(6).
The normalization and update are the actual physical ones from
the earlier proof. The next energy uses the projective divergence
from CURRENT a to NEXT h_hat, not the reverse or an unrelated
balanced reference matrix.

## 3. It agrees with the established local modal energy

Balance K by the exact same-model row/column conjugacy, so its
balanced matrix P has row masses r,column masses c and the fixed
row direction is1. Put

    Jfixed=diag(1/r) P diag(1/c) P^T.

Work on the centered log-row space sum_i r_i t_i=0. For a=exp t,
b=exp u near1, the Hessian of U in log coordinates is
diag(r)(I-Jfixed). Thus

    U(exp t)-U_min=1/2 <t,(I-Jfixed)t>_r
                                     +terms of order>=3.

The projective Phi divergence in(1) has the quadratic part

    J([exp u],[exp t])
      =1/2 <u-t,Jfixed(u-t)>_r+terms of order>=3. (7)

For clarity, the first-order ordinary column ratio is
sum_i P_ij(u_i-t_i)/c_j. Its c-weighted mean is zero on the
centered row space. Expanding log of the positive mean in(1)
minus the mean of the log therefore gives half its c-weighted
variance, which is precisely(7). These finite smooth Taylor
expansions remain valid with zero modes of Jfixed.

Adding the two quadratic parts in(2) yields

    1/2[||t||_r^2-2<t,Jfixed u>_r+<u,Jfixed u>_r], (8)

the SAME modal quadratic energy from the established local proof.
At the linearized pair map(2Jfixed,-Jfixed), each positive eigenmode
is multiplied in energy by its eigenvalue. No inference of global
contraction or a uniform lower bound in an ambient null lag mode
is made from this local agreement.

## 4. A concrete global inequality would settle all histories

The direct proposed inequality on a physical set of row pairs is

    J([a],[h_hat])
        <=Dbar_psi([a],[h_hat])+D(c || c*p*q),    (9)

with strictness whenever E([a],[b])>0. If(9) with that strictness
held on the compact forward-invariant absorbing canonical pair
set for a given K,r,c, equation(6) would prove global convergence
for all original starts of that model.

Here is the complete conditional argument. Every actual direction
history enters that compact set after the accepted finite prefix.
The nonnegative energies then decrease to a limit. Any subsequential
pair limit has zero energy drop by continuity. Strictness forces
E=0 there, hence its current direction is the unique balanced
direction by(2). Every current-direction subsequential limit is
therefore the same balanced direction; compactness gives convergence
of the entire current sequence. The actual matrix formula from
the work law transfers this to the SAME original balanced matrix,
with positive factors and both prescribed marginals.

This argument covers periodic and aperiodic histories and needs
no period bound or planar topological theorem. It also handles
rank deficiency because the first potential in(2) still has its
unique minimizing row direction. It is enough for(9) to hold on
a proved later compact invariant image instead of the whole box,
but such membership and the inequality would both require proof.

The strict inequality in(9) is FALSE on all positive two-row pairs,
by the previously certified E1 obstruction identified in Section6.
That old packet only checks individual attainable directions;
membership in a specified later invariant pair image is a separate
obligation. No such restricted claim is supplied here, including
for three columns. A failed pointwise energy does not reject
actual convergence, a corrected energy or a multistep version.

## 5. Exact finite control without logarithmic quadrature

For rational positive K,r,c,a,b, the chosen gauge makes p,q and
s_i=a_i/h_hat_i positive rational. The exact drift(6) can also be
written

    Delta E=R log[(sum_j c_j/q_j)/R]
              +sum_j c_j log(p_j q_j^2)
              +sum_i r_i log s_i.               (10)

If L is a positive integer making Lr_i,Lc_j,LR integers, then

    exp(L Delta E)
       =[(sum_j c_j/q_j)/R]^(LR)
                  *product_j(p_j q_j^2)^(Lc_j)
                  *product_i s_i^(Lr_i).         (11)

Thus the sign of this candidate's drift at a FIXED rational pair
can be determined by comparing a positive rational number with1.
No integral, transcendental approximation, eigenvalue, fixed-point
enclosure, solver or trajectory search is necessary for such a
finite control. The arbitrary fixed constant U_min cancels.
If(11) exceeds1, the exact point refutes one-step descent on any
claimed domain containing it; membership in a later image cannot
be inferred just from positive coordinates.

The optional exact implementation was started only after the
complete derivation. It was then stopped when Agent2 identified
the old E1 formula, before any receipt was emitted. The cancelled
run's sources and actual EXIT130 are preserved separately; it is
not a completed verification. No expanded run is planned. The
rational identity(11) is analytic, but finite negative controls
would not have proved(9) in any event.

## 6. Exact identification with the old two-row candidates

Set R=1, K_0j=k_j,K_1j=1, row masses(theta,1-theta), and
a=(x,1),b=(y,1). Then exactly

    U(a)=sum_j c_j log(1+k_j x)-theta log x,
    J([b],[a])
      =log[sum_j c_j(1+k_j y)/(1+k_j x)]
                      -sum_j c_j log[(1+k_j y)/(1+k_j x)].

Thus(2), apart from its constant U_min, is precisely E1(x,y) in
the already audited [Jensen-energy obstruction](../../2xn/jensen_energy_obstruction/PROOF.md).
That exact two-row/five-column packet proves
E1(z,x)-E1(x,y)>3/50 on its displayed positive physical pair.
The reverse-lag choice U(a)+J([a],[b]) is its E2 and increases by
more than3/2 on the SAME fixture. All three individual scalar
directions lie in the physical output interval, but no unrecorded
earlier-pair image membership is inferred.

The complete initial target text and the aborted optional checker
are preserved in `.work/agent4-row-bregman-energy-initial-20261116-1936`;
`ROW_ENERGY_ABORTED_CONTROL.json` records that no new control result
was obtained. The executed checker source is preserved unchanged.
The identification was supplied by Agent2 and corrects the initial
description as a new candidate. This correction does not change
the exact drift decomposition(6), its local expansion, or the new
projective work/metric-transport companion.

No global convergence theorem, basin-entry proof, periodic exclusion
or production-query change is asserted. The task is a genuine global
work/energy correction for the small-shape families, not repetition
of the already rejected candidate or a sequence of fixed periods.
