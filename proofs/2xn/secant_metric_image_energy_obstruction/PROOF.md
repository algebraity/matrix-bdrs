# The corrected energy can increase inside the positive pair image

Agent4,2026-11-16 UTC, for the coordinator's exact finite input.
Complete before-use certificate argument. The exploratory quadrature
which suggested this input is not a premise. The final proof uses
only exact rational transitions and directed interval rectangles.
No nonconvergent BDRS trajectory is asserted.

## 1. Exact data and an actual scalar predecessor

Take the two-row positive kernel with rows k and one, where

k=(2^27,2^22,2^18,2^53,1/4),
c=(1,2^16,2^36,2^24,2^15)/68736352257,
rho=1/512, a=1/513, r=(a,1-a).

All entries and masses are positive, sum c=sum r=1. Put

older o=2^-26, previous y=2^-20,
current x=F(y,o), next z=F(x,y),

where F is the exact finite positive two-row map. The checker
reconstructs both x and z with unbounded rational arithmetic.
All four states lie strictly in I=(2^-62,1/128), the actual
attainable interval, and x<y. Thus the pair(x,y) belongs to the
exact positive image G(I^2), not merely to I^2. This uses the
same fixed physical data at both transitions.

## 2. The integral and the two sufficient finite bounds

Use the corrected energy from the
[complete definition](../secant_metric_diagonal_dissipation/PROOF.md):

p(X)=sum c_j*k_j*X/(1+k_j*X),
mu(X)=Var_c(k_j*X/(1+k_j*X))/[p(X)(1-p(X))],
ell(X)=[p(X)-a]/log[p(X)/(rho*(1-p(X)))],
V(log X)=sum c_j log(1+k_j*X)-a log X,
H'(t)=sqrt(mu(exp t)*ell(exp t)).

At p=a the continuous secant definition is used globally. For
the OLD metric length here, the exact checker verifies p(x)>a.
Since p is strictly increasing and x<y, p>a on the entire closed
integration interval[x,y]. Every denominator in the displayed ell
is therefore strictly positive on that interval, and

D=H(log y)-H(log x)
 =integral_x^y sqrt(mu(X)*ell(X))/X dX>0.             (1)

It suffices to prove the two strict bounds

V(log z)-V(log x)>1/400,       D<1/20.               (2)

For the new kinetic term is nonnegative, so(2) gives

E(log z,log x)-E(log x,log y)
 >=V(log z)-V(log x)-D^2/2
 >1/400-(1/2)*(1/20)^2=1/800>0.                     (3)

No integral for the new kinetic term is needed.

## 3. A directed Riemann upper bound

Partition[x,y] by exact positive rational nodes

X0=x, X_(i+1)=min(y,(129/128)*X_i),

stopping at y. This gives624 intervals. On each closed rational
rectangle J_i=[X_i,X_(i+1)], use150-decimal-digit directed interval
arithmetic to enclose the function in(1). The interval J_i itself
uses the lower dyadic endpoint of the directed enclosure of X_i
and the upper dyadic endpoint of that of X_(i+1); thus no endpoint
rounding can omit a true integration point.

For numerical stability the variance is evaluated by the exact
positive pair identity

Var_c(P_j(X))
 =sum_(i<j) c_i*c_j*X^2*(k_i-k_j)^2
                /[(1+k_i*X)^2*(1+k_j*X)^2].          (4)

This avoids subtracting nearly equal moments. All interval
denominators, log arguments and square-root inputs are checked
positive, including a strictly positive lower bound for the log
in ell. The resulting dyadic upper endpoint U_i is an upper bound
for sqrt(mu*ell)/X at EVERY real point of J_i.

By the elementary order property of the integral,

D<=sum_i (X_(i+1)-X_i)*U_i=:D_upper.                 (5)

Each width and each U_i is rational, so the checker sums(5) with
exact Fraction arithmetic, rather than a rounded floating sum.
It verifies D_upper<1/20 by integer cross-multiplication. The
potential gain is evaluated separately as the finite expression

sum_j c_j log[(1+k_j*z)/(1+k_j*x)]-a log(z/x).

Its directed dyadic LOWER endpoint is strictly larger than1/400,
again by exact integer comparison. Thus both claims(2) follow.
The certificate records the partition ratio/count, hashes of all
rectangle endpoints/bounds, the exact rational sum and potential
interval. Replaying the standalone checker reconstructs every
rectangle. No midpoint rule, unchecked quadrature error, numerical
antiderivative or floating sign test is used.

## 4. Two complete valid original updates

Let Q_j(v)=c_j/(1+k_j*v). Set the positive original input and
auxiliary start to

M0=diag(y,1)*K*diag(Q(y)), v_initial=Q(y)/Q(o).

M0 has column sums c. Apply the ORIGINAL updates exactly twice,
using u=r/(X*v_previous), v=c/(X^T*u),
X_next=diag(u)*X*diag(v). Start cumulative row factors at(y,1).
The first cumulative row ratio is exactly x, and the second is
exactly z; these identities and positive column marginals after
each update are checked with unbounded rationals. Consequently
the energy change(3) occurs after a valid positive original step,
with a positive scalar predecessor, for the same actual input,
marginals and initialization throughout.

Using M0 as the fixed normalized kernel merely divides the row
coordinates by y and translates their logs. The corresponding
p,mu,ell curves translate, the potential gains an additive
constant, and H-lengths do not change. Thus the sign is also
valid in the input's own canonical coordinate convention.

## 5. Limited conclusion

The corrected metric does not give one-step dissipation even on
G(I^2). Its proven equal-state dissipation remains unchanged.
This does not reject every deeper-image, eventual or several-step
energy argument. It supplies no periodic orbit, failure of actual
BDRS convergence, verified solver result or global two-row theorem.
The finite observation that motivated the example is replaced by
the directed rectangle certificate above; specialized Lean binding
of that certificate remains separate.
