# Uniform contact truncation and positive-epsilon dense-star transfer

Agent4, 2026-11-17 UTC. Complete derivation before use or computation.
This combines the proved corner convexity with an actual positive-kernel
comparison. The finite-block constants do not depend on incoming velocity
or a positive lower bound for the two low bare coordinates. It does not
prove that every tail is covered by such blocks or control every positive-
epsilon quiet interval. The unrestricted rank-three problem remains open.

## 1. A uniform number of strong contact indices

Retain the exact star/fork sequences of UNIFORM_CORNER_IMPULSE_BOUNDS,
and fix an integer J>=3. Each physical ratio A_i,n is >2 at produced
states and satisfies A_i,n+1-2A_i,n+A_i,n-1>=2. Its sublevel set

    {n:A_i,n<=J^2}

is a consecutive integer interval: increasing first differences make
the sequence convex. At a minimum m, the proved bound is

    A_i,m+k>2+k(k-1), A_i,m-k>2+k(k-1).

For k>=J+1, the right side exceeds J^2. Consequently EACH channel
has at most2J+1 active indices. The union of the two channel contact
sets consists of at most TWO intervals and has at most4J+2 indices.
This includes arbitrary finite produced blocks and forward histories;
one may first use finite subintervals and then increase them.

The gap between the two intervals is not bounded here. A bound on
the number of active indices is not a bound on an enclosing time window.

## 2. Uniform reciprocal and force tails over arbitrarily long quiet gaps

For one channel, consider its indices with A_n>J^2. On either side of
the sublevel interval, take the first quiet index moving outward. The
outward first difference is nonnegative, and subsequent differences
increase by at least2. Thus along that tail

    A_(t+k)>J^2+k(k-1), k>=0.

If the sublevel set is empty, split at a minimum instead and use the
same lower bound on both sides. For a finite block, use only its
available indices. Therefore each one-sided quiet tail obeys

    sum_(k>=0)1/A_(t+k)
      <=(J+1)/J^2+sum_(k>=J+1)1/[k(k-1)]
      =(J+1)/J^2+1/J<=3/J.

There are at most two tails, so uniformly

    sum_{n:A_n>J^2}1/A_n<=6/J.                    (1)

Call a STEP n quiet when BOTH output ratios A_i,n+1 exceed J^2.
For the star, the exact weights p_i obey p_i<3/A_i,n+1<1/3.
Its unprojected log force is

    f=(log(1-p0),log(1-p1),log(1+p0+p1)).

The elementary inequalities -log(1-t)<=2t for0<=t<=1/2 and
log(1+t)<=t give ||f||_1<=3(p0+p1)<=9 sum_i1/A_i,n+1.
Orthogonal mean-zero projection does not enlarge the Euclidean
norm. Equation(1) therefore bounds the TOTAL quiet velocity impulse

    sum_quiet ||Delta v_n||_2<=108/J.             (2)

For the fork, w_i=1/(A_i,n+1-1)<2/A_i,n+1 and w0+w1<1/4
on quiet steps. Its force is

    f=(log(1-w0-w1),log(1+w0),log(1+w1)).

Now ||f||_1<=3(w0+w1)<=6 sum_i1/A_i,n+1, whence

    sum_quiet ||Delta v_n||_2<=72/J.              (3)

These estimates control the entire possibly infinite quiet set, not
only separately chosen tails. They control VELOCITY impulse, not
position displacement or the phase accumulated during a long flight.

## 3. The literal positive near-diagonal kernel in star coordinates

Fix all six positive coefficients a_ij and take K_epsilon,ii=1,
K_epsilon,ij=epsilon*a_ij, with uniform equal target weights. Choose
column2 as the star's high coordinate. Set

    D=diag(a02,a12,1/epsilon),
    E=diag(1/a02,1/a12,epsilon).

These are positive gauges. Direct multiplication gives

    Kprime=E*K_epsilon*D
          =[[1,epsilon*b01,1],
            [epsilon*b10,1,1],
            [epsilon^2*c0,epsilon^2*c1,1]],
    b01=a01*a12/a02, b10=a10*a02/a12,
    c0=a20*a02, c1=a21*a12.                       (4)

The exact ordinary column map satisfies

    S_Kprime(q)=D^-1*S_Kepsilon(D*q),             (5)

for the original K_epsilon. The row gauge cancels from the row
normalization; the column gauge conjugates the column map. Thus the
inertial profile history is conjugated by the SAME fixed D^-1.
No marginal is changed and no time-varying gauge is inserted.

At epsilon=0, Kprime is the literal star matrix. This is an exact
positive-epsilon family in fixed star coordinates, not an arbitrary
sequence of stochastic matrices.

## 4. A uniform value comparison including vanishing low inputs

Let 0<epsilon<=1 and normalize a bare input as q=(z0,z1,1) with
0<zi<=M, M>=1. In the star, row masses are m0=z0+1,m1=z1+1,mH=1.
Define

    C(M)=M*max(b01,b10,c0+c1),
    B(M)=max(C(M),(M+1)*(b10+c0),(M+1)*(b01+c1)).

All positive-epsilon row masses are between m_i and
(1+epsilon*C(M))*m_i. For the reciprocal column sums D_j, positivity
therefore gives the lower bound

    D_j(epsilon)>=D_j(0)/(1+epsilon*C(M)).

For low column0 the two extra numerator terms give

    D0(epsilon)<=1/m0+epsilon*b10+epsilon^2*c0
       <=[1+epsilon*(M+1)*(b10+c0)]*D0(0),

since D0(0)=1/(1+z0)>=1/(M+1). Column1 has the analogous bound.
High-column numerators are unchanged, so DH(epsilon)<=DH(0).
Combining these positive comparisons proves for ALL THREE columns

    (1+epsilon*B(M))^-1 <= D_j(epsilon)/D_j(0)
                                      <=1+epsilon*B(M).         (6)

The reciprocal outputs obey the same relative bounds. Their log
error is at most log(1+epsilon*B(M))<=epsilon*B(M) in each coordinate.
After anchoring at the high coordinate, the maximum log-coordinate
error is at most2epsilon*B(M).

There is NO positive lower bound on z0,z1 in these constants. In
fact all row and column denominators in this argument extend
continuously to zi=0, and every output remains positive on the
closed square [0,M]^2. Thus a low column's bare posterior may tend
to zero without invalidating this output-value comparison.

## 5. A finite-prefix bootstrap uniform over incoming velocities

Use anchored high-coordinate logs and maximum norm on the two free
coordinates and on current/previous pairs. For ANY nonnegative kernel
with no zero row or column, its ordinary positive column log-map has
derivative with nonnegative stochastic rows before anchoring. The
anchored derivative has absolute row sum at most2. Integration along
a log segment proves a global2-Lipschitz map. Therefore its inertial
pair map has global Lipschitz constant at most6: the top is bounded
by2*(2||Delta current||+||Delta previous||), and the bottom is the old
current. This applies to both the star and every Kprime in(4).

Fix a finite star prefix of T>=1 updates whose normalized BARE low
inputs satisfy 0<zi<=M at each update. Let 0<r<=log2/3 and put

    S_T=(6^T-1)/5, Bstar=B(2M).

Start an actual positive-epsilon pair within distance
r/(2*6^T) of the star's initial log pair, and require

    0<epsilon<=min(1,r/[4*Bstar*S_T]).             (7)

Then the actual and star pair states stay within distance r at all
T updates. Here is the required persistence proof. If a current pair
error is <=r, its bare anchored log error is <=3r, so the actual low
bare inputs are <=M*exp(3r)<=2M. Thus(6) applies to the ACTUAL bare
input, giving a pair-map discrepancy at most2epsilon*Bstar. The
global6-Lipschitz star map and induction yield

    error_t<=6^t*error_0+2epsilon*Bstar*(6^t-1)/5
            <=r/2+r/2=r, 0<=t<=T.                (8)

The hypothesis required for the next use of(6) is established at
each stage by this very bound. It is not assumed from the desired
shadowing conclusion. No lower bare-input bound or incoming
velocity norm enters(7),(8).

## 6. Actual progress and the unclosed global transition problem

On a dense star interval where both produced ratios A_i,n+1<=J^2,
equation(5) of the impulse paper implies the corresponding B_i< J^2.
Thus the uniform block comparison applies there with M=J^2, even
for unbounded incoming log velocities. Section1 bounds the number
of consecutive dense-contact updates independently of that velocity.

However sparse contacts, phase changes, and quiet positive-epsilon
flights are not covered by this one chart. Equations(2),(3) are exact
BOUNDARY impulse bounds; they are not bounds for the additional
positive entries over arbitrarily long physical flights. A small
velocity error may also accumulate a large position/phase error in
a long gap. Neither may be discarded using finite-prefix continuity.

The actual global small-outgoing-velocity storage remains available
once entry is proved. This paper supplies uniform contact truncation
and a conditional quantitative actual positive-epsilon block theorem;
it does not establish that entry or an all-start positive-kernel
convergence theorem. No code, arithmetic control, trajectory, interval
evaluation, compiler or solver was used.
