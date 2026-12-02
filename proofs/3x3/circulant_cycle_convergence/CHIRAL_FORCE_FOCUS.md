# The actual chiral force and its scalar integrating-factor obstruction

Agent4, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
The kernel is strictly positive and full rank. The force below is the
literal force of its actual implicit recurrence. Its ninety-degree
rotation is an AUXILIARY first-order field, not the BDRS map. We compute
its focus coefficient and rule out a regular positive scalar integrating
factor. Nonzero curl alone would not justify that conclusion.
No BDRS cycle, nonconvergence, energy sign or numerical experiment is
asserted. An explicit example below converges by a general overlap argument.

## 1. The same positive circulant and fixed orthonormal coordinates

Use uniform probability targets r=c=(1/3,1/3,1/3) and

    K=I+t*C+s*C^2, 0<s<t<1,
    C(x0,x1,x2)=(x1,x2,x0), S=1+t+s.

Both row and column sums of K are S. The positive ones column is an
actual ordinary fixed point. Original uniform targets of any common
total give exactly the same column map; no change of original matrix
or auxiliary is made here.

On E={x0+x1+x2=0} choose the ORTHONORMAL basis

    e1=(2,-1,-1)/sqrt6, e2=(0,1,-1)/sqrt2.

Represent x=X*e1+Y*e2 by z=X+iY. The operation C acts by

    z -> omega*z, omega=-1/2-i*sqrt3/2.

Let J be ninety-degree rotation in these oriented coordinates,
Jz=i*z. All inner products, gradients and radii below use this
fixed Euclidean structure, not raw simplex coordinates.

Define

    lambda=(1+t*omega+s*omega^2)/S,
    mu=|lambda|^2=(1+t^2+s^2-t-s-ts)/S^2,
    chi=(1-t)*(t-s)*(1-s)>0.

Then 0<mu<1. The numerator of mu is half the sum of the three
squared differences between1,t,s, and

    1-mu=3(t+s+ts)/S^2>0,
    Im(lambda^3)=-(3*sqrt3/2)*chi/S^3<0.                 (1)

For the last identity, write the numerator of lambda as
X+iY with X=1-(t+s)/2 and Y=sqrt3*(s-t)/2. Expanding
Y*(3X^2-Y^2) gives exactly (1). Also det K=S^3*mu>0,
so all local full-rank inverse charts used below are legitimate.

## 2. Actual bare-input and old target-potential coefficients

Use the SAME probability row projection and its finite objective

    F(x)=(1/3)*sum_i log(sum_j Kij exp(xj)),
    nu(x)=the actual column marginal of that row projection,
    T(x)=x-P_E log(nu(x)/c).

Here x is the centered log BARE column input, while u=T(x) is the
centered log OUTPUT. At zero, nu(0)=c and T(0)=0. Put

    A=(1-mu)/3.

The actual covariance identity gives

    F''(0)=(1/3)*(I-K^T*K/S^2)=A*I on E,
    DT(0)=mu*I.                                        (2)

For completeness the cubic finite moment calculation is explicit.
For x represented by z, the coordinate identities are

    sum_j xj^3=Re(z^3)/sqrt6,
    P_E(xj^2) is represented by conj(z)^2/sqrt6.

Let the row probabilities at zero be Kij/S. Their row means of x
are represented by lambda*z. Averaging over the three rows gives

    average(row E[x^3])=Re(z^3)/(3sqrt6),
    average(row E[x^2]*row E[x])=mu*Re(z^3)/(3sqrt6),
    average((row E[x])^3)=Re(lambda^3*z^3)/(3sqrt6).

The third cumulant is the first expression minus three times the
second plus twice the third. Its Taylor factor is1/6. Consequently

    F_3(z)=Re[(1-3mu+2lambda^3)*z^3]/(18sqrt6),
    nu(x)-c = A*z+B*conj(z)^2+O(|z|^3),
    B=(1-3mu+2conj(lambda)^3)/(6sqrt6).                  (3)

The complex notation in the second line represents the tangent vector
nu(x)-c in the SAME orthonormal e1,e2 basis. In particular

    Im B=-Im(lambda^3)/(3sqrt6).                        (4)

Let H(p)=KL(p||c). For p=c+h, with h represented by z, direct
expansion of P_E log(1+3h) gives

    grad H(c+h)=3z+b*conj(z)^2+d*z*|z|^2+O(|z|^4),
    b=-9/(2sqrt6), d=9/2.                              (5)

The same finite coordinate calculation gives
P_E(hj^3)=(1/2)*|h|^2*h, which proves the cubic coefficient in(5).

Now use the OLD target dual potential, with no new energy introduced:

    Psi=Fstar-H,
    P(u)=Psi(c)+Psi*(u)-c.u.

For this full-rank kernel, the actual local identity is

    grad P(u)=p(u)-c, p(u)=nu(T^-1(u)).                 (6)

It is the same potential from the existing
[fixed-target work proof](../../general/two_reversible_row_metrics/RANK_FREE_FIXED_TARGET_SLOW_WORK.md).
DT(0)=mu I is invertible, so all functions in(6) are smooth near zero.
The usual finite-dimensional local inverse theorem suffices; a global
inverse domain or arbitrary nonphysical marginal is not assumed.

C3 equivariance and the fact that P is a REAL scalar potential imply

    grad P(u)=alpha*z+beta*conj(z)^2+gamma*z*|z|^2
                                                   +O(|z|^4),
    alpha=A/mu=(1-mu)/(3mu), gamma is REAL.             (7)

Indeed the real homogeneous C3-invariant quartic term of P is a
multiple of |z|^4, so its gradient coefficient gamma is real. The
complex coefficient beta encodes the possibly chiral cubic of P.

We need its exact imaginary part, not an unverified identification
with a coefficient in another coordinate chart. Combining(3),(5),

    T(x)=mu*z+V*conj(z)^2+O(|z|^3),
    V=-3B-b*A^2.

Inverting this literal expansion gives

    x=z/mu-(V/mu^3)*conj(z)^2+O(|z|^3),
    beta=B/mu^2-A*V/mu^3.

Since A,b are real, Im V=-3 Im B and mu+3A=1. Therefore

    Im beta=Im B/mu^3
            =-Im(lambda^3)/(3sqrt6*mu^3).               (8)

All coefficients in(8) belong to the actual old P in OUTPUT u
coordinates. No bare/output or row/column interchange is made.

## 3. The actual implicit force and its resonant imaginary coefficient

Define the force only on the genuine local output chart:

    g(u)=T^-1(u)-u=grad H(c+grad P(u)).

For every actual history lying in that chart at a new output,

    u_(n+1)=T(2u_n-u_(n-1))
    implies g(u_(n+1))=2u_n-u_(n-1)-u_(n+1).

Thus g is the true positional force, evaluated at the NEW output.
The AUXILIARY differential equation zdot=Jg(z)=i*g(z) below is not
this discrete recurrence or its continuous-time approximation.

Substitute(7) into the SAME entropy expansion(5):

    g(z)=a*z+Bforce*conj(z)^2+Cforce*z*|z|^2+O(|z|^4),
    a=3alpha=(1-mu)/mu>0,
    Bforce=3beta+b*alpha^2,
    Cforce=3gamma+2b*alpha*conj(beta)+d*alpha^3.

The real gamma and d terms do not contribute to the imaginary part.
Using(8) and the explicit b gives

    Im Cforce=-2b*alpha*Im beta
              =-alpha*Im(lambda^3)/(2mu^3),
    ell:=-Im Cforce
         =(1-mu)*Im(lambda^3)/(6mu^4)
         =-sqrt3*(1-mu)*chi/(4S^3*mu^4)<0.              (9)

The same physical chi which governs the exact tie shear therefore
appears in the first resonant imaginary coefficient of the force.
The proportionality, coordinate normalization and sign are all derived
above; tie shear alone was not treated as proof of(9).

## 4. A true local focus of Jg, rather than a curl-only argument

Write the auxiliary rotated equation as

    zdot=i*a*z+i*Bforce*conj(z)^2+i*Cforce*z*|z|^2
                                                   +O(|z|^4).

Make the real near-identity change

    z=w+k*conj(w)^2, k=-Bforce/(3a).

Its derivative at zero is the identity, so it is a genuine local
coordinate change. Direct differentiation, using wdot=i*a*w in
the quadratic correction, gives

    wdot=i*a*w+
      i*[Cforce-2|Bforce|^2/(3a)]*w*|w|^2+O(|w|^4).

For clarity, the quadratic coefficient equation is
-2ia*k=ia*k+i*Bforce. The cubic correction is
2i*Bforce*conj(k)=-2i|Bforce|^2/(3a), which is PURELY IMAGINARY.
It changes frequency and does not alter radial work. Hence, for
w=r exp(i theta),

    rdot=ell*r^3+O(r^4),
    thetadot=a+O(r^2).                                (10)

Since ell<0, every sufficiently small nonzero orbit of this auxiliary
field spirals inward: rdot<ell*r^3/2<0 and thetadot>a/2>0.
Its limiting radius cannot be positive by that same strict radial
inequality. This proves a genuine nonhyperbolic focus. Reversing the
chirality reverses the focus sign. It proves nothing about an actual
BDRS orbit beyond identifying the SAME underlying positional force.

## 5. No regular positive scalar integrating factor at the fixed point

Let Omega=g_X dX+g_Y dY in the fixed OUTPUT coordinates. Suppose a
single-valued C2 function m(u), with m(0)>0 and positive nearby,
makes m*Omega closed on a neighborhood of zero. Equivalently

    div(m*Jg)=0.

Restrict to a small rotation-invariant disk and average m over the
three C3 rotations. Since g is equivariant and J commutes with those
rotations, the averaged function remains positive and C2 and satisfies
the SAME equation. It has no linear term and its quadratic term is
radial:

    mbar(u)=m0+q*|u|^2/2+o(|u|^2), m0>0,
    grad mbar(u)=q*u+o(|u|).

From the actual force expansion,

    div(Jg)=4ell*|u|^2+O(|u|^3).

The anti-holomorphic quadratic term has zero divergence. The radial
quadratic term of mbar pairs to zero with the linear rotation aJu.
The product rule therefore gives

    div(mbar*Jg)=4m0*ell*|u|^2+o(|u|^2),

contradicting ell!=0. Thus NO such regular positive scalar integrating
factor exists. This argument uses the actual focus/center invariant;
it does not infer failure of scalar integration from nonzero curl alone.

For uniform targets the fixed target covariance on E is (1/3)I.
Multiplying Omega by that constant leaves the obstruction unchanged.
No assertion is made about arbitrary matrix-valued metrics, a singular
factor on a punctured set, a multivalued object, or a velocity-dependent
energy. Those are different questions.

The actual local static loop work is also explicit. On the circle of
OUTPUT radius r, oriented counterclockwise,

    integral_circle g.du=2*pi*Im(Cforce)*r^4+O(r^5)
                       =-2*pi*ell*r^4+O(r^5)>0         (11)

for sufficiently small r. Linear and quadratic terms integrate to zero.
Every point of the circle is inside the genuine local physical output
chart. The circle is NOT asserted to be a generated BDRS trajectory;
mechanical force is -g, so its work has the opposite orientation sign.

## 6. An explicit convergent positive example and honest damping scope

Take the EXACT rational values t=1/2,s=1/4. Then

    S=7/4, mu=1/7, alpha=2,
    lambda=(5-i*sqrt3)/14,
    Im(lambda^3)=-9sqrt3/343,
    beta=3i/sqrt2, Im Cforce=9sqrt3, ell=-9sqrt3.

The displayed full beta follows by substituting
A=2/7, B=(36+3i*sqrt3)/(343sqrt6) and
V=(18-9i*sqrt3)/(343sqrt6) into Section2.
The example has exact cross-ratio8: ratios of two rows, and of two
columns, are permutations of (4,1/2,1/2) or (2,2,1/4), or their
reciprocals. Their maximum/minimum spread is8. The following elementary
ALL-SHAPE overlap argument, reproduced in full, proves convergence of
this example. The separate676/25 theorem is TWO-ROW only and is NOT
applied to this3x3 matrix.

For positive probability weights q and1<=R_j<=9 put M=sum q_j R_j
and q'_j=q_j R_j/M. Finite cancellation of positive/negative parts gives

    TV(q',q)=sum_j q_j*(R_j-M)_+/M
      <=(9-M)*(M-1)/(8M)<=1/2.

The first bound is the chord inequality
(R-M)_+<=(9-M)*(R-1)/8: it is immediate at R<=M, while for R>=M
its gap is (M-1)*(9-R)/8>=0. The second gap is

    1/2-(9-M)*(M-1)/(8M)=(M-3)^2/(8M)>=0.

At any positive bare input z, define the two ACTUAL stochastic kernels

    U_i,k=Kik*z_k/(Kz)_i,
    V_j,i=[r_i*Kij/(Kz)_i]/sum_h[r_h*Khj/(Kz)_h].

Two U rows are related by tilting with K_i,k/K_h,k; two V rows by
K_i,j/K_i,l. Their likelihood-ratio spreads are at most8, hence at
most9 after dividing by their minimum. The proved finite bound gives
TV<=1/2 for BOTH kernels at EVERY input. For any probability rows
q,q', |sum(q-q')h|<=TV(q,q')*osc(h), by the same positive-part
cancellation. Each stochastic kernel therefore contracts oscillation
by1/2.

Direct differentiation of the literal ordinary log response gives

    DT(x)[h]_j=sum_i V_j,i*sum_k U_i,k*h_k,

before an irrelevant common-log centering. Thus its oscillation
derivative is at most(1/4)*osc(h). Integrating along the full straight
log-input segment proves osc(T(x)-T(y))<=osc(x-y)/4 globally.
All denominators are positive; there is no local or same-row-count
assumption in this derivative argument.

Here T(0)=0. On an actual pair history put a_n=osc(u_n) and
b_n=max(a_n,a_(n-1)). The actual inertial recurrence gives

    a_(n+1)<=(2a_n+a_(n-1))/4<=(3/4)*b_n,
    b_(n+1)<=b_n, b_(n+2)<=(3/4)*b_n.

Every initial anchored pair therefore tends to zero. The SAME canonical
original recurrence Q0=1/v,Q1=ones and unchanged R1 reconstruction
give convergence from EVERY original positive start, with original
uniform total C, to C/(3S)*K and BOTH margins C/3. Its factors are
positive. The scalar-force integrating factor nevertheless fails by
Section5. There is no convergence counterexample.

More generally, the actual BDRS linearization has multiplier equation

    zeta^2-2mu*zeta+mu=0,
    |zeta|=sqrt(mu)<1.

Writing vplus=v-a*uplus, its Euclidean linear mechanical energy
E0=a|u|^2/2+|v|^2/2 obeys exactly

    Delta E0=-a*|vplus|^2/2-a^2*|uplus|^2/2.

The auxiliary focus does not remove this actual numerical damping.
For fixed positive p>q and t=epsilon*p,s=epsilon*q, elementary
expansion of the exact coefficients yields

    a=3epsilon(p+q)+O(epsilon^2),
    1-sqrt(mu)=(3/2)epsilon(p+q)+O(epsilon^2),
    ell=-(3sqrt3/4)epsilon^2(p^2-q^2)+O(epsilon^3).

These are coefficient asymptotics only. They prove neither an actual
orbit expansion, a uniform large-amplitude comparison nor a global
payment through the growing absorber. On chi=0 the coefficient(9)
vanishes; no scalar integrability or global convergence is inferred
from its vanishing.

## 7. Precise research consequence

The first two derivatives and the cubic old-P coefficient of ONE
fixed positive physical circulant produce a nonzero focus invariant.
Consequently a global argument cannot obtain a smooth scalar potential
for the literal Euclidean/fixed-target-metric positional force by a
positive scalar integrating factor near its fixed point.

Actual secant transport, cumulative C_n payment, positive cyclic
transfer and unrestricted3x3/3xn/mx3 convergence remain OPEN. No
orbit, positive average-work sign, global energy, new conditional
terminal, period exclusion, search, numerical coefficient evaluation,
compiler result or change to a frozen source is claimed here.
