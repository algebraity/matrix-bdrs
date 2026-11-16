# Generic scalar order properties allow an exact seven-cycle

Agent 4. Exact construction recorded 2026-11-16 02:33:29 UTC.
This is an abstract scalar-map obstruction, not a Sinkhorn or BDRS
matrix counterexample. No claim of literature priority is made.

## 1. Why this distinction matters

The new two-row period-four and period-five proofs use previous-state
antitonicity, strict increase of yF(x,y), and a monotone diagonal map
T(x)=F(x,x) pulling toward its unique fixed point. The map constructed
here satisfies all these properties, has image in a fixed compact
positive interval,
is strictly increasing in its current state, contracts area, and has
a locally attracting fixed point with the actual BDRS local derivative
relation (2mu,-mu). Nevertheless it has an exact nonconstant seven-cycle.

Consequently those generic properties alone cannot establish global
two-row convergence. Any such proof must use further structure of the
actual matrix-derived Stieltjes sums.

## 2. Exact finite data

Let beta=99/100 and choose the seven distinct temporal log states

\[
(t_0,\ldots,t_6)=(100,54,-32,-94,-85,-12,70).
\]

Define values at those states by

\[
g(t_k)=t_{k+1}-\beta(t_k-t_{k-1}),                    \tag{1}
\]

with indices modulo seven. Explicitly these values in temporal order are

\[
(2430,1354,-886,-2362,-2091,-227,1882)/100.
\]

Also prescribe g(-1)=-99/100, g(0)=0, g(1)=99/100.
Define g on [-94,100] by affine interpolation through the sorted
ten data points. Continue g beyond either endpoint with slope 1/4.

The successive slopes in increasing argument order are exactly

\[
\frac{271}{900},\quad\frac{241}{1060},\quad
\frac{659}{2000},\quad\frac{32}{275},\quad
\frac{99}{100},\quad\frac{99}{100},\quad
\frac{251}{1060},\quad\frac{33}{100},\quad
\frac{137}{750}.                                    \tag{2}
\]

All slopes, including the exterior slope, are strictly between zero
and one. Thus g is continuous and strictly increasing; g(t)-t is
strictly decreasing, vanishes only at zero, and

\[
t<g(t)<0\ (t<0),\qquad 0<g(t)<t\ (t>0).
\]

On [-1,1], it is exactly g(t)=beta t.

## 3. A bounded strictly increasing saturation

Define the continuously differentiable scalar function

\[
\mathcal C(v)=
\begin{cases}
-100-\dfrac{-v-100}{1+(-v-100)},&v<-100,\\
v,&-100\le v\le100,\\
100+\dfrac{v-100}{1+(v-100)},&v>100.
\end{cases}
\]

It is strictly increasing, has derivative in (0,1], and has image
(-101,101). It fixes every v in [-100,100], preserves the sign,
and satisfies |C(v)|≤|v|. Its derivative agrees at both junctions.

Define the two-input log map and its positive-coordinate version by

\[
f(t,u)=\mathcal C\big(g(t)+\beta(t-u)\big),\qquad
F(x,y)=\exp f(\log x,\log y).
\]

The positive map has image in (exp(-101),exp(101)), independently
of both input states.

## 4. Every generic order property holds

For fixed t, f is strictly decreasing in u. Since C is nondecreasing
and 1-Lipschitz, if u<v then

\[
-\beta(v-u)\le f(t,v)-f(t,u)<0.
\]

Hence u+f(t,u) is strictly increasing: its increment is at least
(1-beta)(v-u)>0. Exponentiating shows that F(x,y) is decreasing
in y and yF(x,y) is strictly increasing in y.

For fixed u, g(t)+beta t-beta u is strictly increasing in t, so f
and F are strictly increasing in the current-state argument.
The diagonal log map is C(g(t)), strictly increasing and pulling
toward zero. Thus T(x)=F(x,x) has the unique fixed point one and

\[
x<T(x)<1\ (0<x<1),\qquad 1<T(x)<x\ (x>1).
\]

Where derivatives exist, put h=C'(g(t)+beta(t-u)) in (0,1].
The current-first state map (t,u) -> (f(t,u),t) has derivative

\[
\begin{pmatrix}h(g'(t)+\beta)&-h\beta\\1&0\end{pmatrix}.
\]

Its determinant is h beta in (0,99/100], so it contracts ordinary
log-coordinate area wherever differentiable. In fact every such
Jacobian is strictly Schur stable: its determinant is below one,
the characteristic polynomial at 1 is 1-hg'(t)>0, and at -1 it
is 1+h g'(t)+2h beta>0. These three elementary quadratic conditions
put its two roots inside the unit disk.

Near (0,0), saturation is inactive and g(t)=beta t, so

\[
f(t,u)=2\beta t-\beta u.
\]

The fixed-point derivative therefore has exactly the BDRS relation
(2mu,-mu) with mu=99/100. A direct local certificate is

\[
E(t,u)=t^2-2\beta tu+\beta u^2
=(1-\beta)t^2+\beta(t-u)^2>0\quad((t,u)\ne0).
\]

On the linear neighborhood, E(f(t,u),t)=beta E(t,u). A sufficiently
small ellipsoid lies in that neighborhood and is forward invariant,
proving geometric local attraction directly. Its characteristic
roots are also conjugate with modulus sqrt(beta)<1.
No differentiability at the distant interpolation knots is needed.

## 5. The exact nonconstant seven-cycle

By (1), g(t_k)+beta(t_k-t_{k-1})=t_{k+1}. Every t_{k+1}
lies in [-100,100], where C is the identity. Therefore

\[
f(t_k,t_{k-1})=t_{k+1}
\]

holds exactly for every k modulo seven. The seven states are distinct,
so exp(t_k) is a nonconstant positive cycle of minimal period seven.
All finite data and slopes are rational and checked without numerical
trigonometry or a solver in the accompanying standalone checker.

This construction was prompted by the heavy-ball analogy discussed in
the primary [October 2026 preprint metadata](../../../references/general/fotopoulos_2026_one_dimensional_heavy_ball/metadata.md).
No theorem or example from that paper is assumed: the finite data,
interpolation, saturation and exact recurrence are explicitly proved here.

## 6. Scope

The constructed F is not asserted to have the rational Stieltjes form
of a two-row Sinkhorn map, nor to be realizable by any positive matrix.
Its piecewise affine g has corners. The result is a precise limitation
of the listed generic order/area/local-stability hypotheses. It does
not give a BDRS failure, settle two-row convergence, or preclude a
stronger argument using concavity or the moment structure of the actual
diagonal map. Full formal verification remains a separate obligation.
