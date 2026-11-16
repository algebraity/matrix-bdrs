# Exact central damping and restoring work for two-row dynamics

Agent2, 2026-11-16 UTC. Complete analytic derivation before calibration
or use. Agent4 independently supplied the general-rho shift of the
balanced central-velocity formula. This is a reformulation and work
identity, not a Lyapunov inequality or convergence theorem.

## 1. Three positive moments and an exact centered equation

Fix any finite positive ratios `k_j`, masses `c_j`, and `rho>0`. Let
`R=sum c_j`. For `x=e^t` define

\[
 A(t)=\sum_j\frac{c_j}{(1+k_jx)^2},\quad
 B(t)=\sum_j\frac{c_jk_j}{(1+k_jx)^2},\quad
 C(t)=\sum_j\frac{c_jk_j^2}{(1+k_jx)^2}.
\]

All three are positive. The actual transition at previous `y=e^u`
is exactly `z=e^s=rho(A+y B)/(B+y C)`, equivalently

\[
 C yz+Bz-\rho By-\rho A=0.
 \tag{1}
\]

Put

\[
 \ell=\log\rho,\quad r(t)=\tfrac12\log(A/C),\quad
 \gamma(t)=B/\sqrt{AC},\quad
 d_t(v)=\operatorname{arsinh}(\gamma(t)\sinh v).
 \tag{2}
\]

Weighted Cauchy gives `0<gamma<=1`; equality holds precisely when all
physical ratios coincide. To solve (1), put
`M=(s+u-ell)/2`, `V=(s-u-ell)/2`. Then `yz=rho exp(2M)` and
`z-rho y=2 rho exp(M) sinh V`. Dividing (1) by rho gives

\[
 C e^{2M}+2B e^M\sinh V-A=0.
\]

Substitute `exp(M)=sqrt(A/C) exp(h)`. The equation becomes
`exp(2h)+2 gamma sinh(V) exp(h)-1=0`, or
`sinh(h)=-gamma sinh(V)`. Its unique real solution is `h=-d_t(V)`.
Thus the exact scalar recurrence is

\[
 \boxed{\frac{s+u-\ell}{2}
   =r(t)-d_t\!\left(\frac{s-u-\ell}{2}\right).}
 \tag{3}
\]

No approximation, small-velocity assumption, equal column masses or
choice of a new diagonal map enters (3).

## 2. Zero-centered damping and a restoring force

For arbitrary rho define

\[
 R_\rho(t)=r(t)+\ell/2-d_t(-\ell/2),\quad
 D_t(w)=d_t(w-\ell/2)-d_t(-\ell/2),\quad
 f_\rho(t)=t-R_\rho(t).
 \tag{4}
\]

In particular `D_t(0)=0`. Equation (3) is exactly

\[
 s-2t+u=-2 f_\rho(t)-2D_t((s-u)/2).
 \tag{5}
\]

The exponential of `R_rho(t)` is the unique positive fixed point in
the LAG variable at fixed current `x=e^t`: substituting `s=u` in (1)
gives the quadratic

\[
 C q^2+(1-\rho)Bq-\rho A=0.
 \tag{6}
\]

Its leading coefficient is positive and constant term negative, so
it has exactly one positive root. Formula (3) at `s=u` identifies
that root as `exp(R_rho(t))`.

This force has a unique zero and points toward the actual balanced
scalar fixed point. Here are all needed monotonicity facts. In (1),
`F(x,y)=rho(A+yB)/(B+yC)` decreases in y when the ratios are
nonconstant, since `AC>B^2`; in the constant case it is constant.
Hence `F(x,y)-y` is strictly decreasing in y in either case.

Also F increases in x for nonconstant ratios. Indeed use the positive
weights `w_j=c_j(1+k_j y)/(1+k_j x)^2`, normalized to sum one.
Then `F/rho=1/E_w[k]` and

\[
 \frac{d}{dx}E_w[k]
   =-2\operatorname{Cov}_w\!\left(k,\frac{k}{1+kx}\right)<0.
\]

The strict covariance sign follows by its pair expansion, since the
second argument strictly increases in k. Thus `R_rho` is increasing;
the constant-ratio case gives a constant `R_rho` directly.

Let `t_star` be the unique actual diagonal fixed point, as proved by
the [secular equation](../secular_operator_form/PROOF.md). The diagonal
map `T(x)=F(x,x)` satisfies `T(x)/x` strictly decreasing: writing
`H=sum c/(1+kx)`, `Q=sum ck/(1+kx)`, one has `H+xQ=R` and

\[
 T-xT'=\rho\,[H Q-x H'Q+xH Q']/Q^2>0.
\]

For clarity, the positivity can instead be seen without expanding
that expression: `T/x=rho*H/(R-H)` and `H'<0`, so its derivative is
negative. It follows that `T(x)-x` has the sign of `exp(t_star)-x`.
Since (6) is the zero of the strictly decreasing `F(x,y)-y`, its
root is above x exactly when `T(x)>x`. Consequently

\[
 \operatorname{sign} f_\rho(t)=\operatorname{sign}(t-t_\star).
 \tag{7}
\]

This proves a restoring SIGN, not convexity of its primitive for
arbitrary rho. No general inequality `R_rho'(t)<1` is asserted.

## 3. Uniform positive central damping

The derivative in the velocity argument is

\[
 d_t'(v)=\frac{\gamma\cosh v}
                 {\sqrt{1+\gamma^2\sinh^2v}}.
\]

Squaring and using `cosh^2 v=1+sinh^2 v` gives

\[
 \gamma\le d_t'(v)\le1.
 \tag{8}
\]

The upper inequality is strict at every finite v when the ratios are
nonconstant. The same bounds hold for `D_t'`. Integrating from zero,
in either direction, proves

\[
 D_t(w)w\ge\gamma(t)w^2\quad\hbox{for every real }w.
 \tag{9}
\]

There is a global lower bound depending only on the finite physical
ratio range. Put `m=min k_j>0`, `M=max k_j`, and

\[
 \gamma_0=\frac{2\sqrt{mM}}{m+M}>0.
\]

Normalize the positive weights `c_j/(1+k_jx)^2` and let their mean
of k be b. The pointwise inequality `(k-m)(M-k)>=0` gives
`E[k^2]<=(m+M)b-mM`. Moreover

\[
 \frac{(m+M)^2}{4mM}b^2-((m+M)b-mM)
   =\frac{((m+M)b-2mM)^2}{4mM}\ge0.
\]

Since `gamma^2=b^2/E[k^2]`, this proves `gamma(t)>=gamma0` at
EVERY current state. Thus (9) gives the uniform work estimate

\[
 D_t(w)w\ge\gamma_0 w^2.
 \tag{10}
\]

This is central damping, not the decrease of a full two-state energy.

## 4. Balanced rows and the exact missing work term

When `rho=1`, ell is zero, `R_rho=r` and `D_t=d_t` is odd.
The force `f(t)=t-r(t)` is then strictly increasing. To verify it,
put `p_j=k_jx/(1+k_jx)` and use expectation with weights proportional
to `c_j/(1+k_jx)^2`, or to `c_j k_j^2/(1+k_jx)^2`, respectively.
Differentiation gives

\[
 r'(t)=E_C[p]-E_A[p].
\]

The first difference is nonnegative, strictly positive for different
ratios, by covariance of the increasing functions k^2 and p under
the A weights. Both expectations are strictly between zero and one,
so `0<=r'(t)<1` and `0<f'(t)<=1`.

The force and damping are not independent physical functions. Here is
an exact additional relation that an abstract damped oscillator need
not satisfy. Put `W=x sqrt(AC)`; the finite moments give

\[
 A+2xB+x^2C=R,\qquad
 A_x+xB_x=-2B,\qquad B_x+xC_x=-2C.
\]

Since `A=W exp(-f)`, `xB=gamma W` and `x^2C=W exp(f)`, these imply
`W=R/[2(cosh f+gamma)]` and `(W sinh f)'=gamma W`, where the prime
now means differentiation in t. Expanding that last derivative gives

\[
 (1+\gamma\cosh f)f'-(\sinh f)\gamma'
    =\gamma(\cosh f+\gamma).
 \tag{11a}
\]

In particular `f'=gamma` at the balanced fixed point. Any use of
generic oscillator intuition must retain this common-measure coupling
and the stronger finite positive-resolvent structure; treating f and
gamma as freely chosen would enlarge the model.

For any rho write `v_next=s-t`, `v=t-u` and `w=(s-u)/2`.
Multiplying (5) by w gives the exact work identity

\[
 \tfrac12(v_{next}^2-v^2)
   =-f_\rho(t)(s-u)-2D_t(w)w.
 \tag{11}
\]

The second term is nonpositive and bounded above by `-2gamma0 w^2`.
The first term is a CENTRAL QUADRATURE value of the restoring force.
It is not generally equal to minus the difference of a potential at
s and u. Positive damping alone therefore does not prove monotonic
total energy; that quadrature error is the remaining issue in this
formulation.

For a hypothetical finite positive cyclic log word, (11) sums to

\[
 \sum_i f_\rho(t_i)(t_{i+1}-t_{i-1})
   =-2\sum_i D_{t_i}(w_i)w_i,
 \quad w_i=(t_{i+1}-t_{i-1})/2.
 \tag{12}
\]

The right side is strictly negative for a nonconstant actual cyclic
word. Otherwise every `w_i=0`, so the word has period at most two.
A two-cycle would obey `t_B=R_rho(t_A)` and
`t_A=R_rho(t_B)`, impossible for an increasing R unless both values
coincide; the constant-map case is immediate. Equivalently, since
`sum t_i(t_{i+1}-t_{i-1})=0`, a nonconstant actual cycle must have

\[
 \sum_i R_\rho(t_i)(t_{i+1}-t_{i-1})>0.
 \tag{13}
\]

Equations (12)-(13) use the force of the SAME physical measure as
the recurrence. They are not conditions on an arbitrary independently
chosen increasing force and damping function.

## 5. Verification boundary

The finite checker verifies the rational quadratic form (1), the
moment identities, the squared gamma range bound, the derivative
covariance formula and the polynomial kinetic-work identity. It
does not infer a universal analytic inequality from samples or
approximate a transcendental integral. The proof above supplies all
real logarithm, hyperbolic and differentiation steps.

No full Lyapunov decrease, all-period exclusion, actual counterexample,
solver result or global two-row convergence follows here. In particular
monotonicity of the balanced force and positivity of the damping do
not replace a proof controlling the discrete restoring work. No old
proof, query or search process is changed.
