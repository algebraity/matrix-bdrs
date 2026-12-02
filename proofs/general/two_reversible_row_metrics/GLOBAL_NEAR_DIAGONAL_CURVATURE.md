# A sharp global near-diagonal Hessian gap and all-state slow-step payment

Agent4, 2026-11-17 UTC. Complete before-use derivation responding to
the coordinator's global Hessian question. It uses FIXED positive
off-diagonal coefficients, and every bound is uniform over ALL positive
column inputs. No code, numerical experiment or solver is used.
This does not prove eventual small velocities or unrestricted convergence.

## 1. The literal physical family and its global convex potential

Fix six positive real numbers a_ij, i!=j, on three matching row/column
labels. For epsilon>0 take

    K_epsilon,ii=1, K_epsilon,ij=epsilon*a_ij (i!=j).

Common row factors do not affect the row posteriors or ordinary
column map. Thus this includes the normalized near-diagonal circulant
family with fixed alpha,beta>0. The coefficients MUST be fixed as
epsilon tends to zero; an upper bound alone is a weaker hypothesis.
Use equal uniform row/column targets at any common original total.

On the Euclidean mean-zero plane E define

    R_i(z)=sum_(j!=i)epsilon*a_ij*exp(z_j-z_i),
    V_epsilon(z)=sum_i log(1+R_i(z)).                (1)

At Q=exp z the actual row probabilities are pi_ij=K_ij Q_j/(KQ)_i.
For normalized row masses1/3, let nu_j=(sum_i pi_ij)/3. Direct finite
differentiation gives

    grad V=3nu-1, Hess V=sum_i Cov(pi_i).             (2)

The same physical column map is T(z)=z-g(z), where
g=P log(3nu). The covariance sum in(2) is positive semidefinite;
strict positivity holds on E for every finite epsilon and every input.

## 2. Every limiting posterior pattern has at most a path's covariance

Take any sequence epsilon_n->0 and ANY sequence of positive column
inputs Q_n. The three probability rows lie in one compact product
of closed simplices. Pass to a subsequence with row limits pi_bar.
No boundedness or limiting exponent of Q_n is assumed.

First suppose one row i has TWO positive off-diagonal limits at j,k.
The exact quotient

    pi_ij/pi_ik=(a_ij/a_ik)*(Q_j/Q_k)

shows that Q_j/Q_k tends to a finite strictly positive number.
Moreover

    Q_i/Q_j=epsilon*a_ij*(pi_ii/pi_ij)=O(epsilon).

In row j both off-diagonal input/diagonal ratios consequently tend
to zero: the term from k is O(epsilon), and the term from i is
O(epsilon^2). Hence pi_bar_jj=1. Similarly pi_bar_kk=1. There is
only ONE potentially mixed row. Its covariance has norm at most1/2,
by the finite variance bound Var(w)<=osc(w)^2/4<=||w||_2^2/2.

Otherwise each limiting row has at most one positive off-diagonal
entry. A nondeterministic row i must then have a positive diagonal
and a single positive off-diagonal entry j. Associate the edge i->j.
These mixed-row edges cannot contain a directed cycle: on every
simple cycle the SAME-input identity is

    product_cycle(pi_i,next/pi_ii)
                           =epsilon^k*product_cycle a_i,next.

Its left side would tend to a strictly positive number, while the
right tends to zero. Three mixed rows would have three nonself
outgoing edges on three vertices and therefore a cycle. Thus there
are at most TWO mixed rows. Their unordered edges are distinct,
since two opposite edges would already be a forbidden two-cycle.

A binary row mixed on i,j has covariance
p(1-p)*(e_i-e_j)(e_i-e_j)^T <= (1/4)*L_ij. Two distinct edges on
three vertices form a path. Relabel its center0 and leaves1,2.
The elementary identity

    3||w||_2^2-[(w0-w1)^2+(w0-w2)^2]
           =((w0+2w1)^2+(w0+2w2)^2)/2 >=0

proves ||L_path||<=3. Deterministic rows have zero covariance.
Therefore in EVERY limiting pattern

    ||sum_i Cov(pi_bar_i)||_op <=3/4.                (3)

This also covers a row whose diagonal vanishes: if it has only one
positive off-diagonal limit it is deterministic, and if it has two
then the first case applies. No limiting row is omitted.

## 3. Compactness upgrades this to a uniform sharp global gap

The covariance sum is a polynomial in the probability entries, and
its finite-dimensional operator norm is continuous. If for some
eta>0 arbitrarily small epsilon admitted an input with Hessian norm
greater than3/4+eta, Section2's compact subsequence would contradict
(3). Hence

    limsup_(epsilon->0) sup_(z in E)||Hess V_epsilon(z)|| <=3/4.

The value3/4 is sharp. Fix high column2, set Q2=1,
Q0=epsilon*a_02 and Q1=epsilon*a_12. Row0 tends to half on0,2;
row1 tends to half on1,2; row2 tends to the point mass at2. The
covariance limit is exactly(1/4)*L_path, whose norm is3/4.

Thus the actual global supremum tends to3/4. In particular there
exists a positive epsilon0, depending only on the six fixed a_ij,
such that for ALL 0<epsilon<epsilon0 and ALL z in E,

    0 < Hess V_epsilon(z) <= (7/8)*I.                (4)

The strict lower sign means positivity at each finite point, not a
uniform positive lower bound on the whole noncompact plane. No
effective epsilon0 is asserted. If the relative a_ij themselves
degenerate with epsilon, the limiting support argument's first
case can fail; (4) is not claimed from an upper ratio bound alone.

## 4. The same-kernel storage is now globally convex, without domain cuts

Fix a kernel satisfying(4), and put

    A(z)=||z||_2^2/2-V(z).

Then (1/8)I<=Hess A<=I on the ENTIRE E. For every x the function
A(z)-x dot z is strongly convex and coercive; it has one minimizer
z0(x), whose critical equation is F0(z0)=x, F0=id-grad V.
Strong monotonicity proves that F0^-1 is8-Lipschitz. Its derivative
is everywhere invertible, so local inverse differentiability and
uniqueness give a smooth global inverse. Define

    Astar(x)=x dot z0(x)-A(z0(x)),
    W(x)=Astar(x)-||x||_2^2/2.

Then

    grad W=g0=z0-x,
    Hess W=(I-Hess V(z0))^-1-I >=0.                 (5)

This is ONE globally defined convex storage, from the SAME physical
V; no moving local inverse or log-domain extension is required.
Testing the defining maximum at z=x proves W(x)>=V(x)>=0.
V is coercive since one minimum-to-maximum row ratio yields
V(z)>=log(min_(i!=j)epsilon*a_ij)+osc z. Thus W is coercive too.

The earlier constrained-conjugate slow-tail paper remains unchanged.
Here the newly PROVED global gap, not a convexity assumption, removes
its convex-set/whole-segment domain restrictions.

## 5. A global softmax Taylor bound gives the actual force-square loss

For any g in E let p=softmax(g), d(g)=3p-1. Put C_p=diag p-pp^T.
Its operator norm is at most1/2. For a direction u, p'=C_p u and

    D C_p[u]=diag(p')-p' p^T-p (p')^T.

Because ||p||_2<=1 and ||p'||_2<=||u||_2/2, the three terms give
||D C_p[u]||<=3||u||_2/2. Therefore the derivative of d has global
Lipschitz constant9/2. On E, d(0)=0 and Dd(0)=I. The segment
Taylor integral proves, for EVERY g in E,

    ||d(g)-g||_2 <=(9/4)||g||_2^2.                  (6)

There is no small-force assumption in(6). At an actual bare input
z, g=P log(3nu) and p=nu, so d(g)=grad V(z) exactly. Its actual
output is x=z-g, while F0(z)=z-d. The global8-Lipschitz inverse
in Section4 and(6) yield

    ||g0(x)-g||_2=||z0(x)-z||_2<=18||g||_2^2.       (7)

Along ANY actual inertial step set v=x-y, v_next=x_next-x, and use
its NEW force g, so v_next=v-g. Convexity of W and exact expansion
give for E(x,y)=W(x)+||x-y||_2^2/2

    E_next-E=-||g||_2^2/2-D_W(x,x_next)
                              +(g0(x_next)-g) dot v_next
             <=-(1/2-18||v_next||_2)*||g||_2^2.      (8)

In particular EVERY actual step with outgoing ||v_next||_2<=1/72
pays at least||g||_2^2/4, irrespective of its incoming speed,
force magnitude, position or direction. This is a closed physical
inequality; the actual dynamics have not been replaced by F0.

## 6. Whole-tail consequence and the exact unresolved large-step budget

If every sufficiently late velocity has norm at most1/72, summing
(8) and W>=0 gives sum||g_n||_2^2<infinity. Hence g_n->0 and
d_n->0. The strict convex coercive V has one stationary point.
The actual normalized column history has a compact positive ratio
absorber; its bare inputs are compact as well. They therefore tend
to that point, and x_n=z_n-g_n tends to it too. The usual exact
original cumulative seed and homogeneous output formula supply
positive factors of the SAME original K and BOTH uniform original
marginals, at their original common total.

What remains OPEN is whether every actual history eventually has
these small velocities, or whether all larger-speed coupled wall,
corner and sector charges can be paid in a cumulative estimate.
Neither the global Hessian gap nor(8) supplies that step. This is
not an all-start theorem for the family, a new restricted-family
replacement goal, a periodic exclusion, or an actual counterexample.
No numerical epsilon threshold, arithmetic run or source graph is
claimed. The unrestricted full-rank-three target remains open.
