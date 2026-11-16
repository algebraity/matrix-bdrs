# The row recurrence is a reciprocal differential Sinkhorn update

Agent4, 2026-11-16 UTC. Complete derivation supplied before use.
This adds an exact differential identity and an output-extrapolation
comparison to the existing row recurrence. It is NOT a universal
two-row convergence theorem. Independent review and formal bindings
remain separate.

## 1. Definitions and exact derivative identity

Let K>0 have any finite positive shape, and let r,c>0. For a positive
row vector a define

L_j(a)=(K^T a)_j,
d_i(a)=sum_j K_ij c_j/L_j(a),
S_i(a)=r_i/d_i(a),
B(a)=K diag(c/L(a)^2) K^T.

Here S is the ordinary Sinkhorn map for the TRANSPOSED kernel and
swapped marginals. All denominators are positive; equal marginal
totals are not needed for these algebraic facts. The exact row-pair
update after the image prefix is

H_i(a,b)=r_i/(B(a)b)_i,  a,b>0.

Differentiating the finite positive sum gives

DS_i(a)[b]=r_i (B(a)b)_i/d_i(a)^2>0.

Consequently the componentwise identity is

H_i(a,b)=S_i(a)^2/DS_i(a)[b].                         (1)

No division by a projective difference, rank or variance is used.
This is a differential inverse update, not the ordinary inertial
Sinkhorn map S(a^2/b).

## 2. Concavity and the output-extrapolation bound

Fix row i and put w_j=K_ij c_j>0. The component is
S_i(a)=r_i/[sum_j w_j/L_j(a)]. For any signed direction h let
v_j=(K^T h)_j. Along every positive segment, finite differentiation gives

D^2 S_i(a)[h,h]
 =-2r_i/d_i(a)^3 *
   {d_i(a) sum_j w_j v_j^2/L_j(a)^3
                  -[sum_j w_j v_j/L_j(a)^2]^2}.       (2)

The braces equal

sum_(j<k) w_j w_k [v_j L_k(a)-v_k L_j(a)]^2
                       /[L_j(a)^3 L_k(a)^3] >=0.

Thus every component S_i is concave on the positive cone. Positive
homogeneity also gives DS_i(a)[a]=S_i(a), so its supporting linear
functional obeys DS_i(a)[b]>=S_i(b). Equivalently this follows directly
from the finite Cauchy identity

(B(a)b)_i d_i(b)-d_i(a)^2
 =sum_(j<k) w_j w_k
   [L_j(b)L_k(a)-L_k(b)L_j(a)]^2
       /[L_j(a)^2 L_k(a)^2 L_j(b)L_k(b)] >=0.          (3)

Using positive reciprocals in (1), we obtain the exact bound

H_i(a,b)<=S_i(a)^2/S_i(b), for EVERY row i.             (4)

It is strict in every row precisely when L(b)/L(a) is nonconstant
across columns. If K has two independent actual rows, this is exactly
the condition that a and b are not proportional. Rank-deficient
general shapes require the image condition instead of that stronger
statement.

## 3. Relation to the transposed input extrapolation

The separately reviewed [Cauchy comparison](../../2xn/transposition_comparison/PROOF.md)
gives another componentwise bound

H(a,b)<=S(a^2/b).                                     (5)

Both comparisons keep their exact original definitions. Bound(4)
compares with OUTPUT extrapolation of ordinary Sinkhorn, while (5)
compares with INPUT extrapolation. Neither is an identity in general,
and neither componentwise inequality by itself orders the projective
ratio of the two positive row coordinates. No induction comparing the
two inertial trajectories follows without an additional argument:
the previous-state dependence reverses order.

For two rows, ordinary S itself has the known scalar contraction and
the fixed point. This does not automatically extend convergence to
the differential inverse dynamics(1). The positive comparison gaps
are potential ingredients of a future dissipation proof; they are not
that proof. The identities hold in higher dimensions as well, where
certified nonconvergent examples already exist.
