# A locally expanding two-row pair after a valid positive history

Agent2, 2026-11-16 UTC. Complete analytic derivation before calibration
or use. Agent4 proposed checking the image-restricted Jury inequality;
the fixed rational data are the already certified
[first-image energy control](../secant_metric_image_energy_obstruction/PROOF.md).
This concerns a transient derivative, not divergence or a periodic orbit.
Independent reviews and specialized formal binding remain separate.

## 1. Fixed positive data and a genuine incoming history

Use five physical column ratios, positive probability masses and row
ratio

\[
 k=(2^{27},2^{22},2^{18},2^{53},2^{-2}),\quad
 c=(1,2^{16},2^{36},2^{24},2^{15})/68736352257,\quad
 \rho=1/512,\qquad r=(1/513,512/513).
\]

For positive current and previous scalars let

\[
 N(x,y)=\sum_j c_j\frac{1+k_jy}{(1+k_jx)^2},\qquad
 D(x,y)=\sum_j c_jk_j\frac{1+k_jy}{(1+k_jx)^2},\quad
 F(x,y)=\rho N(x,y)/D(x,y).
 \tag{1}
\]

Set `u=2^-26`, `y=2^-20`, `x=F(y,u)` and `z=F(x,y)`.
Every number in this definition is a positive rational. The exact
checker verifies

\[
 u,y,x,z\in I=(2^{-62},1/128),
 \tag{2}
\]

the physical image interval `(rho/k_max,rho/k_min)`. Consequently the
incoming pair `(x,y)` has the positive predecessor `(y,u)` and belongs
to the image of `I times I`. This is stronger than merely choosing
two unrelated positive current/previous numbers.

There is an explicit valid original start with this history. Put
`K_0j=k_j`, `K_1j=1`, and `q_j(w)=c_j/(1+k_j w)`. Choose

\[
 M_{ij}=K_{ij}q_j(y),\qquad v_j=q_j(y)/q_j(u)>0.
 \tag{3}
\]

The [exact scalar/original realization](../scalar_cycle_realization/PROOF.md)
gives current/previous pair `(y,u)` at initialization and `(x,y)` after
one original update, up to the permitted common positive factors.
This is a finite-prefix statement and requires no periodicity. The
checker also reconstructs the literal row and column updates and
verifies their factors directly. All marginals have the same total one.

## 2. Exact logarithmic pair derivative

The current-first logarithmic pair map is

\[
 \Phi(t,v)=(\log F(e^t,e^v),t).
\]

At `(t,v)=(log x,log y)` its derivative is

\[
 D\Phi=\begin{pmatrix}a&-b\\1&0\end{pmatrix},\qquad
 a=x\left(\frac{N_x}{N}-\frac{D_x}{D}\right),\quad
 b=y\left(\frac{D_y}{D}-\frac{N_y}{N}\right).
 \tag{4}
\]

Here the finite derivatives used are exactly

\[
\begin{aligned}
 N_x&=-2\sum_j c_j k_j(1+k_jy)/(1+k_jx)^3,\
 D_x&=-2\sum_j c_j k_j^2(1+k_jy)/(1+k_jx)^3,\
 N_y&=\sum_j c_j k_j/(1+k_jx)^2,\
 D_y&=\sum_j c_j k_j^2/(1+k_jx)^2.
\end{aligned}
\tag{5}
\]

These follow by differentiating the finite rational sums in (1).
All denominators are strictly positive, so (4) follows by the quotient
and chain rules without a limiting or numerical argument.

For the exact rational data in Section 1, direct rational comparison
gives the convenient strict bounds

\[
 a>37/20,\qquad 7/10<b<3/4.
 \tag{6}
\]

The standalone checker reconstructs these comparisons from (1) and (5),
not from decimal approximations. In particular

\[
 1+b-a<-1/10<0,\qquad 0<\det D\Phi=b<1.
 \tag{7}
\]

Thus the usual unit-disk Jury inequality fails even at a transient
state with an actual positive predecessor inside the physical image
interval.

## 3. An eigenvalue larger than five quarters

The characteristic polynomial of (4) is
`P(lambda)=lambda^2-a lambda+b`. By (6),

\[
 P(5/4)<25/16-(5/4)(37/20)+3/4=0.
\]

Since this monic polynomial tends to positive infinity to the right,
it has a real root strictly greater than `5/4`. Also `P(0)=b>0`
and `P(1)=1-a+b<0`, so its other root lies strictly between zero
and one. This is an expanding eigenvalue of this ONE transient
projective pair derivative, despite its determinant lying in `(0,1)`.

No invariant or periodic state is asserted. Local expansion at a
transient state neither proves nonconvergence nor contradicts local
attraction at the balanced fixed point. The result rules out using
pointwise unit-disk stability on the first history image as an assumed
global-convergence shortcut. It does not rule out a multistep estimate,
a different metric, deeper eventual restrictions or global two-row
convergence itself. No query, search, solver outcome or earlier frozen
artifact is changed.
