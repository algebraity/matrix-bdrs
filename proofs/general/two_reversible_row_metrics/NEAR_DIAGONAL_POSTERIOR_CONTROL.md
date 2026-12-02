# A uniform physical posterior bound from three-node cycle cancellation

Agent4, 2026-11-17 UTC. Complete derivation before use or computation.
This is a closed SAME-state inequality on the ENTIRE positive input
cone, with no log-radius constant. It is intended for the actual
near-diagonal corner/sector work problem. It does not prove a full
trajectory work budget or a new convergence theorem.

## 1. Actual posterior flow and the exact cycle identities

Let K be any strictly positive3x3 matrix, with the same labels on
rows and columns. Suppose

    K_ij/K_ii <= tau for every i!=j, tau>0.

Let r be any positive probability row target and Q any positive
column input. Define the ACTUAL row posteriors and intermediate
column marginal

    pi_ij=K_ij Q_j/(KQ)_i,
    nu_j=sum_i r_i*pi_ij.

Put f_ij=r_i*pi_ij for i!=j, d_j=nu_j-r_j and
E_r=sum_(i!=j) f_ij. Row sums of pi are one, so d is exactly the
incoming-minus-outgoing divergence of this off-diagonal flow:

    d_j=sum_(i!=j)f_ij-sum_(h!=j)f_jh, sum_j d_j=0. (1)

For EVERY simple directed cycle i1,...,ik,i1, k=2 or3, cancellation
of the positive Q factors gives

    product_cycle pi_i,next
      = product_cycle(K_i,next/K_ii)*product_cycle pi_ii
      <= tau^k.

Consequently the product of the cycle's weighted flows is at most
tau^k*product_cycle r_i, and its smallest edge is at most
tau*(product_cycle r_i)^(1/k)<=tau*r_max.           (2)

This uses the SAME K,Q,r. No independently chosen stochastic channel
or hypothetical time-dependent matrix is inserted.

## 2. A complete three-node decomposition proves the closed bound

For each of the three unordered pairs cancel the two-cycle by
subtracting min(f_ij,f_ji) from both opposite edges. These operations
preserve the divergence (1). By(2), each removes total edge mass at
most2*tau*r_max, hence all three remove at most6*tau*r_max.

The remaining graph has at most one directed edge on each unordered
pair. If it has a directed cycle, that cycle is necessarily a triangle.
Subtract its minimum edge from all three edges. This minimum is also
at most tau*r_max: the remaining edges are bounded by the original
ones, whose cycle product satisfies(2). The subtraction removes at
most3*tau*r_max and leaves an acyclic graph. There cannot be another
directed cycle, since at least one of its at most three edges vanished.

Let a_ij be this final nonnegative acyclic flow. A topological order
assigns levels l_i in {0,1,2}, strictly increasing on its positive
edges. Therefore

    sum a_ij <= sum(l_j-l_i)*a_ij
              =sum_j l_j*d_j
              <=2*sum_j max(d_j,0)=sum_j |d_j|.

The first inequality uses an integer level rise of at least one;
the last equality uses sum d=0. Restoring all removed cycles proves
the ACTUAL all-input inequality

    E_r <= ||nu-r||_1 + 9*tau*r_max.                 (3)

All flow subtractions are finite exact real operations. This is not
an asymptotic assertion, a sample, or a conclusion that divergence
alone controls circulation in an arbitrary stochastic matrix. The
physical cycle product(2) supplies precisely that missing control.

## 3. Uniform targets: forcing controls posteriors and their Jacobian

Take r=c=(1/3,1/3,1/3). Common original target totals cancel in
the ordinary map, so this covers every common total with uniform
targets. Define unweighted E=sum_(i!=j)pi_ij. Multiplying(3) by3
gives

    E <= ||3*nu-1||_1 +9*tau.                       (4)

Set g_j=log(3*nu_j) and eta=osc g. Since sum_j3*nu_j=3,
min g<=0<=max g. Thus |g_j|<=eta and

    ||3*nu-1||_1 <=3*(exp(eta)-1),
    E <=3*(exp(eta)-1)+9*tau.                       (5)

In particular E<=6*eta+9*tau for 0<=eta<=log2, because the
derivative of exp on [0,log2] is at most2.

The SAME ordinary logarithmic Sinkhorn derivative is the stochastic
channel

    P_jh=sum_i alpha_ij*pi_ih,
    alpha_ij=pi_ij/(3*nu_j).

For any fixed j its diagonal deficit obeys

    1-P_jj
      =sum_i alpha_ij*(1-pi_ij)
      <=(1-pi_jj)+sum_(i!=j)alpha_ij
      <=E+E/(3*nu_j)<=E*(1+exp eta).

Here alpha_.j is a probability vector and 3*nu_j>=exp(-eta).
A probability row P_j has l1 distance 2*(1-P_jj) from its point
mass e_j. Hence the induced ordinary coordinate infinity norm satisfies

    ||P-I||_infinity <=2*(1+exp eta)*E.              (6)

Also sum_i||pi_i-e_i||_1=2E exactly. These bounds control the actual
row and column posterior coefficients without any factor exp(CR)
from a growing log-output radius R. They do NOT assert a uniform
strict pair contraction: P near I has weak inertial damping.

## 4. Literal trajectory meaning and the remaining whole-history step

For uniform targets, the unanchored ordinary log map at a bare input
z is exactly T(z)=z-g(z), with g as above. Along the ACTUAL inertial
history x_next=T(2x-y), write v=x-y and v_next=x_next-x. Then

    osc g(2x-y)=osc(v-v_next).                       (7)

This identity is unchanged after anchoring or subtracting a common
coordinate mean. If osc v and osc v_next are both at most h and
2h<=log2, (5) gives the completely position-independent bound

    E <=12*h+9*tau.                                 (8)

For the near-diagonal circulant family already under study,

    K_epsilon=(I+epsilon*(alpha P+beta P^2))
                                      /(1+epsilon*(alpha+beta)),

the hypothesis holds with tau=epsilon*max(alpha,beta). The common
kernel factor cancels from every posterior, and no compact-position
restriction was used. More generally(3) retains arbitrary positive
row weights, with imbalance measured against that SAME row vector.
If prescribed columns differ from r, replacing nu-r by nu-c requires
retaining the additional target mismatch c-r; it cannot be dropped.

The missing global step remains genuine. Equations(3)--(8) do not
prove that all late velocities are small, a total-variation bound,
entry into a fixed position ball, a uniform contraction of changing
inertial channels, or payment of the full projection/curl work.
They supply a uniform SAME-state estimate that may replace the
previous radius-dependent coefficient bounds in such a proof.
No source graph, interval evaluation, trajectory, solver, numerical
experiment, restricted-family convergence or counterexample is claimed.
