# A uniform explicit actual local basin for every symmetric J-aI kernel

Agent3, 2026-11-17 UTC. Complete derivation BEFORE any new code.
This is an actual local-contraction foundation for K_a=J-aI, ALL
0<=a<=1, including the zero-diagonal boundary. It does not assume
actual global curvature7/8, which is false on the entire parameter
family. No global entry, all-start family convergence, interval
certificate or specialized Lean binding is claimed. All closed ac1b68
files remain unchanged.

## 1. Exact model, positive denominators and log-pair dynamics

Let K_ij=1 for i!=j and K_ii=1-a, 0<=a<=1. Put S=3-a in[2,3].
Every row and column sums to S. For EVERY positive column input Q,
all row denominators m_i=sum_j Kij Qj are positive because each row
has two positive off-diagonal terms. Every column denominator
sum_i Kij/m_i is also positive for the same reason. Thus the raw
uniform-target response

    ordinary_K(Q)_j=1/[sum_i Kij/(KQ)_i]

is positive and smooth in positive Q, jointly with a. This remains
true at a=1; no strictly positive diagonal is used. Common scaling
of both prescribed targets C/3 cancels from this response, any C>0.

Let E={x:sum x_j=0} with the TRUE Euclidean L2 inner product, and
P be its orthogonal projection. Define the actual maps

    T_a(z)=P log ordinary_K(exp z),
    F_a(x,y)=(T_a(2x-y),x), (x,y) in E x E.

The ordinary response is homogeneous, so these are exactly the
centered-log cumulative recurrence, not an approximate model.
Since ordinary_K(ones)=ones, F_a(0,0)=(0,0) for every parameter.

## 2. Actual derivative and its uniform small-input estimate

For any log input z set

    A_ij(z)=Kij exp(z_j)/m_i(z),
    nu_j(z)=sum_i A_ij(z),
    B_jk(z)=sum_i A_ij(z) A_ik(z),
    M_jk(z)=B_jk(z)/nu_j(z).

All A are nonnegative, their row sums are one, and all nu are positive.
Direct differentiation of the literal positive column denominator gives
D[log ordinary_K(exp z)]_jk=M_jk(z). Consequently

    DT_a(z)=P M(z) restricted to E.                       (1)

No independently selected stochastic channel appears. At z=0,

    A(0)=K/S, nu(0)=ones, M(0)=K^T K/S^2.

The restriction of K to E is -a times the identity. Thus

    DT_a(0)=mu I_E, mu=a^2/S^2 in[0,1/4].                (2)

Now suppose |z_j|<=t for every j, t>=0. Literal positive sums give

    S exp(-t)<=m_i(z)<=S exp(t),
    exp(-2t) A_ij(0)<=A_ij(z)<=exp(2t) A_ij(0).

The inequalities include zero A_ii(0) at a=1. Summing and multiplying
only nonnegative terms yields

    exp(-2t)<=nu_j(z)<=exp(2t),
    exp(-4t) B_jk(0)<=B_jk(z)<=exp(4t) B_jk(0),
    exp(-6t) M_jk(0)<=M_jk(z)<=exp(6t) M_jk(0).

Each M(0) row sums to one. Since1-exp(-6t)<=exp(6t)-1,

    sum_k |M_jk(z)-M_jk(0)|<=exp(6t)-1.

The Euclidean operator norm is bounded by the Frobenius norm, itself
bounded by the L2 norm of the three row-L1 bounds. Orthogonal P has
norm one, so (1) proves the actual estimate

    ||DT_a(z)-mu I_E||_op<=sqrt(3)*(exp(6t)-1).           (3)

All constants are independent of a, with no lower diagonal bound.

## 3. Exact common quadratic contraction at the center

On pairs of vectors in E use the fixed positive quadratic form

    ||(h,k)||_Q^2=5||h||^2-2<h,k>+2||k||^2,
    Q=[[5,-1],[-1,2]].

Its elementary comparisons are

    ||h||^2+||k||^2 <= ||(h,k)||_Q^2
                    <=6(||h||^2+||k||^2).              (4)

Indeed the first difference equals3||h||²+||h-k||²; the second
is ||h+k||²+3||k||². Thus Q is a genuine fixed norm.

The center pair derivative is

    L_mu(h,k)=(mu*(2h-k),h).

For mu=0 the difference Q/2-L_mu^T Q L_mu has scalar matrix
[[1/2,-1/2],[-1/2,1]], with quadratic form

    (1/2)||h-k||^2+(1/2)||k||^2.

For mu=1/4 it is [[1/4,-1/8],[-1/8,11/16]], with form

    (1/4)||h-k/2||^2+(5/8)||k||^2.

Both are nonnegative. For every mu in[0,1/4], let theta=4mu.
The map L_mu=(1-theta)L_0+theta L_(1/4) is affine. The exact
quadratic variance identity gives

    L_mu^T Q L_mu
      =(1-theta)L_0^T Q L_0+theta L_(1/4)^T Q L_(1/4)
       -theta(1-theta)(L_(1/4)-L_0)^T Q (L_(1/4)-L_0)
      <=Q/2.

Thus uniformly

    ||L_mu||_Q<=1/sqrt(2)<3/4.                         (5)

This uses only two exact rational endpoint sums of squares, not a
numerical eigenvalue or a supplied local-stability premise.

## 4. An explicit invariant Q-ball and geometric actual attraction

Take the FIXED radius r=1/4096. If ||(x,y)||_Q<=r, (4) and
Cauchy--Schwarz give

    ||2x-y||<=sqrt(5)*sqrt(||x||^2+||y||^2)<=3r.

Hence every bare-log coordinate has absolute value<=3r. In (3)
use t=3r. Since18r<1/2 and exp(s)<=1/(1-s)<=1+2s for0<=s<=1/2,

    epsilon=||DT_a(2x-y)-mu I_E||_op
      <=sqrt(3)*(exp(18r)-1)<=72r.                     (6)

For a pair perturbation(h,k), the difference between the full actual
pair derivative and L_mu is (E_z(2h-k),0), ||E_z||<=epsilon. Its
Q norm is at most sqrt(5)*epsilon*||2h-k||, so (4) gives

    ||DF_a(x,y)-L_mu||_Q<=5epsilon.

Together with (5)--(6), this proves on the ENTIRE closed Q-ball

    ||DF_a(x,y)||_Q
       <=3/4+360/4096=429/512<7/8.                     (7)

The Q-ball is convex. Integrating the actual derivative along its
line segments (or the convex mean-value theorem in the fixed Q norm)
therefore gives Lipschitz constant7/8 on that ball. Because F_a(0)=0,
its image stays in the same Q-ball, and for every local initial pair,

    ||F_a^[n](x,y)||_Q <=(7/8)^n ||(x,y)||_Q ->0.        (8)

This is an actual invariant local basin, uniform on the WHOLE closed
parameter interval[0,1]. No assumed global7/8 curvature, positive
diagonal, full rank, supplied equilibrium or future-velocity condition
is used. In particular a=0 (rank one) and a=1 (zero diagonal) are included.
A simple literal inner entry box is |x_j|,|y_j|<=2^-15: (4) gives
Q norm<=6*2^-15=3/16384<r. The inner box itself is not asserted invariant;
the enclosing Q-ball is invariant by (7)--(8).

## 5. Literal original completion and remaining global obligation

For arbitrary positive initial cumulative profiles, the centered-log
recurrence is exactly F_a. If any one actual pair enters the Q-ball,
(8) proves convergence of its whole subsequent projective history to
ones. No global entry statement follows from local contraction alone.

For the SAME original matrix K and any positive original auxiliary,
the canonical seeds are Q0=1/v_initial,Q1=ones. Row and column
normalizations are well-defined at every finite step even at a=1,
because every positive diagonal scaling of K retains positive row
and column sums. The standard explicit cumulative-output formula can
therefore be checked directly by induction without invoking a theorem
whose premise requires every Kij>0. Here n>=0 is the ZERO-BASED original
step index and bare_n=Q_(n+1)^2/Q_n, so the first output uses bare_0=v_initial:

    X_(n+1),ij=(C/3)*Kij*Q_(n+2),j/(K bare_n)_i.

Homogeneity removes the raw common scales. Once the centered logs of
Q converge to zero, the actual extrapolated directions also tend to
ones, and continuity of the positive row/column denominators gives

    X_n -> [C/(3S)] K.

The limiting row and column sums are BOTH C/3, and the factors relative
to SAME K are C/(3S)>0 and ones. At a=1 the diagonal remains zero as
it must; no strict positivity of that boundary matrix is claimed.
This completion is local/entry-conditional and covers the whole
original history by removal of a finite prefix.

The missing theorem is still that EVERY actual trajectory enters this
basin. The independently written uniform history absorber gives a
fixed compact outer box, not that entry. No finite covering certificate,
all-a global convergence, specialized code, compiler or numerical
trajectory is included in this note. Independent full mathematical
and semantic gates are required before use.
