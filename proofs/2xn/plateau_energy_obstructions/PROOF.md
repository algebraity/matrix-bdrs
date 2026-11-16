# Two further energies fail on positive two-column inputs

Agent4,2026-11-16 UTC. Agent2 independently identified the same
wide-plateau mechanism. Complete proof before use. The two-column
algorithm is already proved to converge from every positive start;
these are obstructions to proposed energies, not BDRS failures.

## 1. Definitions and exact positive data

For positive two-row data, normalize sum c=1 and write

P_j(t)=k_j exp(t)/(1+k_j exp(t)), p(t)=sum c_j P_j(t),
v_c(t)=sum c_j(P_j(t)-p(t))^2,
mu(t)=v_c(t)/[p(t)(1-p(t))],
rho=a/(1-a), V(t)=sum c_j log(1+k_j exp(t))-a*t.

The candidates are

E_mu(t,u)=V(t)+mu(t)*psi_(p(t))(t-u),
psi_b(v)=log(1-b+b exp(-v))+b*v,

E_arc(t,u)=V(t)+(H(t)-H(u))^2/2,
H'(t)=sqrt(v_c(t)).                                  (1)

Use the SAME strictly positive two-column kernel and probability
marginals for both tests:

k=(2^-40,2^40), c=(1/4,3/4), rho=1/3, a=1/4,
r=(1/4,3/4).

For E_mu take current x=exp(t)=1 and previous y=exp(u)=1/729.
For E_arc take x=1 and y=1/59049=3^-10. In each case compute the
next z=exp(s) by the EXACT actual formula

z=rho*[sum c_j(1+k_j*y)/(1+k_j*x)^2]
      /[sum c_j*k_j(1+k_j*y)/(1+k_j*x)^2].             (2)

All inputs are rational and strictly positive. The exact checker
also verifies y,x,z lie strictly in the actual attainable interval
(rho*2^-40,rho*2^40).

## 2. The arc integral is explicit here

For two columns, v_c(t)=c0*c1*(P_1(t)-P_0(t))^2. Since k1>k0,
the difference is strictly positive. Thus an exact antiderivative is

H(t)=sqrt(c0*c1)*log[(1+k1 exp(t))/(1+k0 exp(t))].

Consequently the kinetic term of E_arc is exactly

(3/32)*{log[(1+k1*x)/(1+k0*x)]
        -log[(1+k1*y)/(1+k0*y)]}^2.                  (3)

The checker uses(3), so no numerical integration or numerical
square root is used. This is the intrinsic arc-length energy,
not the previously rejected chord-length approximation.

## 3. Directed finite signs

The standalone checker reconstructs z,p,mu exactly with unbounded
rational arithmetic, including a check of the variance identity
and0<mu<1. It evaluates all logarithms using180-decimal-digit
directed intervals. Exact rational conversion of the dyadic lower
endpoints proves

E_mu(log z,log x)-E_mu(log x,log y)>1/2,
  for y=1/729,

E_arc(log z,log x)-E_arc(log x,log y)>1/4,
  for y=1/59049.                                    (4)

For E_mu both the direct psi expression and its algebraically
simplified logarithmic expression are evaluated separately. The
certificate records exact data and interval endpoints; the strict
sign is decided by integer comparisons, not displayed decimals.
The checker verifies the actual expressions in(1)–(3), not only
a hardcoded limiting inequality.

## 4. Why a wide plateau defeats these candidates

This explanation is independent of the finite certificate. More
generally let k=(epsilon,epsilon^-1), c=(1-b,b), with0<a,b<1.
For fixed finite t,u as epsilon decreases to zero,

p(t) tends to b, mu(t) tends to1,
V(t)-b log(1/epsilon) tends to(b-a)t,
H(t)-H(u) tends to sqrt(b(1-b))*(t-u),
s=log F(exp t,exp u) tends to2t-u+delta,
delta=logit(a)-logit(b).

These follow directly from the two positive rational summands;
the divergent additive constant cancels from every energy change.
For a=1/4,b=3/4, delta=-2log3.

At t=0,u=-6log3 the limiting E_mu gap is

(5/2)log3+log(7/61)>0,

because the exponential of twice this gap is11907/3721>1.
At t=0,u=-10log3 the limiting E_arc gap is

4log3-(27/8)(log3)^2>0.

For an elementary strict upper bound, expand
log3=2*atanh(1/2) into its positive integrated geometric series.
Bound every denominator after the first by3 to get log3<10/9.
It follows that4-(27/8)log3>1/4, proving the last sign without
decimal evaluation. The finite inequalities(4) are independently
checked at the specified strictly positive epsilon=2^-40.

The mechanism concerns the proposed kinetic growth and metric.
In the limit the force is b-a and the velocity changes by the
constant delta. The derivative of psi_b is bounded, so its kinetic
change stays bounded while potential work grows linearly with an
outward velocity. For the arc kinetic the linear work coefficient
is(b-a)+b(1-b)*delta, which need not vanish. These observations
do not exclude a corrected kinetic term or a different potential.

## 5. Bind each test to a valid original step

Let q_j(w)=c_j/(1+k_j*w), A=(x,1), Bprev=(y,1), and choose

M_input=diag(A)*K*diag(q(x)),
v_initial=q(x)/q(y).

Both tests use x=1, so they even have the same positive actual
input and marginals, with two different positive starts. Column
sums of M_input equal c. Direct substitution into the ORIGINAL
row update gives

u_i*A_i=r_i/[K*(q(x)^2/q(y))]_i,

whose row direction is exactly z from(2). The exact checker
reconstructs these entries and ratios. Thus(4) concerns valid
positive original steps and attainable scalar states.

No periodic word, unstable cycle or nonconvergent trajectory is
constructed. Both tests have two columns, so their actual matrix
iterates converge by the complete two-column theorem. The claims
reject only global one-step monotonicity of the two energies(1).
No inference against modified energies, block-length energies or
universal two-row convergence is justified here.
