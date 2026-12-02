# A finite global energy-entry criterion for the actual near-diagonal map

Agent2, 2026-11-17 UTC. Complete derivation BEFORE use. This strengthens
the previously proved eventual-small-velocity implication to an explicit
invariant terminal set, with no restriction on the position coordinate.
It uses the SAME physical V/W of GLOBAL_NEAR_DIAGONAL_CURVATURE0dfcff24.
It does not prove that every actual history reaches this set. There is
no code, numerical threshold computation, interval test or trajectory.

## 1. Exact physical setting and a global storage comparison

Fix six positive a_ij, let Kii=1,Kij=epsilon*a_ij for i!=j, and
take uniform original targets C/3 at arbitrary C>0. Fix epsilon in
the qualitative positive range already PROVED in0dfcff24, so on
the whole Euclidean mean-zero plane

    Ri(x)=sum_(j!=i)epsilon*a_ij*exp(xj-xi),
    V(x)=sum_i log(1+Ri(x)),
    0<Hess V(x)<=(7/8)I, V(x)>=0.

That proof constructs the unique global convex proper storage

    W(x)=sup_y[V(y)-||x-y||_2^2/2]>=V(x),
    E(x,v)=W(x)+||v||_2^2/2>=0.                   (1)

We first prove the matching upper bound

    V(x)<=W(x)<=8V(x), for EVERY x.              (2)

Write l=7/8. Global Hessian control gives the ordinary smoothness
inequality V(x+h)<=V(x)+gradV(x).h+l||h||^2/2. Substituting
h=-gradV(x)/l, and using V>=0, proves

    ||gradV(x)||^2<=2l V(x).

The same smoothness inequality in the defining supremum in(1)
gives

    W(x)<=V(x)+sup_h[gradV(x).h-(1-l)||h||^2/2]
         =V(x)+||gradV(x)||^2/[2(1-l)]
         <=V(x)/(1-l)=8V(x).

All suprema are over the whole plane, and completing the finite
positive quadratic square justifies their values. No constrained
inverse domain or new potential is introduced.

## 2. A small sublevel forces the next actual velocity to be slow

Set the exact terminal energy level

    tau=1/65536=2^(-16).

Take ANY actual current log pair (x,y), put v=x-y, and assume
E(x,v)<=tau. Since W>=0 and W>=V,

    ||v||_2<=1/128, V(x)<=E,
    Ri(x)<=exp(E)-1<=2E.                          (3)

For the first bound, ||v||^2<=2tau<1/128^2. For the last one
each nonnegative log term is at most V; also exp(t)<=1+2t on
0<=t<=1/2. This elementary inequality follows by differentiating
log(1+2t)-t, whose derivative is(1-2t)/(1+2t)>=0 there.

The actual bare log input is z=x+v. Each off/diagonal ratio at z
is its value at x multiplied by exp(vj-vi). Because

    |vj-vi|<=2||v||_2<=1/64<1/2<=log2,

all these factors are at most2. Thus every bare row off-sum is

    Ri(z)<=4E.                                    (4)

Let nu_j be the RAW sum of its actual three row probabilities.
Its diagonal contribution is at least1-Rj(z)>=1-4E, while each
of its two incoming off contributions is at most4E. Hence

    1-4E<=nu_j<=1+8E.

For E<=tau<1/8, the elementary log bounds give
|log nu_j|<=8E. The actual projected force g=P log nu consequently
satisfies

    ||g||_2<=8sqrt3 E<=16E.

The actual next velocity is vnext=v-g. Combining this with(3),

    ||vnext||_2<=1/128+16tau=33/4096<1/72.          (5)

The final comparison is the integer inequality33*72<4096. Every
quantity in this estimate is actual and positive-kernel; the map
is not replaced by the auxiliary gradient map id-gradV.

## 3. Invariant terminal set and whole-tail completion

The already proved all-position slow-output inequality states

    ||vnext||_2<=1/72
      =>E(xnext,vnext)<=E(x,v)-||g||_2^2/4.         (6)

Equation(5) supplies its premise, rather than assuming an eventually
slow future. Equations(5)--(6) show that the actual pair sublevel

    {(x,y):E(x,x-y)<=tau}

is forward invariant. Induction from ONE entry time proves that
every later outgoing velocity satisfies(5) and that the energy
decreases with sum||g||^2 bounded by4E_at_entry.

Thus g tends to zero. The fixed positive kernel has the proved
compact projective profile absorber, or equivalently one may use
proper W and the bounded kinetic term for compactness of this
terminal tail. The bare inputs are compact as well. Since
gradV(z)=3softmax(g)-1 tends to zero and V is strictly convex,
all bare inputs tend to its unique stationary point. The actual
outputs xnext=z-g tend to that same point.

The usual literal cumulative seed Q0=1/v_original,Q1=1 and the
continuous homogeneous physical output formula then give convergence
of the SAME original matrix history, positive limiting factors of
the SAME K and BOTH original uniform margins C/3. This consequence
applies whenever the actual pair enters the stated sublevel at a
finite time. It assumes no prescribed future small-velocity tail.

## 4. A simple quiet-position and velocity test supplies entry

Suppose at a CURRENT position x every one of its six physical
off/diagonal ratios is <=1/M, M>0. Then

    Ri(x)<=2/M, V(x)<=6/M, W(x)<=48/M.

Consequently the explicit finite test

    48/M+||v||_2^2/2<=tau                          (7)

proves terminal entry. For example the exact sufficient constants

    M>=2^23, ||v||_2<=1/256

give E<=14/2^20<16/2^20=tau. These are algebraic proof constants,
not a computed positive epsilon threshold or sampled state.

There is an actual quiet-FLIGHT-to-position bridge too. If the
preceding bare input is quiet at level1/M with M>=4, its raw column
mass lies in[1-2/M,1+2/M]. Its produced output obeys, for every edge,

    epsilon*a_ij*Qplus_j/Qplus_i
      =(epsilon*a_ij*zj/zi)*(nu_i/nu_j)
      <=(1/M)*(1+2/M)/(1-2/M)<=3/M.               (8)

Therefore a velocity of norm<=1/256 just after such an actual
quiet step guarantees entry whenever M>=2^25, since M/3>=2^23.
This uses only the current produced position, not a falsely shared
boundary predecessor or a hypothetical complete scattering limit.

## 5. Precise progress and the remaining entry problem

For every fixed coefficient array, the qualitative global curvature
range gives this same explicit all-position terminal energy level.
It is nonempty for sufficiently small epsilon: V(0) tends to zero,
and W(0)<=8V(0), so a zero-velocity pair eventually satisfies(1).
No effective bound for that epsilon is claimed.

A nonconvergent actual history in this range must therefore avoid
the finite quiet-position/low-velocity criterion(7). In particular
after a quiet input at any fixed sufficiently large M it must have
velocity norm greater than1/256, or it would converge by the proof
above. This gives a concrete finite-entry target for the actual
fast-step, corner-prefix and quiet-flight payment arguments.

What remains unproved is that every positive history reaches this
target, or that all nonquiet switch work is paid before avoiding
it forever. The existence and invariance of the terminal set are
not such an entry theorem. No unrestricted positive rank-three
convergence or new all-start positive-epsilon family result follows.
All previous sources and formal packages remain unchanged.
