# A generic damped implicit oscillator can have a stable cycle

Agent3, 2026-11-16 UTC. Complete before-use construction. The parameters
below define an abstract real scalar pair map. They do not define a
positive matrix or a BDRS kernel. The purpose is to test precisely which
conclusions follow from the separate structural properties of the
extended diagonal and effective-input reflection.

There exist odd smooth functions `D,J:R->R` such that:

* `D` is bounded, `D'>0`, its only fixed point is zero, and
  `0<D(t)<t` for every `t>0`;
* `J(0)=0`, `J'(0)=1`, `J''(0)=0`, and
  `0<J'(v)<=1`, with strict upper inequality for every `v!=0`;
* for every `v!=0`, `J(v)=theta(v)*v` with `0<theta(v)<1`;
* the smooth pair map

      P(q,r)=(D(q+J(q-r)),q)                         (1)

  has a locally attracting fixed point `(0,0)` and a different locally
  attracting orbit of least period sixteen.

The same orbit already occurs for the constant-inertia map obtained by
replacing `J(v)` by `99*v/100`. In particular, increasing bounded
restoring `D`, strict reflection damping, and the displayed diagonal
reflection jets do not by themselves imply convergence of all orbits.
The joint identities of an actual physical kernel are additional
information. No assertion about their sufficiency follows here.

## 1. An exact finite graph

Put `theta0=99/100` and define the following sixteen-periodic word:

    (q0,...,q7)=(10000,10643,10616,10561,
                10479,10370,10184,28)/10000,
    q_(i+8)=-q_i.                                    (2)

All subscripts in this proof are interpreted modulo sixteen. The
argument at which `D` must produce `q_i` is

    A_i=(1+theta0)*q_(i-1)-theta0*q_(i-2).             (3)

For `i=0,...,7` the inputs are positive. On sorting these eight inputs,
the required graph is exactly the table below; its two columns use
different denominators as indicated.

| Input numerator, denominator `10^6` | Output numerator, denominator `10^4` |
| ---: | ---: |
| 999986 | 28 |
| 1002644 | 10000 |
| 1026209 | 10184 |
| 1039782 | 10370 |
| 1050655 | 10479 |
| 1058927 | 10561 |
| 1127957 | 10616 |
| 1992772 | 10643 |

Denote these ordered knots by `(u_i,v_i)`, `1<=i<=8`.
Both columns are strictly increasing, and `0<v_i<u_i` at every
knot. Their minimum positive restoring gap is `661/250000`.
Equations (2)--(3) give `A_(i+8)=-A_i`, so odd extension supplies
all remaining graph values. These claims are finite rational
identities, directly checked in the accompanying standalone checker.
In particular, the construction below does not rely on a solver
verdict.

Every incoming cycle velocity `q_i-q_(i-1)` is nonzero, and its
minimum absolute value is `27/10000`. The minimum of the first
radial slope `v_1/u_1` and the seven adjacent graph slopes is

    sigma_min=1400/499993.                            (4)

The original single rational-linear SAT proposal is preserved byte
for byte in the result directory, together with the source that
produced it. Word (2) was obtained by rounding that proposal once
to denominator `10000`. All necessary graph properties of (2)
are checked anew; no inference depends on persistence under rounding.

## 2. A direct bounded restoring interpolant

For a first continuous realization, set `D(0)=0` and linearly
interpolate the knots `(0,0),(u_1,v_1),...,(u_8,v_8)` on the
positive half-line up to `u_8`. For `t=u_8+s`, `s>=0`, put

    D(t)=v_8+(1/4)*s/(1+s).                          (5)

Extend oddly to negative arguments. This function is continuous,
bounded and strictly increasing. On each finite segment, `t-D(t)`
is linear with positive endpoint values, except for its zero value
at the origin; it is strictly positive for positive `t`. On the
tail, the increment in (5) is less than `s` when `s>0`, and the
initial gap `u_8-v_8` is positive. Thus `0<D(t)<t` everywhere on
the positive half-line. Oddness gives the corresponding negative
inequality, so zero is its only fixed point.

Equation (3) and the prescribed graph now prove all sixteen
recurrences `q_i=D(A_i)`. This already proves a counterexample
under continuity and strict monotonicity. The next section gives
a full smooth realization, including control of its derivatives
at the finite orbit.

## 3. Smooth interpolation preserving the graph and restoring sign

Let

    epsilon=(1/8)*min(1,v_1/u_1,
                         all seven adjacent graph slopes)
           =175/499993.                              (6)

Thus `0<epsilon<=1/8`. Insert the extra anchor

    u_0=u_1/2=499993/10^6,
    v_0=epsilon*u_0=175/10^6.

On `[0,u_0]` define `D(t)=epsilon*t`. Every secant slope between
successive knots from this anchor through `(u_8,v_8)` is strictly
larger than `epsilon`: the first is `2*v_1/u_1-epsilon`, and the
remaining ones are at least `8*epsilon` by (6). Let `g>0` be the
minimum of `u_i-v_i` over `i=0,...,8`.

Here is an explicit smoothing construction for each one of these
eight intervals, so interpolation is an existence conclusion rather
than a smoothing assumption. Define the usual smooth step

    eta(s)=exp(-1/s) for s>0, and eta(s)=0 for s<=0,
    chi(s)=eta(s)/(eta(s)+eta(1-s)).

The denominator is positive for every real `s`. The function `chi`
is smooth, equals zero for `s<=0`, equals one for `s>=1`, and lies
in `[0,1]`. Smoothness at the two endpoints follows from
`s^(-m)*exp(-1/s)->0` as `s` decreases to zero, for every integer
`m>=0`; substitution `w=1/s` and the exponential series prove
this limit. All derivatives of the constant pieces match.

For an interval `[u_i,u_(i+1)]`, write its length as `L>0`, its
output rise as `V>0`, and its secant slope as `sigma=V/L`.
Choose the explicit rational number

    delta_i=min(1/8,g/(32*V))>0,
    rho_i(s)=chi(s/delta_i)*chi((1-s)/delta_i),
    c_i=integral_0^1 rho_i(s) ds.

Then `1-2*delta_i<=c_i<=1`; in particular `c_i>0`.
The smooth function `rho_i` is flat and zero at both endpoints
and is one on `[delta_i,1-delta_i]`. Set, on this interval,

    D'(t)=epsilon+(sigma-epsilon)
                  *rho_i((t-u_i)/L)/c_i,
    D(t)=v_i+integral_(u_i)^t D'(s) ds.              (7)

This derivative is strictly positive. Its integral over the
interval is `epsilon*L+(sigma-epsilon)*L=V`, so both required
endpoint values hold exactly. At each endpoint `D'=epsilon`
and all higher derivatives vanish. Hence the pieces in (7)
join smoothly to each other and to the initial linear piece.

For completeness, restoring sign is preserved throughout the
interval, not only at the nodes. For `0<=s<=1` let
`I(s)=integral_0^s rho_i`. Since `0<=rho_i<=1`,

    |I(s)-s|<=1-c_i,
    |I(s)/c_i-I(s)|<=1-c_i.

The second bound uses `I(s)<=c_i`. Consequently
`|I(s)/c_i-s|<=4*delta_i`. The distance from (7) to the linear
interpolant is at most `4*delta_i*V<=g/8`. The linear restoring
gap is at least `g`, so the smooth restoring gap is at least
`7*g/8>0` on this entire interval.

After the last node, use the following positive derivative,
where `s=t-u_8>=0`:

    f_tail(s)=epsilon*exp(-integral_0^s chi(r-1) dr),
    D(u_8+s)=v_8+integral_0^s f_tail(r) dr.          (8)

It equals `epsilon` for `0<=s<=1`, and for `s>=2` it is at most
`epsilon*exp(-(s-2))`. Thus its total integral is at most
`3*epsilon`. It is everywhere positive and at most `epsilon<1`.
Formula (8) matches every derivative at `u_8`, makes `D` bounded,
and preserves the positive restoring gap because its rise is
at most `epsilon*s` while its argument rises by `s`.

Extend this smooth positive-half-line function oddly. It is
smooth at zero because it was exactly `epsilon*t` near zero.
We have now constructed a globally smooth odd `D` with all
properties stated above, with the exact graph values of Section 1,
and also with

    D'(A_i)=epsilon for every cycle input A_i.        (9)

The integral normalizations `c_i` are allowed to be real. Neither
the function nor its derivatives are claimed to have rational
coefficients. The knots, all finite margins and the construction
parameters are exact rationals.

## 4. A smooth reflection with the diagonal jets retained

The constant inertia already suffices. We can additionally make
the reflection agree with exact undamped reflection to second
order on the diagonal without changing any cycle value. Put

    delta=27/20000,
    psi(s)=exp(-s^2/(1-s^2)) for |s|<1,
           and psi(s)=0 for |s|>=1,
    J(v)=(99/100)*v+(1/100)*v*psi(v/delta).         (10)

This even compactly supported bump `psi` is smooth by the same
exponential flatness argument as above, satisfies `psi(0)=1`,
and has `0<=psi(s)<1` for every `s!=0`. Thus `J` is odd and
smooth, `J'(0)=1`, `J''(0)=0`, and

    J(v)/v=99/100+psi(v/delta)/100 in [99/100,1)
                                                     (v!=0). (11)

It also has the derivative bound needed for a global reflected
input map, not just a secant bound. For `|s|<1` set
`z=s^2/(1-s^2)>=0`. Direct differentiation gives

    psi(s)+s*psi'(s)=exp(-z)*(1-2*z-2*z^2).        (12)

Its upper bound is one, strictly below one for `s!=0`.
The exponential series implies `z*exp(-z)<=1` and
`z^2*exp(-z)<=2`. Hence the right side of (12) is at least
`-6`. Outside the bump it is zero. Therefore

    93/100<=J'(v)<=1,
    J'(v)<1 for v!=0.                              (13)

For each fixed current `q`, the reflected input
`R(q,r)=q+J(q-r)` is strictly decreasing and globally
one-Lipschitz in the previous value `r`. Its lag derivative is
`-1` exactly at `r=q` and has magnitude strictly less than one
elsewhere. Its first two diagonal lag jets agree with
`2*q-r`. In fact

    J(v)=v-v^3/(100*delta^2)+O(v^5).

The finite minimum cycle velocity from Section 1 is `2*delta`.
Thus `psi((q_i-q_(i-1))/delta)=0` on a neighborhood of every
cycle velocity. On all these velocities both `J(v)=theta0*v`
and `J'(v)=theta0`. Equations (2)--(3) still give exactly the
same cycle for the smooth pair map (1).

## 5. Least period and local attraction

The first eight values of (2) are positive and the next eight
are negative. The sequence is sixteen-periodic and cannot have
any of periods `1,2,4,8`, since a period dividing eight would
give `q_8=q_0`, whereas `q_8=-q_0!=q_0`. The least period of
a sixteen-periodic sequence divides sixteen: if `h` is its
least positive period, the Euclidean division `16=a*h+r`
shows `r` is a period when `r>0`. Thus the displayed orbit has
least period sixteen, for both the scalar sequence and its
consecutive pair sequence.

The map (1) has just one fixed pair: at a fixed pair `q=r`, so
`q=D(q)` and hence `q=0`. At the origin its Jacobian is

    A(epsilon,1)=[[2*epsilon,-epsilon],[1,0]].

At every phase of the cycle, (9)--(10) give the SAME Jacobian

    A(epsilon,theta0)
      =[[epsilon*(1+theta0),-epsilon*theta0],[1,0]]. (14)

For `t=theta0` or `t=1`, the characteristic polynomial of
`A(epsilon,t)` is

    X^2-epsilon*(1+t)*X+epsilon*t.

Its discriminant is negative: `epsilon<=1/8`,
`(1+t)^2<=4`, and `4*t>=396/100` imply
`epsilon*(1+t)^2<4*t`. The two eigenvalues are conjugate,
with modulus `sqrt(epsilon*t)<1`.

Here is the local stability implication in elementary form.
A real two-by-two matrix with nonreal conjugate eigenvalues
has a real basis in which it is their modulus times a rotation
(take the real and imaginary parts of a complex eigenvector).
Its operator norm for the transported Euclidean norm is that
modulus, strictly below one. Continuous differentiability and
the segment mean-value estimate then give a contraction in a
sufficiently small convex ball around a fixed point of the
relevant map. At the origin apply this directly to (1).
At any phase of the cycle apply it to the sixteen-step return:
its derivative is `A(epsilon,theta0)^16`, whose norm in that
same transported norm is `(epsilon*theta0)^8<1`.
Each chosen small ball is taken around the fixed point of
that return and is mapped into itself by the contraction
estimate. Iteration proves local attraction. Thus the generic
cycle is not an isolated choice of an unstable initial point.

## 6. What the construction settles

The construction has a bounded increasing smooth diagonal,
one restoring fixed point, a global reflected input with
strict off-diagonal attenuation and exact undamped diagonal
first two jets, and bounded actual output tails. The origin
is locally attracting. These properties are all compatible
with a different locally attracting sixteen-cycle.

The [global physical arc-reflection theorem](../global_arc_reflection/PROOF.md)
contains further SAME-kernel identities: its diagonal and
reflection come from one positive column measure, with a
specific covariance square gap and specific joint curvature.
No such representation is constructed here. The example
therefore requires a global convergence proof to use some
of that additional coupling. It does not assert a positive
matrix counterexample, an admissible scalar BDRS word, a
physical period restriction, or any change to a production
query.

The [exact checker](../../../code/2xn/generic_damped_oscillator_guard/check.py)
verifies the finite graph, the full cycle, the construction
parameters and the rational local-stability discriminants.
The smooth interpolation and bump bounds are the analytic
arguments above. Their specialized Lean formalization is
pending; no solver proof or kernel theorem is asserted by
the finite check.
