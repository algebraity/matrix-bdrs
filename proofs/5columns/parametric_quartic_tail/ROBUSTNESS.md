# A polynomial strictification gives an open region along the tail

Agent4. Complete analytic corollary recorded **2026-11-16 06:21 UTC**.
The frozen [tail proof](PROOF.md) and packet remain unchanged.
This proof was supplied to Agents2/3 before use. Agent2's complete
independent [analytic audit](../../../results/5columns/parametric_quartic_tail/AGENT2_ROBUSTNESS_AUDIT.md)
passed at **2026-11-16 06:22 UTC**. Specialized Lean coverage is pending.
No new solver query,
numerical parameter search or uniform-radius certificate is claimed.

Use the tail's literal polynomial vector Y(t), with t≥4096, and write

\[
 D(t)=65t^3+4352t^2+1024>0,\qquad
 p(t)=n(t)/D(t),\qquad T(t)=Y(t)\cdot n(t)<0.
\]

The complete tail proof verifies these identities and signs by exact
translated coefficients. In particular sum_j n_j(t)=D(t), Y4(t)>0,
the slope is identically zero, and every noncentral quartic coefficient
of P_Y=sum_j Y_j N_j is nonnegative. The scale is b(t)=128t>0.

## 1. The strengthened vector is an integer polynomial vector

Define explicitly

\[
 \widehat Y(t)=2D(t)Y(t)-T(t)\mathbf1.
 \tag{1}
\]

Every coordinate is an integer polynomial. This is the exact
denominator-cleared form of adding epsilon(t)=−T(t)/(2D(t))>0 to
Y and multiplying by the positive scalar2D(t). Direct calculation gives

\[
 \widehat Y(t)\cdot p(t)
 =2D(t)\frac{T(t)}{D(t)}-T(t)=T(t)<0.
 \tag{2}
\]

Let L(s,t)=product_i L_i(s,t). The finite polynomial Euler identity
sum_j N_j=4L gives the exact quartic identity

\[
 P_{\widehat Y}(s,t)=2D(t)P_Y(s,t)-4T(t)L(s,t).
 \tag{3}
\]

Each coefficient of L is strictly positive for t>0 because every
row form has all five coefficients positive. For a noncentral
monomial m, its strengthened coefficient is

\[
 \widehat C_m(t)=2D(t)C_m(t)+4[-T(t)]L_m(t)>0.
 \tag{4}
\]

Thus all69 noncentral coefficients are strictly positive throughout
the tail, including the original12 identically zero coefficients.
No sign of the central coefficient is required.

This also has a finite exact shifted-coefficient explanation. D and
every L_m have nonnegative integer coefficients in t, and a positive
value at4096. The audited translated C_m and −T have nonnegative
coefficients, with positive constant for −T. Equation(4) therefore
has nonnegative coefficients after t=4096+u and a positive constant.
No new sign estimate or sampling is needed.

The zero-slope identity survives (1), since S=sum_{j<4}Z_j and

\[
 S\widehat Y_4-\sum_{j<4}Z_j\widehat Y_j
 =2D\left(SY_4-\sum_{j<4}Z_jY_j\right)-T(S-\sum_{j<4}Z_j)=0.
\]

Moreover widehat-Y4=2D*Y4−T>0. Hence the uniform moving value is
4*S^4*widehat-Y4>0. The central-quartic theorem directly gives a
positive separator value at every strictly positive row seed.
Equations(2)--(4) are exact identities for all real t≥4096; the
formal construction of the old vector by cofactors is not assumed.

## 2. The excluded region is open in the full profile coordinates

Fix any t0≥4096 and freeze widehat-Y(t0) as a constant vector.
Its69 noncentral quartic coefficients, its moving uniform numerator
A=sum_{j<4}widehat-Y_j*z_j and its negative normalized target are
strict at Q(t0), c=(1/6,1/6,1/6,1/6,1/3). Each varies continuously
with the four positive moving q coordinates and the common moving
column marginal a, keeping q4=1 and c=(a,a,a,a,1−4a).

All finite strict inequalities therefore persist in some relative open
neighborhood U_t0 of that center. The central-quartic theorem and the
generic full-phase averaging interface exclude every positive kernel
and row count at every profile/marginal in U_t0. The union

\[
 \mathcal U=\bigcup_{t_0\ge4096}U_{t_0}
 \tag{5}
\]

is a relative open excluded profile region containing the entire
unbounded curve. This does not require the nearby profile to remain
on the one-parameter curve, and does not impose the center's zero-slope
equality on nearby parameters. The frozen vector at each center is
valid by its uniform-moving inequality and noncentral coefficients.

## 3. A pointwise sufficient width, without a global radius claim

There is an explicit formula if a width at a specified center is needed.
At t0 use the constant separator widehat-Y(t0). Define its noncentral
feature ratios kappa, positive moving A and absolute moving sum B_A,
negative target numerator T0 and absolute target sum U0 as in the
[direct quartic robustness proof](../cyclic_quartic_center_reduction/ROBUSTNESS.md).
Then every quantity below is positive and

\[
 \delta(t_0)=\min\left(1/100,\kappa/40,A/(8B_A),(-T_0/U_0)/16\right)>0
 \tag{6}
\]

is sufficient for the corresponding relative q/a box. The proof is
the same20delta coefficient,4delta uniform-input and8delta target
estimate. The feature scale b(t0) may remain fixed when checking
nearby inputs, since any one positive common scale cancels from B.
For rational t0 all constants and the sufficient width are rational.

The widths may vary with t0. No positive uniform lower bound for all
t0≥4096, optimized threshold, numerical tube radius or largest box
is asserted. A finite exact width calculation remains a separate
certificate if one is requested.

The six-column extension follows by merging the two fixed inputs1
and summing their positive marginal masses; this covers arbitrary
positive fixed-mass splits of1−4a. It does not assume proportional
kernel columns. The region is in prescribed phase/marginal parameter
space, not an actual-matrix convergence or failure neighborhood.

Scope: five-column C4 profiles and the six-column fixed-pair extension,
all positive row counts. Solver none, variables/assertions0/0; exact
polynomial algebra and continuity, no interval rounding or external
theorem. Specialized Lean and any literal width certificate remain
separate work.
