# A position-independent slow-tail force-square payment near the diagonal

Agent4, 2026-11-17 UTC. Complete analytic derivation before any
computation or use. This gives an ACTUAL conditional whole-tail
convergence criterion, with constants independent of the growing
log absorber. It does not establish eventual slow velocities and
therefore does not prove unrestricted convergence near the diagonal.
The four-section posterior-control note is a dependency.

## 1. Physical hypotheses and the conclusion to be proved

Let K be strictly positive3x3, with matching row/column labels and

    K_ij/K_ii <= tau<=h, i!=j, h=1/100000.

Both original targets are uniform with the SAME arbitrary positive
total. Normalize that total only for probability calculations, so
r=c=(1/3,1/3,1/3). All ordinary column maps are unchanged.
Fix the Euclidean mean-zero plane E in R^3. For the actual normalized
log-pair history write

    x_next=T(2x-y), v=x-y, v_next=x_next-x.

Assume that ||v_n||_2<=h for every sufficiently late n. We prove
convergence of the ENTIRE profile history and hence the SAME-original
matrix history. This hypothesis concerns velocities, not a fixed
position ball, a period, or finitely many samples.

For a bare log input z in E set Q=exp(z) coordinatewise. Let pi and
nu=nu(Q) be its actual row posteriors and intermediate column marginal.
Define

    g=P log(3nu), d=3nu-1,
    R_i(z)=sum_(j!=i)(K_ij/K_ii)*exp(z_j-z_i),
    V(z)=sum_i log(1+R_i(z)).                        (1)

Here P is Euclidean mean-zero projection. Direct differentiation
gives grad V=d and Hess V=sum_i Cov(pi_i). The actual map is
T(z)=z-g. Thus at each new state z=2x-y=x_next+g and

    v_next=v-g.                                    (2)

The SAME physical V is used throughout; no kernel or actual update
is replaced by a reference model.

## 2. A fixed small row-mixing region and uniform curvature

Put delta=1/100 and define a convex compact set of bare inputs

    C={z in E:R_i(z)<=delta for all i}.

Each R_i is a convex sum of exponentials. Positivity of every
off-diagonal coefficient bounds every difference z_j-z_i on C,
so C is compact in E. It has nonempty interior: R_i(0)<=2tau<delta.

On C, the off-diagonal mass in row i is
out_i=R_i/(1+R_i)<=delta. For any vector w in E,

    Var_pi_i(w)<=sum_j pi_ij*(w_j-w_i)^2
               <=2*out_i*||w||_2^2.

Consequently

    0<=Hess V<=6delta*I < I/4 on C.                 (3)

Consider a sufficiently late actual produced state, so its incoming
and outgoing velocities in (2) have norm at most h. Then ||g||<=2h
and eta=osc g<=2||g||<=4h<log2. The exact physical three-node
posterior bound proves

    Eoff=sum_(i!=j)pi_ij<=6eta+9tau<=33h<1/1000.

Every R_i=out_i/(1-out_i) is therefore at most1/999<delta/4.
This holds at EVERY such actual bare input, independent of position.

Let rho=1/10. If ||z'-z||<=rho at one of these bare inputs, every
log difference changes by at most2rho=1/5. Thus

    R_i(z')<=exp(1/5)*R_i(z)<2*(delta/4)<delta.

The whole closed radius-rho ball about z is in int C. We used only
log2>1/2, so no exponential or logarithm was evaluated numerically.

## 3. A single well-defined storage from the same convex V

On C set A(z)=||z||_2^2/2-V(z). Equation(3) gives

    (3/4)I < Hess A <= I.

Extend A by +infinity outside C and define the finite value function

    Astar(x)=max_(z in C)[x dot z-A(z)],
    W(x)=Astar(x)-||x||_2^2/2.                      (4)

The maximum exists by compactness and is unique by strong convexity
of A on C. Astar is continuous: it is the maximum of affine functions
with slopes in one fixed compact set, hence is globally Lipschitz.
Thus W is continuous and bounded below on each compact x set.

Write F0(z)=z-grad V(z). Where the maximizer z0(x) is interior,
the first-order condition is F0(z0)=x. Invertibility of I-Hess V
and the inverse function theorem give smoothness there. Differentiating
the attained value in (4) gives

    grad W(x)=z0(x)-x=:g0(x),
    Hess W(x)=(I-Hess V(z0(x)))^-1-I >=0.            (5)

These statements are used only on the explicitly justified segments
below. W is NOT presumed globally convex outside that region.

## 4. The true force differs from the storage force only quadratically

The probability vector nu is softmax(g), so d=3softmax(g)-1.
The covariance of any probability vector has Euclidean operator norm
at most1/2: its variance is at most one quarter of a coordinate range
squared, and that range is at most sqrt2 times the Euclidean norm.
The mean-value integral from zero therefore gives

    ||d||_2<= (3/2)||g||_2.                         (6)

For |d_j|<=1/2, direct integration of the scalar log derivative yields
|log(1+d_j)-d_j|<=d_j^2. Since P has norm one and sum d=0,

    ||g-d||_2<=||d||_2^2<=(9/4)||g||_2^2.           (7)

At our actual weak-force points |d_j|<=3h<1/2. If x=z-g is the
actual output, then x-F0(z)=d-g. The map z' -> x+grad V(z') has
Lipschitz constant less than1/4 on the radius-rho ball in Section2.
Its displacement at the center z is at most9h^2<rho/4. It therefore
maps that ball strictly into itself and has an interior fixed point.
Strong convexity makes it the unique maximizer z0(x) of (4).

For any two points a,b in C, integrating (3) along their segment
shows that F0 is strongly monotone, with

    ||F0(a)-F0(b)||_2 >=(3/4)||a-b||_2.

Apply this to z0(x) and the actual z, and use(7). The resulting
quadratic force error is

    ||g0(x)-g||_2=||z0(x)-z||_2<=3||g||_2^2.        (8)

No term proportional to tau*||g|| remains. The implicit storage
construction accounts for the full linear same-kernel curvature.

## 5. Every actual small-velocity step has a closed force-square loss

For consecutive sufficiently late x and x_next, both actual forces
have norm at most2h. Center the inverse construction at the actual
bare input z producing x. For every point b on [x,x_next],

    ||b-F0(z)||_2<=||x_next-x||_2+||g-d||_2
                  <=h+9h^2<rho/4.

The same fixed-ball argument therefore places EVERY maximizer z0(b)
inside int C. Formula(5) holds all along the entire x segment, so

    D_W(x,x_next)=W(x)-W(x_next)
                    -grad W(x_next) dot(x-x_next)>=0.             (9)

Define the actual tail storage E_n=W(x_n)+||v_n||_2^2/2. Expanding
at the NEW point and using(2) gives the exact identity

    E_next-E=-||g||_2^2/2-D_W(x,x_next)
                           +(g0(x_next)-g) dot v_next.

By(8), ||v_next||<=h and h<1/12, it follows that

    E_next-E<=-(1/2-3h)||g||_2^2
               <=-||g||_2^2/4.                    (10)

This pays the actual nonlinear force/transport defect on every such
step, uniformly over the growing position absorber. It is a proved
inequality, not a proposed sign target or a modified actual iteration.

## 6. Summation proves entire-tail convergence, with a precise gap left

Every actual positive-kernel column output has fixed positive ratio
bounds, so x_n and the bare inputs z_n are in fixed compact sets
after a finite prefix. W is continuous and the kinetic term is
nonnegative, hence E_n has a finite lower bound there. Summing(10)
proves sum||g_n||_2^2<infinity and g_n->0. Equation(6) gives
grad V(z_n)=d_n->0.

The physical V is strictly convex on E, because every actual row
probability has positive variance in nonconstant directions. It is
also coercive: if kappa=min_(i!=j)K_ij/K_ii>0, a minimum coordinate
i and maximum j give V(z)>=log kappa+osc z, which tends to infinity
on E. Thus V has a unique minimizer zstar, with grad V(zstar)=0.
Compactness and d_n->0 force the entire z_n->zstar, and x_n=z_n-g_n
then tends to zstar. The usual homogeneous continuous actual output
formula restores the SAME K, original auxiliary start and both
uniform ORIGINAL margins at their common total.

Equivalently, any nonconvergent history under these hypotheses must
have Euclidean log velocities greater than h arbitrarily late.
For a mean-zero vector ||v||_2<=sqrt3*osc(v)<2osc(v), so recurrent
oscillation jumps greater than h/2 are necessary as well.

The outstanding global problem is now explicit: prove eventual
small velocities, or pay the remaining large-velocity coupled corner
and sector transitions. No such entry or full scattering decomposition
has been proved here. The isolated-wall loss and the new posterior
bound do not yet supply that missing implication. No numerical,
interval, symbolic, solver, formal-code or trajectory execution is used.
