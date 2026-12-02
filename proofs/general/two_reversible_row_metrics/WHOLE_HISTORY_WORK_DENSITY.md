# Necessary positive work density for any nonconvergent actual history

Agent4, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
This concerns EVERY finite positive kernel, arbitrary rank and positive
equal-total original targets. It does not propose a new energy or prove
global convergence. It proves a whole-history necessary condition for
failure: a fixed positive density of actual forces and of the existing
curvature work. Consequently a nonpositive average-work estimate would
already suffice; finite total work need not be the intermediate target.
No numerical, solver, compiler or parameter experiment is used.

## 1. One fixed physical model and honest actual indices

Normalize the ORIGINAL equal-total targets to probabilities r,c and
retain the same positive K and original auxiliary. Use the fixed
mean-zero Euclidean column plane E. Write N for the number of columns,
m=min c_j>0, r0=m/2, Cc=diag(c)-c*c^T. The one-column case converges
immediately and is separated below.

Use the actual physical construction and all notation of
[the rank-free work proof](RANK_FREE_FIXED_TARGET_SLOW_WORK.md), whose
SHA is a1b46be3bf44d9abd3ac32d5b6bcc3bb73facfcd44cc96764aa50345fd108aa1.
In particular p_n is assigned by the SAME row-projection marginal nu
at the actual bare input, never by inverting grad Psi. Put

    u_n=grad Psi(p_n), v_n=u_n-u_(n-1),
    g_n=grad H(p_n)=P_E log(p_n/c), H(p)=KL(p||c).

The first actual intermediate is p2. For n>=4 every probability and
velocity in the following force identity has its honest physical prefix:

    g_n=v_(n-1)-v_n=2u_(n-1)-u_(n-2)-u_n,
    p_n=softmax_c(g_n).                                  (1)

The existing potential Psi is smooth convex, possibly degenerate.
It is not assumed strictly convex or to have an inverse gradient.
The old fixed-target potential is the finite conjugate value

    P(u)=Psi(c)+Psi*(u)-c.u,
    P(grad Psi(p))=D_Psi(c,p).

Here P_E is the linear projection, while P without a subscript is
this scalar potential. All Bregman divergences use the SAME Psi.

The positive ordinary-output ratio bounds give one compact log-output
box independent of the initial pair after two outputs. The next bare
inputs are therefore in a compact set. Their positive nu marginals
lie in a fixed compact subset of the interior simplex, uniformly
for p_n with n>=4. Its convex
hull, together with the closed r0-ball about c, is still a compact
interior-simplex set. Choose ONE finite L>=1 bounding the operator
norm of Hess Psi on that set. This is derived from the SAME fixed
model and works for every initial pair after the uniform prefix.

Use this L in the already proved rank-free terminal. Choose b>=sqrt N,
for example b=N, and define exactly as there

    tau=min{L*r0^2/8, m^2/[32L(b+1)^2], m^3/[32b^2]}>0,
    Q_n=P(u_n)+(1/2)*v_n^T Cc v_n.

ONE actual Q_n<=tau implies the entire SAME-original convergence.
This fact is already proved; it is not a new supplied future-tail
premise. The present proof uses it only to constrain a history which
does not converge.

## 2. Two consecutive small forces necessarily give terminal entry

Define the fixed positive number

    delta=min{m,1,sqrt(tau/(L+2L^2))}.                      (2)

Suppose n>=4 and BOTH ||g_n||,||g_(n+1)||<=delta. The global
Euclidean softmax derivative bound ||C_p||<=1/2 gives

    ||p_n-c||,||p_(n+1)-c||<=delta/2<=r0.

The operator bound follows from pair variance, or from the same
global softmax estimate used in the rank-free work proof. Convexity
of the r0-ball and the bound L then imply

    P(u_(n+1))=D_Psi(c,p_(n+1))<=L*delta^2/8,
    ||v_(n+1)||<=L*||p_(n+1)-p_n||<=L*delta.

Since ||Cc||<=1/2, their ACTUAL energy satisfies

    Q_(n+1)<=(L+2L^2)*delta^2/8<=tau/8<tau.              (3)

Thus two adjacent small forces cause genuine finite terminal entry.
No assumption about the incoming velocity, bare force before n,
rank, original start or future tail was used in (3).

Consequently, if the SAME original matrix history fails to converge,
then at EVERY n>=4

    max{||g_n||,||g_(n+1)||}>delta.                      (4)

In particular disjoint two-force blocks give a positive force-square
density. This is a whole-history necessary condition, not an assertion
that every history has small forces.

## 3. Positive density of consecutive-marginal entropy on a bad history

Put k_j=KL(p_j||p_(j+1)), j>=4. On the fixed convex marginal region,
the gradient of Psi is L-Lipschitz. Pinsker's inequality gives
||p-q||_2^2<=2 KL(p||q), since the Euclidean norm is at most
the one-norm. Therefore (1) proves, for n>=6,

    ||g_n||^2
      <=2L^2*(||p_n-p_(n-1)||^2+||p_(n-1)-p_(n-2)||^2)
      <=4L^2*(k_(n-2)+k_(n-1)).                         (5)

For a nonconvergent history, (4)--(5) imply the stronger local
entropy obligation, for EVERY j>=4:

    k_j+k_(j+1)+k_(j+2)>=delta^2/(4L^2).                (6)

Indeed apply (4) at n=j+2. At least one of its two force norms
exceeds delta, and each corresponding bound (5) uses only two
of the three displayed nonnegative k terms.

Partition any sufficiently late interval into disjoint triples.
If it contains M entropy terms, then

    sum k_j>=floor(M/3)*delta^2/(4L^2).                  (7)

The constants depend on the fixed physical data, not on M or the
initial pair. This does not assert summability; it proves a positive
linear lower bound under the contrary-to-convergence hypothesis.

## 4. Two precise average-work targets, with no new energy candidate

First use the ORIGINAL dual entropy energy and curvature work from
[ENTROPIC_COLUMN_WORK](ENTROPIC_COLUMN_WORK.md):

    E_j=H(p_j)+D_Psi(p_(j-1),p_j)>=0,
    E_(j+1)-E_j=C_j-k_j.

These finite algebraic identities require convexity only and remain
valid with the actual rank-free marginal assignment. They do not
require an inverse of grad Psi. For l>=5, summing and using (7)
shows that every nonconvergent history satisfies

    sum_(j=l)^(l+M-1) C_j
      >=floor(M/3)*delta^2/(4L^2)-E_l,
    liminf_(M->infinity) (1/M)*sum C_j
      >=delta^2/(12L^2)>0.                              (8)

Hence proving nonpositive lower average of the ACTUAL C_j, even
along a subsequence of interval lengths, would imply whole original
convergence. This is weaker than proving a finite total C sum or
the earlier strict relative budget. No such average bound is proved
here. The known physical increase of E does not refute (8) or a
possible nonpositive asymptotic average on convergent histories.

Alternatively retain the EXISTING fixed-target quadratic work law.
Let R_c(g)=softmax_c(g)-c-Cc*g and

    W_j=R_c(g_(j+1)).v_(j+1),
    Q_(j+1)-Q_j=W_j-(1/2)*g_(j+1)^T Cc g_(j+1)
                            -D_Psi(p_(j+1),p_j).

Because Cc>=m I on E and Q>=0, disjoint pairs in (4) give

    sum_(j=l)^(l+M-1) W_j
      >=(m*delta^2/2)*floor(M/2)-Q_l,
    liminf_(M->infinity) (1/M)*sum W_j>=m*delta^2/4>0.   (9)

Thus nonpositive lower average of this precise nonlinear remainder
work is a second sufficient global target. It is not silently inferred
from the bounded fixed-target correlation endpoint, logmean reserve,
Gram positivity, or convexity of Psi. All of those leave the actual
large-velocity payment open.

Stationarity of a compactly supported orbit measure alone supplies no
nonpositive-work sign: the exact energy identity then equates average
work with its nonnegative losses. An independent SAME-kernel inequality
is still needed to exclude the strict positive densities (8)--(9).

## 5. Same-original scope and the outstanding theorem

The only alternative in (4),(6),(8),(9) is failure of whole convergence
for the SAME original K and arbitrary positive auxiliary. If their
corresponding nonpositive-average work condition is eventually proved,
the contradiction gives ONE actual terminal hit. The previously proved
invariant terminal supplies convergence of positive column directions;
the unchanged original reconstruction supplies positive factors of
SAME K and BOTH prescribed ORIGINAL marginals at their common total.
One-column data converge immediately and need no positive-force floor.

This establishes a uniform two-force/three-entropy-block necessary
condition for a bad history, for every fixed positive finite model.
It does NOT prove either average-work condition, unrestricted positive
three-row/column convergence, a positive cyclic-transfer theorem,
finite total loss, an effective numeric L/tau/delta or a new formal
result. No periodicity, period bound or orbit search is involved.
