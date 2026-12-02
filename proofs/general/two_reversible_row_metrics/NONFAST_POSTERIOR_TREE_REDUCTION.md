# A uniform physical tree reduction at every nonfast input

Agent2, 2026-11-17 UTC. Complete derivation BEFORE use. This supplies
an actual one-step alphabet and a quantitative fixed-alphabet prefix
comparison for a strictly positive near-diagonal3x3 kernel. It does
not infer a global time-block decomposition from a pointwise alphabet.
No code, trajectory, numerical control, interval evaluation or solver
is used. Earlier star/fork sources remain unchanged.

## 1. The same actual input and its active posterior graph

Fix six positive coefficients a_ij, i!=j, and

    Kii=1, Kij=epsilon*a_ij for i!=j, epsilon>0,
    amin=min a_ij>0, amax=max a_ij.

Use raw uniform targets r=c=(1,1,1); every original common scale
C/3 gives the same column map. At ANY positive bare input z define

    pi_ij=Kij*zj/(Kz)_i, nu_j=sum_i pi_ij.

Each row is a probability vector, every diagonal is positive, and
sum_j nu_j=3. Let0<eta<=1/4. Retain a nonself edge i->j exactly
when pi_ij>=eta; retain every diagonal entry. Suppose

    epsilon*amax^2/amin<eta^2.                     (1)

This is an explicit small-epsilon condition for fixed coefficients;
no assumption on z or its velocity enters it.

## 2. Derive the exhaustive thirteen-support alphabet

Two opposite active edges would give

    eta^2<=pi_ij*pi_ji
       =epsilon^2*a_ij*a_ji*pi_ii*pi_jj
       <=epsilon^2*amax^2.

But(1), amax>=amin and eta<=1 imply epsilon*amax<eta,
a contradiction. Thus active two-cycles are impossible.

For three DISTINCT labels i,j,k, suppose i->j and j->k are both
active. The second edge gives

    zk/zj=pi_jk/(epsilon*a_jk*pi_jj)
                                      >=eta/(epsilon*amax),

because pi_jj<=1. Within the SAME row i,

    pi_ik/pi_ij=(a_ik/a_ij)*(zk/zj)
                      >=eta*amin/(epsilon*amax^2).

As pi_ik<=1, this implies

    pi_ij<=epsilon*amax^2/(eta*amin)<eta,

contradicting the first active edge. There is therefore no directed
two-edge path. A longer directed cycle on three vertices contains
such a path, so it is excluded too.

Every nonself active graph on three vertices is consequently empty,
one directed edge, two edges with common source, or two edges with
common target. These are the identity, wall, fork and star supports:
1+6+3+3=13 possibilities. This classification is exact for every
input under(1), even when a column marginal is very small. Diagonal
retention in a limiting posterior is not needed for this finite
active-edge argument.

Let KG retain the literal SAME entries of K at these edges and at
the diagonal, and set all other entries to zero. It is a fixed
nonnegative matrix once G is selected, and its positive diagonal
makes its ordinary/inertial maps well-defined on all positive inputs.

## 3. Uniform relative output comparison at a nonfast step

Assume in addition that the ACTUAL bare column marginal satisfies

    nu_j>=a for every j, 0<a<=1, eta<=a/4.         (2)

For row i let ei be the actual probability mass of its discarded
off-diagonal entries. There are at most two, each below eta, so

    0<=ei<2eta<=1/2.

The retained row mass is (1-ei)(Kz)_i. Thus its exact row posterior
is piG_ij=pi_ij/(1-ei) at a retained entry and zero otherwise.
Writing nuG_j=sum_i piG_ij, there are at most two discarded
off-diagonal incoming terms in any column. Renormalization increases
every retained contribution, and also enlarges it by at most
1/(1-2eta). Therefore

    nu_j-2eta<=nuG_j<=nu_j/(1-2eta).               (3)

In particular all quantities in(3) are strictly positive by(2).
The actual raw-uniform response satisfies S_K(z)_j=zj/nu_j,
and the retained-tree response satisfies S_KG(z)_j=zj/nuG_j.
Consequently

    1-2eta<=S_KG(z)_j/S_K(z)_j
                                   <=1/(1-2eta/a).             (4)

Since a<=1 and2eta/a<=1/2, the elementary inequality
-log(1-t)<=t/(1-t)<=2t for0<=t<=1/2 proves

    |log S_KG(z)_j-log S_K(z)_j|<=4eta/a.          (5)

After anchoring at any one common column, the maximum coordinate
error is at most8eta/a. There is NO bare-ratio, incoming-speed,
low-input lower-bound or high/high-comparability hypothesis in this
bound. The small perturbation is controlled by discarded PHYSICAL
posterior mass and the ACTUAL nonfast column floor.

The lower column floor is essential: a tiny discarded contribution
can be a large relative change in a nearly vanished column. The
separate actual fast-step payment controls that regime instead;
no relative estimate is silently extended to it.

## 4. Exact canonical gauges and a fixed-tree prefix theorem

Each retained support is a tree or a one-edge graph. Choose positive
column factors D_i satisfying

    D_j/D_i=1/(epsilon*a_ij) for every retained i->j,

and set E_i=1/D_i. Such factors exist by following the one/two
undirected tree edges from any chosen positive root; there is no
cycle consistency condition. Then E*KG*D has diagonal1 and every
retained off-diagonal entry1. After a simultaneous permutation of
row and column labels it is the literal identity, wall, fork or
star kernel already derived separately. Direct reciprocal-column
substitution proves

    S_(E KG D)(q)=D^-1*S_KG(D*q).

The SAME fixed gauge conjugates inertial histories too, and leaves
their multiplicative velocities, hence J0, unchanged. No dynamic
equivalence by transposition is used.

Now fix ONE such G and an actual finite positive-kernel prefix of
T updates. Suppose at every ACTUAL bare input all omitted posterior
entries are below eta and every actual column marginal is >=a.
G may include an edge whose actual weight later falls below eta;
only the omitted-edge inequalities are needed for(3)--(5).

Compare with the fixed-KG inertial history, using anchored maximum
norm on both pair states. Both maps have pair Lipschitz constant
at most6: their full ordinary log derivatives have stochastic rows,
anchor subtraction gives at most2, and extrapolation gives a factor3.
If the initial pair error is d0, then(5) at the ACTUAL inputs and
the fixed-tree Lipschitz bound give the explicit induction

    d_t<=6^t*d0+(8eta/a)*(6^t-1)/5, 0<=t<=T.     (6)

This theorem does not require the reference inputs to satisfy the
active threshold. Its hypotheses are on the actual fixed-K prefix,
so it assumes neither its desired shadowing conclusion nor a moving
sequence of independent kernels. For example one may start the
reference at the very same actual pair, making d0=0.

## 5. Exact progress and the remaining temporal obligation

Every nonfast actual input is covered by one of the thirteen
supports, with the quantitative whole-output bound(5). If a fixed
support covers a prefix, (6) supplies its actual comparison even
when fork high coordinates have arbitrarily large mutual ratio.
The earlier dense-star/fork ratio-bound theorems remain valid,
separate sufficient ways to check physical blocks.

There is an exact shared interface with the actual fast-step
kinetic law. If Kbare=-(1/3)sum_j log nu_j<=log7, then
product_j nu_j>=1/343. Since the other two entries are each<=3,
every nu_j>=1/3087. Thus one may fix a=1/3087 for this ENTIRE
nonfast entropy class. If Kbare>log7 instead, every produced
step has the exact positive kinetic loss Kbare-log7. Under(1),
every actual step after the ordinary-output prefix is therefore
covered by either this fixed-floor tree approximation or that
exact fast payment. This is a pointwise dichotomy, not a claim
that the chosen supports stay fixed at successive times.

For the existing scale choices J of order L^(3/4), R=L^(9/10),
epsilon=exp(-L) and eta=exp(-R), condition(1) holds for all
sufficiently large L. For any independently supplied fixed-tree
prefix with T<=4J+2 and fixed a>0, the last error in(6) tends to
zero because 6^(4J+2)*eta tends to zero. This compatibility does
NOT bound the number of tiny-threshold active indices or prove
that one tree covers that entire prefix.

The active graph selected at successive inputs may change. A
global proof must still select and match actual blocks, pay those
switches and long quiet flights, and combine the fast-step and
corner endpoint losses without dropping accumulated errors. No
whole-history positive-epsilon convergence, eventual small velocity,
numerical epsilon threshold or unrestricted rank-three theorem is
asserted here. No computation was performed.
