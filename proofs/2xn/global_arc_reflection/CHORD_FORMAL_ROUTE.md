# A finite-algebra route to the general chord-energy theorem

Agent3, 2026-11-16 UTC. Complete mathematical and API route before
specialized implementation of the eight-section
[chord-energy proof](CHORD_ENERGY_GLOBAL_CONVERGENCE.md). The original
`09753026` implicit-work paper, its frozen `44ffc1e4` Lean closure,
and all earlier balanced/aligned sources remain unchanged. This route
uses the NEW projected-chord potential and NEW squared-chord kinetic
together. It does not assert descent of the old implicit arc energy.

## 1. Reuse the actual physical construction and its valid domain

Use `GlobalArc.Model` P and actual positive `RowParameters` R from the
frozen source. All finite probability masses are positive; beta lies
in `[0,1]` and both endpoints are attained. The finite-extrema theorem
`positive_endpoint_model_exists` supplies these data for every positive
nonconstant physical kernel, with no support-count, balance, symmetry
or contrast restriction. Constant ratios are treated separately by the
already proved constant scalar-map identity.

The frozen objects are the actual arc isomorphism `P.arcIso`, reflection
`P.reflection`, diagonal `P.arcDiagonal R`, positive actual derivative
`P.arcSlope R`, open order-convex range `P.implicitInterval R`, actual
inverse `P.implicitInverse R`, and derived fixed point `P.implicitStar R`.
The inverse is used only on that range J. Its positive derivative,
restoring signs and continuous inverse at every point of J are proved,
not supplied as new dynamical assumptions.

Write `w(q)=P.arcIso.symm q`, and consistently distinguish arc states
q from endpoint-coordinate states w in every probability formula.
Define the kernel

`K(q,r)=P.correlation (w(q)) (w(r))`.

The old sources already prove positivity, upper bound one, symmetry
from covariance, and order toward either base point. They also prove
`a=-deriv(reflection q) r>0`, `a<=K(E(q,r),r)`, finite reflection
attenuation, and the GLOBAL diagonal correlation bound

`P.arcSlope R u * K(u,P.arcDiagonal R u) <= kappa0 < 1`,

where `kappa0=R.correlationRate=(AD-BC)/(AD+BC)` is derived from the
SAME row parameters. This last global inequality is the already
compiled `arcSlope_correlation_bound`; it has NO between-inputs
premise. Only the older product-with-lag corollary has that premise.
The coarser kappa0 suffices for every strict chord estimate below.

## 2. Prove TP2 by one positive Hankel Gram, without Cauchy--Binet

Take endpoint coordinates w1<=w2 and v1<=v2 and set
`X_i=exp(w_i)>0`, `Y_i=exp(v_i)>0`. At a support beta value t put
`d_X(t)=1+(X-1)t>0`; this includes t=0 and t=1. Give the SAME
support the unnormalized positive weight

`z_j=c_j/[d_X1(beta_j)d_X2(beta_j)d_Y1(beta_j)d_Y2(beta_j)]`.

Let `m_n=sum z_j beta_j^n` and H be its three-by-three Hankel Gram,
with H_ab=m_(a+b), for a,b=0,1,2. The frozen `GramMoments` proves
`det H = hankel(m) >= 0` for these arbitrary real nodes and positive
weights; no probability normalization of z is imposed.

Define the three-by-three coefficient matrix

`A(X1,X2) = [[1,X1+X2-2,(X1-1)(X2-1)],`
`             [0,X1,X1(X2-1)],`
`             [0,X2,X2(X1-1)]]`.

Its rows give the coefficients, in basis `(1,t,t^2)`, of
`d_X1*d_X2`, `X1*t*d_X2`, `X2*t*d_X1`. Thus the raw cross-moment
matrix with row functions `(1,P(w1),P(w2))` and column functions
`(1,P(v1),P(v2))` is EXACTLY

`M = A(X1,X2) * H * transpose(A(Y1,Y2))`.

This is checked entry by entry using the displayed four common positive
denominators and finite summation. Its top-left entry equals the
ORIGINAL mass sum one. The determinant after the mean subtractions is
therefore the two-by-two covariance determinant. Ring expansion gives

`det A(X1,X2)=X1*X2*(X1-X2)`.

Both coefficient determinants are nonpositive, so `det M>=0` by
`det H>=0`. Dividing each covariance row and column by its own positive
actual speed proves TP2 of K. Equality of parameter pairs, repeated
support values and exactly two classes are included. No strict TP2 or
external determinant theorem is needed beyond finite matrix algebra.

## 3. Define the actual curve coordinate by coordinate

For each column j define the actual centered log coordinate

`X_j(q)=log L_j(exp(w(q))-1)`
`       -sum_h c_h log L_h(exp(w(q))-1)`.

All logarithms have the actual positive affine denominators. Finite
sum differentiation and the inverse arc derivative give

`X_j'(q)=T_j(q)=(P_j(w(q))-p(w(q)))/speed(w(q))`.

The weighted finite dot product gives exactly
`sum c_j T_j(q)T_j(r)=K(q,r)` and `sum c_j T_j(q)^2=1`.
No abstract vector integration or Hilbert-space completion is needed.

Define the finite projection and half squared chord

`Proj(a,b;t)=sum_j c_j (X_j(b)-X_j(a))*T_j(t)`,
`B(q,r)=sum_j c_j (X_j(q)-X_j(r))^2/2`.

Finite derivative identities and FTC give

`Proj(a,b;t)=integral_a^b K(z,t) dz`,
`partial_1 B(q,r)=Proj(r,q;q)`,
`partial_2 B(q,r)=-Proj(r,q;r)`.

Chord positivity can be proved without a new norm API. Every summand
in B is nonnegative and has positive weight. Moreover
`X_one(q)-X_zero(q)=w(q)` at the attained endpoint columns. If B=0,
both endpoint coordinate differences vanish, so w(q)=w(r) and q=r.
Thus B>=0 and its only zero is q=r. Likewise Proj(a,b;t) has the
strict sign of b-a because its derivative in the second endpoint b is the
strictly positive actual kernel. These statements include tied ratio
classes and arbitrary finite positive masses.

## 4. The new force and potential must change together with B

On the actual open interval J define

`gX(s)=Proj(s,P.implicitInverse R s;s)`,
`VX(q)=integral_(implicitStar)^q gX`,
`EX(q,r)=VX(q)+B(q,r)`.

The actual inverse is continuous on J, so gX is continuous there and
FTC gives VX'=gX on J. The restoring inverse signs plus strict
projection signs give gX<0 below the fixed point, gX>0 above and
gX=0 there. MVT on the two sides proves VX>=0, with only that zero.
No convexity of VX and no derivative bound for D alone is assumed.

At an actual output s=D(U), the force is exactly `Proj(s,U;s)`.
For fixed current q and positive speed v, use r=q-v,
U=E(q,r), s=D(U), and

`F(v)=EX(s,q)-EX(q,r)`.

The old actual derivative and new finite chord derivatives telescope:

`F'(v)=D'(U)*a*Proj(q,U;s)-Proj(r,q;r)`.

This is a literal finite derivative identity. Replacing only B or only
the force would destroy the identity and is not permitted.

## 5. Global nonturn work from TP2 and the compiled coupling

Suppose v>=0 and s>=q. The actual reflection gives
`r<=q<=U` and `U-q<=q-r`; also r<=s. For z in[q,U], TP2 gives

`K(U,r)*K(z,s)<=K(U,s)*K(z,r)`.

Use `a<=K(U,r)` and the GLOBAL actual bound `D'(U)K(U,s)<=kappa0`
to obtain

`D'(U)*a*K(z,s)<=kappa0*K(z,r)`.

All factors and divided quantities are strictly positive. Notice that
s can lie on either side of U; no older between-inputs hypothesis is
inserted. Integrating and using the actual one-variable correlation
order gives

`D'(U)*a*Proj(q,U;s)<=kappa0*Proj(q,U;r)`,
`Proj(q,U;r)<= (U-q)K(q,r)`
`             <=(q-r)K(q,r)<=Proj(r,q;r)`.

Consequently

`F'(v)<=-(1-kappa0)*Proj(r,q;r)<0`

for positive v and s>=q. The final strict sign is from K>0, not
strict TP2 or a rich-support premise. All integrals here can also be
proved as derivative comparisons of the finite Proj functions, using
the real MVT on the same closed intervals.

## 6. Rest, turns, both nonturn cases and both orientations

For r=q, U=q, s=D(q), compare on the interval between q and s.
For q<s, inverse monotonicity gives `Dinv(t)<=q` for t∈[q,s],
strict at interior t<s. Therefore

`gX(t)<=Proj(t,q;t)=-partial_t B(t,q)`.

Integrating proves `VX(s)-VX(q)<=-B(s,q)`, strictly if s!=q.
For s<q reverse the integration interval and the inverse inequality.
Thus from-rest work is strictly negative off the fixed point.

For v>0 and a turn s<=q, actual U>q. On[s,q] the inverse is
at least U>q, giving `gX(t)>=Proj(t,q;t)`. Integrating pays
the full outgoing B, leaving work at most `-B(q,r)<0`.
Output equality s=q has the same exact incoming-chord loss.

If instead s>q and q<=star, the whole speed path from0 to v
is nonturn: s(t)>=D(q)>=q. Apply the negative derivative to
the nonpositive from-rest value. If q>star, continuity and strict
output-speed monotonicity supply a finite threshold0<v0<v with
s(v0)=q. At that threshold work is `-B(q,q-v0)<0`; integrate the
same negative derivative from v0 to v. The only speed intervals
used keep the lag between the given actual r and q, hence within J.

For negative velocities reverse the ARC coordinate, without changing
the physical model: `Xrev(q)=X(-q)`, `Trev(q)=-T(-q)`,
`Drev(q)=-D(-q)`, `Erev(q,r)=-E(-q,-r)`. Its kernel is
`K(-q,-r)`; reversing both row and column orders preserves TP2.
Its force and potential are `-gX(-q)` and `VX(-q)`, and its
weighted chords are unchanged. The same generic curve/work proof
therefore handles the second orientation without assuming reciprocal
symmetry or row-dual invariance of a single map.

This proves actual strict EX descent for EVERY nonfixed pair in J^2.
The old implicit quadratic-arc energy and its inward obstruction are
untouched and do not enter this argument.

## 7. Compact convergence uses the correct topological domain

The existing generic `BalancedForce.compact_descent_converges` requires
global continuity on its ambient space. Do NOT instantiate it on R^2
while pretending the arbitrary total inverse is continuous outside J.
Use instead the ambient space `J × J`, with its subtype topology.
EX is continuous on this whole space because VX is differentiable
on the open interval J. The actual pair map has codomain J×J:
its first coordinate is D(E(q,r)) in J, and the second is the old q
already in J. Both coordinate functions are continuous there.

For an elementary physical compact absorber, start with the closed
positive row interval I=[rho/high,rho/low]. The actual scalar formula
and attained endpoints prove every output strictly inside its open
version. The continuous raw map on the compact positive square I^2
therefore has compact image contained in that open interval. Its
chart/arc image J0 is compact and lies inside J. Every actual scalar
history enters J0 after a finite fixed prefix. J0^2 is a compact
subset of the subtype space J×J; no global extension of gX or VX
across the endpoints of J is required.

Apply the existing compact descent theorem with this actual tail,
continuous EX, actual map, nonnegative energy and strict descent off
the single fixed pair. This yields convergence of the WHOLE pair
history, including aperiodic histories. No period bound, new query,
asymptotic regularity or cumulative work premise is used.

## 8. Finish at the SAME original positive matrix and targets

The physical fixed scalar can be derived directly from the existing
fixed endpoint state wstar. Set m=P.meanW(wstar) and
`xstar=rho/(low+width*m)>0`. The exact row-chart identity gives
`physicalW(xstar)=response(m)=wstar`, hence its arc is the derived
fixed point. The existing literal physical inverse is continuous at
this positive state; arc convergence therefore gives raw scalar
convergence to xstar, with no computed fixed point assumed.

For arbitrary positive K,r,c,v, use the finite-extrema model unless
all row ratios coincide. Use normalized c and rho=r0/r1 only inside
the scalar proof, with literal equality to the original ratio classes.
The old `original_scalar_spec` supplies the deterministic SAME history.
Its newly proved limit, with no universal convergence premise, feeds
the existing `original_converges_of_actual_scalar_limit`. This retains
K and the arbitrary original auxiliary start v and gives positive
row/column factors and BOTH original marginals under equal totals.
The constant-ratio branch uses the literal constant scalar recurrence;
it includes one column. The independent at-most-two-column theorem
is not obtained by transposing the algorithm.

Final proof/source/hash gates and independent whole-closure cold rebuilds
are required before a machine-checked full-two-row claim or any README
change. General three-row convergence is not implied. All previous
closed sources and running-process records remain unchanged.
