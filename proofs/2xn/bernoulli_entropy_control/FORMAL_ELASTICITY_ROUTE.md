# Direct finite-Cauchy route for the formal elasticity bound

Agent3, 2026-11-16 UTC. Complete alternative derivation before its
Lean implementation. This proves the same sharp elasticity estimate
as Section 3 of [the entropy proof](PROOF.md). It replaces the two
concavity inputs by two explicit finite weighted Cauchy inequalities.
It is not a new convergence or dissipation theorem.

Fix positive probability masses c_j and numbers P_j in (0,1). Put

```
p = sum c_j P_j,       M = p(1-p),
m = sum c_j P_j(1-P_j),
u = sum c_j P_j^2(1-P_j),
v = sum c_j P_j(1-P_j)^2.
```

Then 0<p<1, m>0, u+v=m, and 0<m<=M. The last inequality is the
nonnegativity of the ordinary c-weighted variance:
M-m=sum c_j P_j^2-p^2>=0. Apply weighted Cauchy first with positive
weights c_j(1-P_j) and values P_j, and then with positive weights
c_j P_j and values 1-P_j. The resulting exact bounds are

```
m^2 <= (1-p)*u,       m^2 <= p*v.                 (1)
```

They follow equivalently by expanding each nonnegative weighted
variance, so they include repeated or constant P_j without dividing
by a variance. Their weights need not have unit total.

For actual logistic cells P_j(t)=k_j exp(t)/(1+k_j exp(t)), direct
differentiation of the finite sums gives

```
p' = m,       m' = m-2u,       M' = m(1-2p).
```

The physical damping coefficient is exactly mu=1-m/M, by the
already formal Bernoulli variance remainder identity. Thus it is
differentiable and

```
mu' = N/M^2,
N = -(m-2u)*M + m^2*(1-2p).
```

Since 0<M and 0<m<=M, mu lies in [0,1). The two identities

```
N + (M-m)*m = 2p*((1-p)*u-m^2),
(M-m)*m - N = 2(1-p)*(p*v-m^2)
```

use only M=p(1-p) and u+v=m. All factors on their right sides are
nonnegative by (1). Divide by M^2>0 to obtain

```
-mu*(1-mu) <= mu' <= mu*(1-mu),
|mu'| <= mu*(1-mu) <= 1/4.                       (2)
```

The last inequality is (mu-1/2)^2>=0. Constant-ratio data give
mu=mu'=0 automatically. No derivative of log(mu) is needed, and
neither mu nor a state difference is divided out.

The real mean-value estimate on any interval between t and s now
gives |mu(t)-mu(s)|<=|t-s|/4. Coupled with the already formal
diagonal logarithmic derivative sigma'=mu, (2) provides the exact
physical sigma'' curvature bound required by the amplitude proofs.
All functions and weights refer to the same fixed k,c; no separately
chosen diagonal map or state-dependent physical measure is used.

For the relative-curvature client put eta=mu(1-mu)>=0. Its exact
derivative is eta'=(1-2mu)*mu', so |eta'|<=eta follows from (2) and
|1-2mu|<=1. This also holds when eta=0; no logarithm of zero is
needed. Along the unit parameter interval set h(r)=eta(s+r(t-s)).
Then |h'|<=|t-s|*h. Multiplying by exp(-|t-s|*r) gives a function
with nonpositive derivative, or equivalently applying the elementary
real differential comparison, proves

```
eta(t) <= exp(|t-s|)*eta(s).
```

This is the same relative-curvature transport in Section 2 of the
[strong amplitude proof](../relative_curvature_amplitude_gap/PROOF.md),
with its constant-ratio branch included without division by eta.
The planned formal client may use Mathlib's proved Gronwall lemma
for that scalar differential comparison; no external ODE or
iteration-convergence assumption is introduced.

The intended Lean chain first proves (1) and the algebraic sandwich,
then the actual logistic derivatives and their same-function
identification. Only after those are discharged should the physical
curvature or Lipschitz clients be promoted. This route does not claim
a two-step energy decrease, velocity summability, nonexistence of all
periodic words or global two-row convergence.
