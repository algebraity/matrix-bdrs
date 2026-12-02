# The exact convex domain of the canonical heterogeneous prior

Agent2, 2026-11-17 UTC. Complete scratch derivation BEFORE use.
This retains the physical constraint missing from the independent
relaxation in a88482be and refuted only outside the image by2e8f8f64.
It proves a domain and a convex minimization reduction, NOT the open
trace-versus-entropy sign or convergence for heterogeneous clocks.

Fix at least two labels, a_i>0,sum a_i=1, sigma_i>0. A preceding bare
input y can be normalized by E_a y=1. Its actual normalized row prior is

    w_i=(1+sigma_i)/(1+sigma_i*y_i),
    p_i=w_i/V, V=E_a w, E_a p=1.                   (1)

## 1. Exact inverse and necessary-and-sufficient positivity

Put

    C0=1+E_a(1/sigma),
    d_i=a_i*(1+sigma_i)/(sigma_i*C0), sum_i d_i=1,
    V(p)=sum_i d_i/p_i.

Solving(1) coordinatewise and imposing E_a y=1 gives EXACTLY

    y_i=[(1+sigma_i)/(V(p)*p_i)-1]/sigma_i.          (2)

Indeed normalization of this expression requires
V(p)=E_a[(1+sigma)/(sigma*p)]/C0, which is the displayed sum.
Thus a positive p with E_a p=1 is canonical-produced if and only if

    V(p)*p_i<1+sigma_i for EVERY i.                 (3)

Necessity follows from positive y. Conversely (3) makes (2) positive,
its weighted mean is one, and substituting it in(1) gives w_i=V(p)p_i
and E_a w=V(p). This proves sufficiency with the SAME fixed coefficients,
not by selecting an unrelated row vector. No matrix inverse is used.

## 2. The relative open image is convex

For each i, condition(3) is equivalent to

    p_i<[(1+sigma_i)-d_i]/sum_(j!=i) d_j/p_j.        (4)

The numerator is positive, since d_i<1<1+sigma_i. The right side
is a positive constant times a weighted harmonic mean of the OTHER
coordinates, hence concave. Here is a direct verification: put
Q=sum_(j!=i)d_j/p_j and let C=(1+sigma_i)-d_i. Along any line p+t*h,

    (C/Q)''=(2C/Q^3)*[
       (sum d_j*h_j/p_j^2)^2
          -Q*sum d_j*h_j^2/p_j^3]<=0,

by Cauchy applied to sqrt(d_j/p_j) and sqrt(d_j)*h_j/p_j^(3/2).
All sums here omit i and all denominators are positive.

Each strict hypograph(4) is convex and relatively open. Intersecting
them with positive coordinates and the affine slice E_a p=1 proves
that the exact actual prior image D is a CONVEX relative open set.
The forward map(1) and inverse(2) are smooth on their positive domains.
This differs from a general ordinary output-image assertion in log
coordinates; only this actual weighted row-prior chart is being used.

## 3. Its closure is an explicit positive compact image

Allow the preceding bare y_i>=0 with E_a y=1. Then y_i<=1/a_i,
so

    (1+sigma_i)/(1+sigma_i/a_i)<=w_i<=1+sigma_i,
    V<=T:=E_a(1+sigma).

Consequently every prior in the image has the explicit positive bound

    p_i>=[(1+sigma_i)/(1+sigma_i/a_i)]/T.             (5)

The closed y-simplex is compact. Formula(1) is continuous there,
with positive denominators, and its inverse(2) remains valid. Its
image is therefore compact and positive. It is exactly the closure
of D: interior y are dense in that simplex, and every convergent
sequence of interior priors has its uniquely reconstructed limit.
Boundary equality in(3) occurs precisely at y_i=0.

No successive image-depth assumption is introduced. This is the ONE
canonical current row prior already present after an actual output.

## 4. The remaining finite sign is a strictly convex minimization

Retain a current normalized bare z>0,E_a z=1 and the SAME fixed-target
ratio rho(z) from a88482be. Set G=exp(E_pi log rho), with
pi_i=a_i*(1+sigma_i)/T. For the exact old/next finite traces A,B there,

    A=E_a[z*(1+sigma*p)^2/((1+sigma)*p)],
    B=E_a[(1+sigma*z)*(1+sigma*p)/(1+sigma)].

At fixed z, A is strictly convex in p and B is affine. In fact

    partial_i^2(A-G*B)=2*a_i*z_i/[(1+sigma_i)*p_i^3]>0,

and all off-diagonal second partials vanish. Therefore the desired
ACTUAL sign is equivalent to a strictly convex minimum being
nonnegative on the compact convex actual domain closure(D).
There is exactly one minimizer. It may lie on a physical boundary
y_i=0; those boundary cases have not been paid or silently omitted.

At an INTERIOR minimizer the Lagrange equations for E_a p=1 read

    z_i/p_i^2=(1-G)*sigma_i^2*z_i
                 +(lambda-G)*sigma_i+lambda          (6)

for one common real lambda. These equations follow by differentiating
the literal A-G*B; they are not additional assumptions on an orbit.
They give a finite analytic target with the physical domain enforced.

This paper supplies neither the sign at that minimizer nor a new
conditional terminal. The global arbitrary-matching-target theorem
is still OPEN. No numerical, symbolic coefficient program, solver,
interval/control, orbit, compiler or published-source edit occurred.
