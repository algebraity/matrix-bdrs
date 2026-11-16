# Inverse-free output energy and vanishing-forcing convergence

Agent2 and Agent3, 2026-11-16 UTC. Complete before-use extension of
[the accepted forced-energy proof](PROOF.md). Agent2 supplied the
inverse-free primitive and physical scope; Agent3 supplied the sharper
energy contraction in Section 3, independently checked below. All old
frozen proof and source files remain unchanged. The actual forcing is
not asserted to vanish for every orbit.

## 1. Physical diagonal bounds, including constant ratios

For the SAME finite positive two-row physical map, define
`sigma(t)=log F(exp(t),exp(t))`, `mu=sigma'`, and let t_star be its
unique fixed point. We need only

\[
 0\le\mu(t)\le b<1,\qquad 0<b,\quad\sigma(t_{star})=t_{star}.
 \tag{1}
\]

No strict lower bound on mu and no inverse sigma are required.
Existing actual diagonal lemmas can supply (1). A completely explicit
conservative global choice is also available. Normalize c to total
one, put `r=k_min/k_max` in (0,1], and take `b=1-r/2`.
For every x>0 and all j,l,

\[
 P_j(1-P_j)\ge r P_j(1-P_l),\qquad
 P_j=k_jx/(1+k_jx).
\]

Indeed the ratio of the two nonzero sides before r is
`(1+k_l x)/(1+k_j x)>=k_min/k_max`. Averaging with weights c_j*c_l
gives `p'>=r*p*(1-p)` and hence `mu<=1-r<=b`. Finite variance gives
mu>=0. Thus (1) holds globally, including the all-equal-ratio case.
Using an already formal stronger global slope bound is equally valid.

Put `f(t)=t-sigma(t)` and `m=(1-b)/b>0`. Then f has its only zero at
t_star and

\[
 |f(t)|\ge(1-b)|t-t_{star}|.
 \tag{2}
\]

This follows by integrating `f'=1-mu>=1-b`, or by the corresponding
mean-value inequality. Constant ratios have mu=0 and are included.

## 2. A primitive requiring no inverse or change of variables

Define for all real t

\[
 V(t)=\int_{t_{star}}^t\mu(r)f(r)\,dr.
 \tag{3}
\]

The physical functions are smooth, so V'=mu*f. Its sign and the
orientation of the integral give V>=0. For strictly increasing sigma
this is exactly the inverse-coordinate potential already used in
the accepted proof; definition (3) continues to work when sigma is
constant or has a zero derivative.

The function `f-m*sigma=t-(1+m)*sigma` is nondecreasing, because its
derivative is `1-mu/b>=0`. For a fixed endpoint s consider

\[
 H_s(r)=V(r)-f(s)\sigma(r)
             -\frac m2[\sigma(r)-\sigma(s)]^2.
\]

Its derivative is

\[
 H_s'(r)=\mu(r)\{[f(r)-m\sigma(r)]-[f(s)-m\sigma(s)]\}.
\]

This is nonpositive for r<=s and nonnegative for r>=s. Therefore
H_s has its global minimum at s. Rearranging gives the exact
pullback strong-convexity inequality

\[
 V(s)-V(t)\le f(s)[\sigma(s)-\sigma(t)]
              -\frac m2[\sigma(s)-\sigma(t)]^2.
 \tag{4}
\]

In particular take t=t_star and complete the square. Since
`sigma(t_star)=t_star` and V(t_star)=0,

\[
 2m V(s)\le f(s)^2.
 \tag{5}
\]

Neither (4) nor (5) divides by mu or asserts coercivity of V in t.
V can vanish identically in the constant-ratio case; (2) will supply
the missing control of the actual state.

## 3. Exact forced energy has a strict scalar contraction

For an actual log history t_n define

\[
 y_n=\sigma(t_n),\quad v_n=y_n-y_{n-1},\quad
 \delta_n=t_{n+1}-2\sigma(t_n)+\sigma(t_{n-1}),\quad
 E_n=V(t_n)+v_n^2/2.
 \tag{6}
\]

By definition, writing `a_n=v_(n+1)-v_n`,

\[
 f(t_{n+1})=\delta_n-a_n.
 \tag{7}
\]

Applying (4) to consecutive actual states and expanding the kinetic
difference proves the same accounting inequality as before:

\[
 E_{n+1}-E_n\le\delta_n v_{n+1}
                 -a_n^2/2-mv_{n+1}^2/2.
 \tag{8}
\]

Young's inequality gives

\[
 E_n-E_{n+1}\ge a_n^2/2+mv_{n+1}^2/4-\delta_n^2/m.
 \tag{9}
\]

Equations (5) and (7) give
`m V(t_(n+1))<=a_n^2+delta_n^2`. Therefore

\[
 a_n^2/2+mv_{n+1}^2/4\ge(m/2)E_{n+1}-\delta_n^2/2.
\]

Substituting into (9), then dividing by `1+m/2>0`, proves

\[
 \boxed{E_{n+1}\le qE_n+\delta_n^2/m,
       \qquad q=2/(2+m)\in(0,1).}
 \tag{10}
\]

The input coefficient is exactly 1/m after division. This is stronger
than a merely summable-error estimate and uses no inverse diagonal.

If delta_n tends to zero, (10) implies E_n tends to zero. For a direct
proof, choose a tail where `delta_n^2/m<=(1-q)epsilon/2`, iterate (10),
and use `q^k E_N ->0`; the tail limsup is at most epsilon/2. Since
E>=0 and epsilon is arbitrary, E->0. It follows that v_n->0 and
a_n->0. Equation (7) gives f(t_(n+1))->0, and (2) gives

\[
 t_n\longrightarrow t_{star}.
 \tag{11}
\]

This argument includes constant ratios. It does not infer a positive
lower mu from nonnegative variance.

## 4. Actual clients, normalization and the unresolved hypothesis

The diagonal in (1) must be bound to the SAME literal physical F;
the existing two-column diagonal representation or the direct finite
calculation above supplies its global derivative bound. The actual
delta in (6) is exactly the OUTPUT-comparison defect, not an arbitrary
forcing imported without an identity. The accepted proof identifies
its exponential with the ratio of the two physical row moment
products. A frozen input-comparison error cannot be substituted for
this output defect without the additional curvature term.

The first desired complete client is:

    for the given positive original two-row input and start,
    its actual output defects tending to zero imply actual matrix
    convergence to positive scaling factors with BOTH equal-total
    prescribed marginals.

Use the deterministic actual Q/scalar history and the already formal
single-history limit transfer in OriginalOneSided. This discharges
the scalar limit for the same original seed, with no universal hscalar
premise. Square-summable output defects imply the stated vanishing
condition and remain a sufficient client. The actual output bound
`|delta_n|<=(t_n-t_(n-1))^2/4` also makes vanishing scalar velocities
sufficient once its finite physical bound is formally joined. The
quantitative eventual-small-output-coordinate-velocity theorem still
needs its separate positive lower mu bound on the absorbing interval.

None of these statements proves that delta tends to zero for every
actual orbit. In particular (10) alone permits persistent forcing.
Control of recurrent-crossing information differences remains the
global mathematical gap. No new global convergence result, periodic
feasible point, index cut, numerical calculation or query edit is
asserted by this implementation route.

## 5. A quantitative local energy sublevel for the actual map

Now assume nonconstant physical ratios and restrict to the absorbing
interval I=[L,U]. In addition to a valid upper b<1, take a valid
positive lower bound `l<=mu` on I, with l<1. The explicit rational
bounds in the accepted proof provide both. All arguments in Sections
2-3 only use segments between the actual states and t_star, so they
also hold with an upper b proved just on I. The actual map sends
positive scalar outputs into I; initial current and previous states
in I therefore remain there.

Let

\[
 C_\delta=1/(4l^2),\quad q=2/(2+m),\quad
 E_{crit}=\frac{m(1-q)}{8C_\delta^2}>0,\qquad
 q'=(1+q)/2<1.
 \tag{12}
\]

The actual output-gap bound and the lower slope imply
`|delta_n|<=C_delta*v_n^2`. Since `v_n^2<=2E_n`, equation (10)
improves to

\[
 E_{n+1}\le qE_n+(4C_\delta^2/m)E_n^2.
 \tag{13}
\]

If E_n<=Ecrit, the quadratic term is at most `(1-q)E_n/2`.
Consequently `E_(n+1)<=q' E_n<=Ecrit`, and induction gives geometric
energy decay for every pair in this sublevel. In particular the
sublevel is forward invariant inside I squared. Equations (7) and
(2) give geometric scalar convergence as well. The output comparison
must first be proved for the same physical map; it is not replaced
by an arbitrary forcing-size assumption in this client.

To bound a square by this sublevel put

\[
 M=1/l-1,\qquad A=b^2(M/2+2)>0.
 \tag{14}
\]

The lower derivative bound makes `f-M*sigma` nonincreasing on I.
The same derivative argument as Section2, now with the inequality
reversed at the fixed point, gives

\[
 0\le V(t)\le\frac M2[\sigma(t)-t_{star}]^2
                    \quad(t\in I).
 \tag{15}
\]

Explicitly the derivative of
`V(t)-M*(sigma(t)-t_star)^2/2` is nonpositive above t_star and
nonnegative below it, so this function is at most its value zero
at t_star. If both `|t-t_star|<=d` and `|u-t_star|<=d`, with the
whole square in I squared, the upper Lipschitz bound on sigma gives

\[
 E(t,u)\le b^2(M/2+2)d^2=A d^2.
 \tag{16}
\]

Thus any contained closed square with `A d^2<=Ecrit` is a genuine
local attracting square for the SAME actual scalar map. The square
itself need not be forward invariant: its containing energy sublevel
is invariant and proves convergence. This is exactly the local
premise required by the finite excursion and crossing-return cover
criteria. It assumes no global convergence or universal vanishing
forcing.

## 6. Positive rational square radius and an integer horizon

For rational positive data, let
`x_-=rho/k_max`, `x_+=rho/k_min`, and compute the SAME exact diagonal
T(x)=F(x,x). Nonconstant ratios and positive weights give

\[
 z_-=T(x_-)/x_->1,\qquad z_+=x_+/T(x_+)>1.
 \tag{17}
\]

These are rational. Diagonal monotonicity and the fixed point imply
`sigma(L)<=t_star<=sigma(U)`. Therefore

\[
 t_{star}-L\ge\log z_-,\qquad U-t_{star}\ge\log z_+.
\]

For z>=1, `log z>=1-1/z`, by integrating 1/r on [1,z]. Define the
positive rational margin and radius

\[
 d_I=\tfrac12\min\{1-1/z_-,1-1/z_+\},\qquad
 d=\min\{d_I,1,E_{crit}/(2A)\}>0.
 \tag{18}
\]

The CLOSED square around the exact t_star of radius d is contained
strictly in I squared. Also d<=1 and d<=Ecrit/(2A) give
`A d^2<=A d<=Ecrit/2`. It is consequently attracting by Sections
5, with a strict energy margin. No approximation of t_star is
needed to compute the rational radius; describing or checking a
concrete terminal square still needs the exact fixed point or a
certified enclosure of it.

For the constant-ratio case the actual scalar map is constant and
all starts already converge. No division by a zero interval width
or a zero lower mu is made.

Finally `U-L=log(k_max/k_min)<=k_max/k_min-1`. Taking

\[
 N=\left\lceil\frac{k_{max}/k_{min}-1}{(1-b)d}\right\rceil,
 \quad B=2N+6,\qquad R=2B+2
 \tag{19}
\]

therefore gives an entirely rational/integer computable conservative
horizon for the accepted uniform-excursion and finite-return criteria.
It supplies their local-square premise without an unquantified appeal
to local stability. The numbers may be extremely large. No successful
acyclic cover, bound on arbitrary least periods, finite total signed
injection or universal two-row convergence follows just from (18)-(19).

The new local-square client additionally requires the same-physical
OUTPUT gap proof and lower/upper derivative bounds. Its specialized
Lean binding and finite implementation calibration are separate; the
original frozen 518c02b4 proof is unchanged.
