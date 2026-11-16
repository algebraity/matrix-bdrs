# Common-root two-atom decomposition of the actual scalar map

Agent2, 2026-11-16 UTC. Complete structural proof before calibration or
use. This decomposes the physical column measure, rather than the
ordinary diagonal map. Independent review and specialized Lean binding
remain separate. It proves no global two-row convergence or periodic
failure.

## 1. Fix the physical balanced state

Let the physical column ratios and masses satisfy `k_j,c_j>0`, with
`R=sum_j c_j>0`, and let `rho>0`. The actual two-row scalar transition is

\[
 F_c(x,y)=\rho\frac{N_c(x,y)}{D_c(x,y)},\qquad
 N_c=\sum_j c_j\frac{1+k_jy}{(1+k_jx)^2},\quad
 D_c=\sum_j c_jk_j\frac{1+k_jy}{(1+k_jx)^2}.
 \tag{1}
\]

Both sums are strictly positive at positive `x,y`. Its unique positive
diagonal fixed point `s` is supplied by the
[secular equation](../secular_operator_form/PROOF.md). Equivalently,

\[
 \sum_j c_j h_j=0,\qquad
 h_j=\frac{k_js-\rho}{1+k_js}.
 \tag{2}
\]

Indeed `s D_c(s,s)=rho N_c(s,s)` gives (2) after cancellation of one
positive denominator. Equation (2) is a linear balance condition on
the physical masses for the same `s` and `rho`.

Partition the support into `L={j:h_j<0}`, `U={j:h_j>0}`, and
`Z={j:h_j=0}`. If either L or U is empty, (2) and positivity of the
masses imply that both are empty. Then every `k_j=rho/s`, and (1) is
the constant map `F_c=s`. In what follows L and U are nonempty.

## 2. An exact positive decomposition of the masses

Define positive numbers

\[
 a_i=-c_i h_i\quad(i\in L),\qquad
 b_j=c_j h_j\quad(j\in U),\qquad
 M=\sum_{i\in L}a_i=\sum_{j\in U}b_j>0.
\]

For every pair `(i,j) in L times U`, set

\[
 \tau_{ij}=a_i b_j/M,
 \qquad m_{ij,i}=\tau_{ij}/(-h_i),
 \qquad m_{ij,j}=\tau_{ij}/h_j.
 \tag{3}
\]

These are strictly positive masses on the two ORIGINAL ratio values
`k_i<rho/s<k_j`. They satisfy exact balance

\[
 m_{ij,i}h_i+m_{ij,j}h_j=0.
 \tag{4}
\]

Moreover their sum recovers each original mass:

\[
 \sum_{j\in U}m_{ij,i}
 =\frac{a_i}{-h_i M}\sum_{j\in U}b_j=c_i,
 \qquad
 \sum_{i\in L}m_{ij,j}=c_j.
 \tag{5}
\]

For each `j in Z`, retain the singleton mass `c_j` on `k_j=rho/s`.
Equations (5) give an exact sum of positive two-atom balanced measures
and balanced singleton measures equal to the entire original physical
measure. Repeated original ratio values cause no difficulty; they may
first be grouped or left as separate positive entries.

Every two-atom component therefore has the SAME diagonal fixed point
`s` and SAME row ratio `rho`. Every singleton component is the constant
map `s`. No boundary mass or zero kernel entry is introduced. The total
mass of a component need not equal R, but multiplying all its masses
by a positive constant preserves its scalar transition. Thus each
component may also be normalized to probability masses if desired.

## 3. Exact convex averaging of the actual transitions

Index all the components just constructed by `alpha`. For each component
use its positive masses in (1), writing `N_alpha,D_alpha,F_alpha`.
Linearity in the column masses and the exact decomposition imply

\[
 N_c=\sum_\alpha N_\alpha,\qquad
 D_c=\sum_\alpha D_\alpha.
\]

Consequently, at every positive pair `(x,y)`,

\[
 \boxed{F_c(x,y)=\sum_\alpha w_\alpha(x,y)F_\alpha(x,y)},
 \qquad
 w_\alpha=D_\alpha/D_c>0,\quad\sum_\alpha w_\alpha=1.
 \tag{6}
\]

In particular the full update lies between the smallest and largest
component updates at this SAME incoming state. This is an exact convex
identity, with no variance defect. It is distinct from the earlier
[decomposition of the ordinary diagonal](../fixed_point_mobius_mixtures/PROOF.md),
where the nonlinear transition of a diagonal mixture has an additional
variance term. The present components are physical two-column models
whose poles straddle the balancing threshold; they need not share an
endpoint value at zero or infinity.

Equation (6) is pointwise. Its weights depend on the incoming state,
while the original component measures and their positive sum are fixed.
It does not identify a full orbit with an orbit of one component.

One legitimate conditional lifting principle is the following. Suppose
a common real function `E(z,x)` is convex in its first argument and,
for every component at a given positive pair, satisfies
`E(F_alpha(x,y),x)<=E(x,y)`. Finite convexity applied to (6) then gives
`E(F_c(x,y),x)<=E(x,y)`. This is an implication only: existence of such
a common E has not been established.

## 4. Why convergence of all two-column components is insufficient

Even a common local positive quadratic energy for ALL common-root
two-column models is impossible. This cautions against replacing the
fixed physical decomposition by arbitrary switching.

Take `rho=1`, equal column masses `1/2,1/2` and ratios `(a,1/a)` for
`0<a<1`. Every such model has the same fixed point `s=1`. In logarithmic
current-first pair coordinates `(t,u)`, its derivative at `(0,0)` is

\[
 A_\mu=\begin{pmatrix}2\mu&-\mu\\1&0\end{pmatrix},
 \qquad \mu=\left(\frac{1-a}{1+a}\right)^2.
 \tag{7}
\]

For completeness, the physical Bernoulli mean at `t=0` is `1/2`.
Its derivative is `a/(1+a)^2`, so
`mu=1-4a/(1+a)^2`. The exact log momentum identity gives the two
first-row derivatives `2mu,-mu`, proving (7).

Use `a_H=1/19` and `a_L=9/11`, giving
`mu_H=81/100` and `mu_L=1/100`. Direct rational multiplication gives

\[
 \operatorname{tr}(A_{\mu_H}^2 A_{\mu_L})=-80757/62500,
 \qquad
 \det(A_{\mu_H}^2 A_{\mu_L})=6561/1000000.
\]

The characteristic polynomial evaluated at `-1` is

\[
 1+\operatorname{tr}+\det=-285551/1000000<0.
 \tag{8}
\]

It tends to positive infinity on the negative real half-line, so it
has a real root less than `-1`. If one positive definite quadratic
form P satisfied `A_mu^T P A_mu<=P` for both these matrices, their
three-step product would have the same inequality. Applying it to a
real eigenvector for that root contradicts its modulus greater than
one. Thus no such common P exists.

The same argument excludes a common twice continuously differentiable
local energy with a strict minimum and positive definite Hessian,
nonincreasing for both maps: its second-order Taylor terms would give
exactly those two quadratic inequalities. This says nothing about
energies depending on the full fixed physical measure, energies with
degenerate leading order, or a multistep argument retaining that data.

The switched product is NOT the derivative of one fixed BDRS kernel
iterated three times. It asserts no nonlinear switched periodic orbit,
no two-row original counterexample and no failure of the established
two-column convergence theorem.

## 5. Scope and finite calibration

The positive decomposition (3) and actual averaging (6) hold for every
finite positive two-row model, at its own common balanced state and
every positive incoming pair. They reduce linear-in-measure pointwise
questions to balanced one- and two-atom components. They do not transfer
component convergence through arbitrary time-dependent averages.

The standalone exact checker reconstructs the original masses, each
component balance and the full numerator/denominator/update identities
on rational fixtures. Some use column ratios, masses and incoming states
from earlier energy controls, with rho explicitly recalibrated to the
chosen rational fixed point; no old energy sign is transferred. It also
checks the two exact physical slopes and the switched
matrix polynomial in (7)-(8). These are finite algebra controls, not
numerical evidence of convergence or divergence. No solver, existing
query, kernel or frozen earlier proof is changed.
