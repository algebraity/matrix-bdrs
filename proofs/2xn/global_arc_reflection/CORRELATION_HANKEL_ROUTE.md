# A direct Hankel route for the same-measure correlation and work laws

Agent3, 2026-11-16 UTC. Complete equivalent finite-algebra proof and
formal route before specialized implementation. It implements the
[correlation and excursion-work theorem](CORRELATION_AND_EXCURSION_WORK.md),
SHA256 `09753026c5192455a93ec5b70e72d50383fa7d1ed59ba4c79f4594e365a068e9`.
The original source packet remains unchanged. This route reuses the
frozen positive Gram-moment lemmas rather than developing a separate
Cauchy--Binet library. The inward same-side work payment remains open.

## 1. A positive change of weight on the same finite measure

Let positive masses c_j sum to one. Fix endpoint-column states w0,w,
and write `P_j=P_j(w0)`, `Q_j=P_j(w)` and `sigma=exp(w-w0)>0`.
The literal endpoint formulas give

`d_j=sigma-(sigma-1)*Q_j=(1-Q_j)*sigma+Q_j>0`,
`P_j=Q_j/d_j`.

These statements include Q_j=0 and Q_j=1. For sigma<=1,
`d_j>=sigma>0`; for sigma>=1, `d_j>=1`. Define the SAME transformed
positive weights and finite moments

`z_j=c_j/d_j`, `m_n=sum_j z_j*Q_j^n`.

Since `c_j=z_j*(sigma-(sigma-1)*Q_j)`, finite summation gives

`sum_j c_j Q_j^n=sigma*m_n-(sigma-1)*m_(n+1)`,
`sum_j c_j P_j Q_j^n=m_(n+1)`,
`sigma*m_0-(sigma-1)*m_1=1`.                 (1)

There is no probability normalization assumption on z. It is a
strictly positive weight, so the existing finite weighted Gram
positivity theorems apply directly.

## 2. Two explicit determinant identities

Put `u=sigma-1` and use the moments in (1). First,

`Cov_c(P,Q)=m_2-m_1*(sigma*m_1-u*m_2)`
`           =sigma*(m_0*m_2-m_1^2)`.          (2)

The last equality uses exactly the mass identity in (1). The endpoint
values Q=0 and Q=1 are distinct and have positive z weights. Thus the
two-by-two Gram minor in (2) is strictly positive, proving the
required strict covariance without a separate ordering sum.

For the derivative numerator define

`K=Var_c(Q)*Cov_c(P,Q^2)-Cov_c(P,Q)*Cov_c(Q,Q^2)`.

The exact identity is

`K=sigma*(sigma-1)*H_3(m)`,                  (3)

where

`H_3(m)=m_0*m_2*m_4+2*m_1*m_2*m_3`
`        -m_0*m_3^2-m_4*m_1^2-m_2^3`.

Here is a direct field-free verification. Put
`q=sigma*m_1-u*m_2`, `q2=sigma*m_2-u*m_3`, and
`q3=sigma*m_3-u*m_4`. Finite expansion using (1) writes K as

`(q2-q^2)*(m_3-m_1*q2)-(m_2-m_1*q)*(q3-q*q2)`.

Subtracting `sigma*u*H_3(m)` from this polynomial gives exactly

`-u*(m_2*m_4-m_3^2)*(sigma*m_0-u*m_1-1)=0`. (4)

This proves (3) using only finite identities and ring arithmetic.
Equivalently the cross-moment determinant factors as T times the
three-by-three Hankel Gram, with

`T=[[sigma,-u,0],[0,sigma,-u],[0,1,0]]`,
`det(T)=sigma*u`.

The frozen `GramMoments.hankel_nonneg` gives H_3(m)>=0. If three
distinct Q values occur, its strict counterpart gives H_3(m)>0.
The actual endpoint-cell formula is injective in beta at every finite
w, so these are exactly the physical distinct-ratio guards. Hence K
has the weak sign of sigma-1, strictly when there are at least three
classes and w differs from w0. No ratio classes are counted by row or
column cardinality alone.

## 3. Correlation monotonicity without fractional real powers

Let `V0=Var_c(P)>0`, `V=Var_c(Q)>0`, `C=Cov_c(P,Q)>0`.
The Pearson correlation is `Corr=C/(sqrt(V0)*sqrt(V))`.
Finite weighted Cauchy gives `0<Corr<=1`. For the sign proof it is
enough to differentiate its square,

`CorrSq=C^2/(V0*V)`.

The actual cell derivative `Q'=Q-Q^2` gives exactly

`C'=C-Cov_c(P,Q^2)`,
`V'=2*V-2*Cov_c(Q,Q^2)`,
`CorrSq'=-2*C*K/(V0*V^2)`.                  (5)

All divided quantities in (5) are strictly positive. Equation (3)
therefore makes CorrSq nondecreasing for w<=w0 and nonincreasing
for w>=w0. The real mean value theorem on each closed interval
proves those global monotonicity statements, including endpoints.
Since Corr is positive and Corr^2=CorrSq, the same order holds for
Corr. In particular its value at any z between w0 and y is at least
its value at y.

For exactly two actual ratio classes, beta has only the endpoint
values zero and one; P_j(w)=beta_j at every w. Both vectors and their
variance are constant, so Corr=1 identically. For rich support the
strict sign from (3) gives the corresponding strict monotonicity off
w0. These guards are separate from the nonstrict order needed below.

## 4. Bind the sharpened reflection and diagonal factors

Use the existing frozen global actual positive-column chart, mean
inverse, onto arc and matched reflection. Its exact tilted covariance
is the derivative numerator. Before applying ordinary Cauchy, retain
the sharper frozen SOS conclusion

`0<a_lag=-partial_r E(q,r)<=Corr_c(P(w_R),P(w_r))`. (6)

The change from u coordinates to endpoint probabilities multiplies
each covariance by the corresponding positive exponential factors;
these cancel in Pearson correlation. The diagonal case follows
directly from the exact self-match and gives a_lag=Corr=1.

For the SAME positive row parameters l<b and rho, bind the literal
fractional-linear response and its chi derivative as in the original
proof. Its uniform positive constant kappa<1 is derived from those
parameters, rather than supplied as a model hypothesis. The actual
arc-diagonal derivative obeys

`D'(R)=chi(exp Z(w_R))*sqrt(V_R*V_s)/(p_R*(1-p_R))`.

For any endpoint probabilities P,Q in[0,1], finite summation of
`(P-p)*Q<=(1-p)*P` gives `Cov(P,Q)<=p*(1-p)`.
When the actual output s lies between matched input R and previous
arc r, Section 3 and (6) give

`a_lag<=Corr(R,r)<=Corr(R,s)`,
`0<D'(R)*a_lag<=kappa<1`.                   (7)

This uses the SAME finite measure in every factor. It assumes no
global diagonal arc contraction and no unrelated correlation bound.

## 5. Actual implicit potential and finite-speed work

The extended actual diagonal maps the whole real line smoothly and
increasingly onto the physical absorbing arc interval J. Its actual
inverse defines `g(s)=D_inverse(s)-s` on J and
`V(q)=integral_(qstar)^q g`. The unique physical fixed point gives
V>=0 and its only zero. This is the implicit energy
`E_imp(q,r)=V(q)+(q-r)^2/2`, not the direct balanced logit-force E_G.
No convexity of V is assumed.

For fixed current q and positive speed v use the ACTUAL functions
`r=q-v`, `R=E(q,q-v)=q+w(v)`, `s=D(R)`. Differentiation and
`g(s)=R-s` give

`d/dv[E_imp(s,q)-E_imp(q,q-v)]`
`                 =w(v)*D'(R)*a_lag-v`.       (8)

Whenever s is between R and r, (7) and 0<=w(v)<=v give the bound
`F'(v)<=-(1-kappa)*v`. Negative incoming velocities have the same
formula after parameterizing their positive speed. All speed paths
used below keep r in J: they run only between an actual r in J and
the fixed current q in J, and J is an interval.

For an outward step the strictly monotone output-speed curve has a
unique intermediate speed v0 at which s=q. Its exact baseline work
is -v0^2/2. On the remaining interval the between-input order holds,
so integration yields the strict bound in the original Section 5.
For a fixed-point crossing the intermediate output qstar has work
at most -V(q)<0; the same ordered derivative keeps later work
negative. Both orientations are derived from order, without assuming
an odd map or reciprocal symmetry of the physical model. The qstar
current case uses v0=0. Zero output/incoming velocities retain the
previously proved strict turn/rest law.

## 6. Implementation and final semantic boundary

Implement the finite weight/moment identities and actual endpoint-cell
calculus first, then squared-correlation monotonicity and the actual
sharpened reflection. Derive the fractional-linear diagonal formula
and its uniform constant, the actual inverse-domain potential, and
the exact fixed-current speed variation. Final clients must specialize
the ordered derivative and outward/crossing losses to this same
physical P/rho and its actual positive scalar step. A merely abstract
positive-matrix/correlation hypothesis is not the final client.

Every new source and its exact import closure must be frozen, read
semantically and rebuilt independently with standard axioms. Existing
balanced and aligned source manifests remain unchanged. The inward
same-side same-sign work payment is still UNPROVED, so this package
must not be promoted to unrestricted unequal-row convergence, a
full-excursion energy sign, a period claim or a solver assertion.
