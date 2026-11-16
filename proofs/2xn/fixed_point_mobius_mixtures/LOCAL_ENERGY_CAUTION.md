# The endpoint-reference implicit energy can increase locally

Agent4, 2026-11-16 UTC. Complete before-use partial obstruction. This
does not alter the static endpoint comparison and does not assert
failure of the actual algorithm or of a modified energy. All limits
and Taylor expansions below are exact real statements; the separate
checker verifies the rational model identities and leading coefficient.

## 1. The precise energy being tested

Normalize the actual diagonal T to have fixed point1. Let M be the
single endpoint-matched positive Möbius reference in
[the endpoint comparison](ENDPOINT_REFERENCE.md). Write

mu=T'(1), nu=M'(1), with 0<mu,nu<1.

The reference has a strictly positive two-column realization. Its
canonical column-ratio log coordinate h is a smooth local
diffeomorphism of the reference row coordinate near1; let h(1)=s.
The reference diagonal in this coordinate is
sigma=h composed with M composed with h inverse. Hence sigma(s)=s
and sigma'(s)=nu. The reference's exact row recurrence becomes the
two-column inertial recurrence in h coordinates. This is the usual
two-by-two row/column coordinate correspondence: the column ratio
is proportional to(1+k2*x)/(1+k1*x), with distinct positive k1,k2,
so its derivative is nonzero.

The old [implicit inverse energy](../../mx2/implicit_energy_extension/PROOF.md)
therefore has the following pullback to row pairs:

E_M(x,y)=V(h(x))+(h(x)-h(y))^2/2,
V'(z)=sigma_inverse(z)-z, V(s)=0.

Only a neighborhood of s is needed. In particular
V'(s)=0 and V''(s)=1/nu-1. Both arguments below lie in this energy's
domain for every sufficiently small perturbation. No global-domain
extension or eventual-entry assertion is needed.

## 2. An exact local criterion

Consider an actual diagonal pair x=y=1+epsilon. Its next state is
z=F_T(x,x)=T(x)=1+mu*epsilon+o(epsilon). Put d=h'(1), which is
nonzero, and r=1/nu-1. Taylor expansion at the common fixed point
gives

E_M(1+epsilon,1+epsilon)
 =d^2*r*epsilon^2/2+o(epsilon^2),

E_M(T(1+epsilon),1+epsilon)
 =d^2*[r*mu^2+(1-mu)^2]*epsilon^2/2+o(epsilon^2).

Consequently the actual one-step change is

Delta E_M
 =d^2/2 * [(1-mu)(2nu-1-mu)/nu] * epsilon^2
   +o(epsilon^2).                                      (1)

All equalities follow from the one-variable Taylor formula: the
potential has zero first derivative, and squaring the coordinate
difference needs only the first derivative of h. No third-order
conjugacy of the actual multi-column recurrence is assumed.

If 2nu>1+mu, the leading coefficient in(1) is strictly positive.
The definition of o(epsilon^2) then supplies delta>0 such that every
0<abs(epsilon)<delta gives a strictly positive actual energy change.
The sign is independent of the orientation or positive scaling of h.

## 3. A strictly positive rational actual model

Take the actual2x3 kernel with rows(k_j),(1), and the following
strictly positive probability data:

k=(64,1,1/64),
c=(73,520,4672)/5265,
rho=324/3901,
r=(rho/(1+rho),1/(1+rho)).

Let Q(x)=sum_j c_j*k_j/(1+k_j*x). Direct partial fractions give

Q(x)=[x^2+(65/8)x+1]/[(x+1)(x+64)(x+1/64)].            (2)

Set a=rho=324/3901. Its actual diagonal T=rho*(1-xQ)/Q has the exact
equal-weight mixture

T(x)=[M_(1/8)(x)+M_8(x)]/2,
M_t(x)=a+(1-a)(1+t)x/(x+t).                            (3)

Identity(2) follows by clearing the three positive linear factors;
identity(3) follows by clearing x^2+(65/8)x+1. Thus these are
rational-function identities, rather than interpolation claims.
In particular T(1)=1, T(0)=a, and its endpoint reference has mean
pole m=(1/8+8)/2=65/16. Differentiating(3) at one gives

mu=(1-a)/2=3577/7802,
nu=(1-a)*m/(1+m)=232505/315981.

The exact strictness margin and coefficient in(1) are

2nu-1-mu=8321/631962>0,
(1-mu)(2nu-1-mu)/nu=540865/55815508>0.                 (4)

The actual attainable interval is(rho/64,64rho), which contains1
strictly. Hence all sufficiently small perturbations in Section2
lie in that interval as well as in the reference energy's local
domain. This is a local obstruction even after all domain concerns
have been removed.

## 4. Valid original-step and scope

For any sufficiently small x=1+epsilon>0, write
q_j(x)=c_j/(1+k_j*x), and choose the positive actual input and start

M_input=diag(x,1)*K*diag(q(x)), v_initial=(1,1,1).

It has column marginals c. Its current and previous canonical row
representatives are both(x,1). Direct substitution into the actual
row update gives the next relative row factor H((x,1),(x,1)),
whose direction is T(x). This realizes the transition used in(1)
from a valid original input and positive start. A common column
gauge can change the coordinate description, not the computed sign
of the stated energy on this fixed kernel's row coordinates.

Thus directly reusing the endpoint reference's old implicit energy
does not give a universal actual two-row Lyapunov function. The
actual algorithm may still converge; the theorem does not concern
its asymptotic behavior. Modified potentials, kinetic terms,
state-dependent corrections and eventual energy arguments remain
outside this obstruction. No solver or new periodic orbit is used.
