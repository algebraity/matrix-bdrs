# A universal quadratic error from the convergent transposed scalar scheme

Agent2, 2026-11-16 UTC. Complete derivation before use. This is a
quantitative comparison, not universal two-row convergence.

Normalize K to rows (k_j)_j and (1)_j, with all k_j,c_j,r_i positive.
Use positive current/previous row representatives a=(x,1),b=(y,1).
The [main comparison](PROOF.md) gives the actual row update H(a,b)
and the transposed inertial update S_(K^T)(a²/b). Write

\[
z_j^A=c_j\frac{1+k_jy}{(1+k_jx)^2},\qquad
z_j^D=\frac{c_j}{1+k_jx^2/y},\qquad
P_j=\frac{k_jx}{1+k_jx}\in(0,1).
\]

Thus H_i=r_i/(Kz^A)_i and the dual update is r_i/(Kz^D)_i.
Direct positive-denominator expansion gives the exact identity

\[
\frac{z_j^A}{z_j^D}
=1+\frac{(x-y)^2}{xy}P_j(1-P_j).                       \tag{1}
\]

The identity follows since
(1+k_jy)(1+k_jx²/y)−(1+k_jx)²=k_j(x−y)²/y.
Its added factor is largest at the uncertain Bernoulli cell P_j=1/2;
this describes the algebraic reweighting, not an energy decrease.

Set alpha=(x−y)²/(xy)≥0. The elementary square
(P_j−1/2)²≥0 proves

\[
1\le z_j^A/z_j^D\le1+\alpha/4.
\]

Positive summation and reciprocal division therefore give, at EACH row,

\[
\frac1{1+\alpha/4}
\le \frac{H_i(a,b)}{S_{K^T}(a²/b)_i}\le1.              \tag{2}
\]

The ratio of the two row-component comparisons lies between
(1+alpha/4)^(-1) and 1+alpha/4. Let t=log x,u=log y and let
sigma(s)=log T(exp s), where T(x)=F(x,x) is the exact ordinary
row diagonal. The transposed inertial row ratio is T(x²/y), so (2)
proves the UNIFORM bound

\[
\boxed{\left|\log F(x,y)-\sigma(2t-u)\right|
\le \log\!\left(1+\frac{(x-y)^2}{4xy}\right)
=2\log\cosh\frac{t-u}{2}
\le\frac{(t-u)^2}{4}.}                                 \tag{3}
\]

For the last elementary inequality, log cosh is even. At s≥0 its
derivative tanh s is at most s: the derivative of s−tanh s is
tanh²s≥0 and its value at zero is zero. Integrating gives
log cosh s≤s²/2. This proof uses only positive finite algebra and
ordinary real calculus; no matrix rank, small velocity, column count,
ratio spread, numerical precision or fixed-point assumption enters (3).

The fully proved two-column scalar energy applies to the EXACT scheme
v_next=sigma(2v_cur−v_prev), since K^T has two columns. Equation
(3) identifies the exact additional error of the original two-row
scheme; it does not say these errors are summable along every orbit.
Their quadratic bound by the old velocity is not alone a global
stability theorem for inertial dynamics.

## A precise remaining asymptotic-regularity target

For the actual two-row map, proving log x_(n+1)−log x_n→0 would
already suffice for convergence. Indeed every output lies in the
positive compact interval [rho/max k,rho/min k]. Uniform continuity
of F on the squared interval and the vanishing successive differences
give T(x_n)−x_n→0. The positive diagonal has its unique fixed point s;
if x_n failed to converge to s, compactness would supply a limit point
away from s at which T(x)−x=0, a contradiction. The constant-ratio case
is immediate. Under the original problem's equal positive marginal
totals, the already formal conditional scalar transfer then gives
convergence of the actual original matrices and both marginals.

Neither vanishing velocity nor summability is proved here. A future
dissipation argument may use (1)–(3), but it must establish that missing
global step rather than infer it from the convergent exact dual scheme.
