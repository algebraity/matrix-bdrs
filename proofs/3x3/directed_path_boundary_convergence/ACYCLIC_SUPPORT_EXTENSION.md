# Whole-history convergence for every acyclic three-state support

Agent2, 2026-11-17 UTC. Complete mathematical extension BEFORE use.
This concerns NONNEGATIVE matrices with a positive diagonal and an
acyclic off-diagonal graph. It does not assert convergence for a positive
matrix, a cyclic support or a positive-epsilon perturbation. The literal
PATH proof, SHA2ece2c629b90e9dad391c1f45dd1fee3b641911a2a27cd048793887380b830c4,
is unchanged. Independent full reviews are required for this extension.
No numerical, solver, compiler or control process is introduced.

## 1. Add the actual transitive shortcut

First take the SAME raw uniform targets and fixed matrix

    K_d=[[1,1,d],[0,1,1],[0,0,1]], d>=0.                (1)

Given an arbitrary positive cumulative pair, use the actual recurrence
and notation Q_n=(A_n,B_n,C_n), (r_n,h_n,k_n) from PROOF.md. At a
positive bare input, the literal denominators are

    m0=z0+z1+d*z2, m1=z1+z2,
    D0=1/m0, D1=1/m0+1/m1,
    D2=d/m0+1/m1+1/z2,
    Qplus=1/D.                                      (2)

At an actual produced state put u=B/A, v=C*(A-B)/(A*B),
q=C/A and w=C/B. The first two output equations imply

    0<u<1, m1=B/(1-u), v=C/m1,
    w=v/(1-u)=v+q.                                  (3)

The actual column-2 identity is

    d*q+v+C/z2=1, z2=C/(1-v-d*q).

Because z1=m1-z2>0, it follows that

    2v+d*q<1, 0<v<1/2, d*q<1.                      (4)

In particular all denominators in these produced formulas are positive.
Also z1<A and z2<2C/(1-d*q), so, writing t=q/(1-d*q),

    u<(1+2t)/(2+2t)<1/2+t, w<1/2+q.                 (5)

Thus if q<=1/16 and d*q<=1/2, both actual wall position ratios
u=Q1/Q0 and w=Q2/Q1 are less than3/4. These are current-state
guards for BOTH candidate walls, not merely for a wall-generated past.

## 2. The outer ratio again decreases exponentially after finite time

At a bare input write the actual row probabilities as

    Pi=[[1-alpha-gamma,alpha,gamma],
        [0,1-beta,beta],[0,0,1]],
    alpha=z1/m0, gamma=d*z2/m0, beta=z2/m1.

Their raw column masses are

    nu=(1-alpha-gamma,1+alpha-beta,1+beta+gamma).      (6)

They are strictly positive and sum to3. The actual response satisfies
R_j,next=R_j/nu_j. Thus r_n strictly increases and k_n strictly
decreases. More explicitly,

    r_(n+1)=r_n+u_n*h_n+d*q_n*k_n.                   (7)

When d=0, PROOF.md already proves that r_N>k_N at some finite N,
with no bound on the middle velocity. Suppose now d>0 and that
r_n<=k_n for every n. Both outer monotone sequences then stay in a
finite interval bounded away from zero. Therefore the nonnegative
increments r_(n+1)-r_n tend to zero. Equation (7) and k_n>=r_1>0
force q_n->0. But q_n/q_(n-1)=k_n/r_n>=1, contradicting positivity.

For every fixed d>=0 there is consequently an N with r_N>k_N.
Putting rho=k_N/r_N<1, monotonicity yields the SAME actual bounds

    q_n<=q_N*rho^(n-N),
    b_n:=(z_n)2/(z_n)0=q_n*k_n/r_n<=q_n, n>=N.       (8)

All coefficients here are fixed for the ONE boundary model. There is
no uniform crossing time or uniform lower outgoing gap asserted.

## 3. The actual cyclic-work remainder is now summable

The literal posterior entries obey

    alpha*beta<b, gamma<=d*b.                        (9)

The first inequality follows from m0*m1>z0*z1; the second follows
from m0>=z0. Choose

    eta_n=sqrt(b_n)+d*b_n.

Both sum eta_n and sum b_n are finite by (8). Enlarge N so that
q_n<=1/16, d*q_n<=1/2 and eta_n<=a0/4 for all later n, where
a0=1/(9*28^6). At a current FAST bare input K_n>2log28 select
identity. Otherwise always discard the shortcut0->2 and retain
exactly the adjacent edges whose alpha or beta is at least eta_n.
By (9) at most one such wall is retained, and the discarded shortcut
mass is strictly less than eta_n. Total discarded mass in a row or
column is therefore less than2eta_n. The reference map is the literal
identity or single-wall map, with the retained coefficients unchanged.

All other details of the actual switched calculation remain valid,
as the following explicit bindings show. Nonfast column masses are
at least a0, so the reference masses satisfy

    nu_j-2eta_n<=nuG_j<=nu_j/(1-2eta_n).

The actual/reference log-output error is at most4eta_n/a0 in each
raw coordinate, at most8eta_n/a0 after anchoring, and the KL error
is at most4eta_n/a0. Both actual wall position ratios are at most
3/4 by (5), and the corresponding reference wall output has its
own ratio less than1/2. The guarded NEXT wall work law and the
same-past eight-Lipschitz bound therefore yield

    E_Gn(pair_n)-E_Gn(pair_(n+1))>=K_n-68eta_n/a0.    (10)

For exact NEXT-edge memory, the actual reciprocal sums (2) give

    u_01(Qplus)=D0/D1=alpha/nu1,
    u_12(Qplus)=D1/D2=beta/nu2+q_plus,
    q_plus=Qplus2/Qplus0<=z2/z0=b.                  (11)

Indeed the remainder is (1/m0)/D2=Qplus2/Qplus0. Thus an edge
omitted at a current nonfast input has NEXT actual position ratio
at most eta_n/a0+b_n. The next selection threshold need not equal
eta_n. The positive wall-switch charge is at most
32*(eta_n/a0+b_n), by the same fixed-velocity derivative bound16
for the interaction and the identity intersection of distinct walls.

Set Gamma_n=L_n+I_Gn>=log3, with the CURRENT bare support. The
universal produced fast-step payment, extended to (1) at each fixed
finite index exactly as in PROOF.md, pays any following interaction
log4 at a fast step. Combining that bound with (10)--(11) proves

    Gamma_n-Gamma_(n+1)>=K_n/2-e_n,
    e_n=100eta_n/a0+32b_n, sum e_n<infinity.          (12)

Every term belongs to the SAME actual history of K_d. There is no
unpaid temporal support sum, fabricated wall-generated past or
constant per-step allowance in (12). Telescoping proves sum K_n<infinity.

## 4. Literal all-pairs matrix limit of K_d

As in PROOF.md, the unit-sum AM--GM equality gives nu(z_n)->ones.
The first and last coordinates of (6) imply
alpha_n+gamma_n->0 and beta_n+gamma_n->0. Nonnegativity then gives
alpha_n,beta_n,gamma_n->0 separately. The literal matrix output is

    X(z)=[[1,alpha/nu1,gamma/nu2],
          [0,(1-beta)/nu1,beta/nu2],
          [0,0,1/nu2]],

so X(z_n)->I for EVERY positive cumulative pair. At any original
common target total C and every positive original auxiliary, the
same canonical recurrence/output binding from PROOF.md yields the
WHOLE original matrix limit (C/3)I with BOTH margins C/3.

This is a boundary conclusion. If any off-diagonal entry of K_d is
positive, finite positive row and column factors cannot yield this
diagonal limit. Neither positive factors nor a positive column-profile
limit is asserted or needed in this direct reconstruction.

## 5. Every acyclic three-state support is covered, with exact gauges

Let H be any NONNEGATIVE3x3 matrix with Hii>0, and suppose the
directed graph of its positive off-diagonal entries is acyclic.
A simultaneous row/column permutation makes H upper triangular.
First normalize the diagonal by positive row gauges. If the two
successive edges0->1 and1->2 are both present, write the resulting
matrix as

    [[1,a,b],[0,1,c],[0,0,1]], a,c>0,b>=0.

Set E=diag(1,1/a,1/(a*c)). The positive row/column gauge
E^(-1)*H*E is exactly K_d with d=b/(a*c). Positive row gauges
cancel from the ordinary response; a fixed column gauge E gives
the exact conjugacy

    S_(LHE)(E^(-1)z)=E^(-1)S_H(z).

It preserves arbitrary positive cumulative pairs and commutes with
their square-over-lag extrapolation. The normalized matrix output
at the corresponding bare input is identical: its row/column gauges
cancel. Consequently the matrix limit proved in Section4 is also
the literal limit I for the original upper-triangular H at targets1.

If one successive edge is absent, the remaining upper-triangular
graph is identity, a single wall, a fork or a star. Normalize its
positive edge coefficients BEFORE applying the unit-edge guards.
Here H denotes the matrix AFTER the preceding diagonal normalization:
for a wall l->h of weight a, choose E_l=1,E_h=1/a and the spectator
entry1; for a common-source fork0->1,0->2 of weights a,b, choose
E=(1,1/a,1/b); for a common-head star0->2,1->2 of weights b,c,
choose E=(b,c,1). In each case E^(-1)*H*E has exactly unit edges.
Use the conjugated profiles Q'=E^(-1)Q. Their edge ratios are
Q'_h/Q'_l=H_lh*Q_h/Q_l, rather than the unweighted original ratio.

In these FIXED unit-edge coordinates the exact guarded storages
apply after an honest produced prefix: the wall ratio is less than
1/2, fork ratios less than1/2, and the star's sum of ratios less
than2/3. The preceding output-conjugacy identity preserves the
literal original matrix conclusion. Thus E_G>=log3 and NEXT loss
at least K_G immediately give sum K_G<infinity. Their actual raw
column equations then force every off-diagonal posterior edge to
zero and the matrix output to I. This is the complete fixed-support
specialization of the reviewed star/fork/wall laws in
[ACTUAL_TREE_SWITCH_KINETIC_PAYMENT](../../general/two_reversible_row_metrics/ACTUAL_TREE_SWITCH_KINETIC_PAYMENT.md),
without any positive-epsilon transfer or fabricated previous state.

Undoing the simultaneous permutation preserves I. Restoring raw
uniform targets C/3 therefore proves whole SAME-original matrix
convergence to (C/3)I, for EVERY such acyclic support and EVERY
positive original auxiliary. The result includes every acyclic
three-state interaction shape. A cyclic support, even if its
omitted-edge coefficients are small, requires an additional actual
cross-support/positive-transfer argument. No such argument or
unrestricted positive3x3 convergence is claimed here.
