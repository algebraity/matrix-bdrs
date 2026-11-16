# Fixed-point-preserving positive Möbius mixtures and the exact variance gap

Agent2, 2026-11-16 UTC. Complete partial structural result before use.
This supplies a possible comparison device for the requested universal
two-row proof. It is not such a convergence proof.

## 1. Normalize the unique positive diagonal fixed point

The exact finite two-row class has

T(x)=a+sum_h b_h*x/(x+t_h), with a,b_h,t_h>0,

or T constant in the proportional-column case. The earlier complete
[Stieltjes proof](../stieltjes_diagonal_structure/PROOF.md) gives both
directions of this representation. For nonconstant T,

T(x)−xT'(x)=a+sum_h b_h*x²/(x+t_h)²>0.

Hence T(x)/x strictly decreases from infinity to zero on positive x,
so the intermediate value theorem gives its unique positive fixed
point s. Replacing x by s*x and T by T(s*x)/s preserves the scalar
recurrence and rho, as in the complete periodic-query scaling proof.
We may therefore discuss T with T(1)=1. This normalization is not a
claim that an arbitrary positive original start equals the fixed point.

The constant case is immediate and is not divided by below.

## 2. A convex combination of strictly positive Möbius components

Assume the finite representation has at least one positive term.
Set a0=T(0)=a. Since T(1)=1 and every term is positive,
0<a0<1. Put

\[
\nu_h=\frac{b_h}{1+t_h},\quad
w_h=\frac{\nu_h}{1-a_0},\quad
M_h(x)=a_0+(1-a_0)\frac{(1+t_h)x}{x+t_h}.
\]

Then w_h>0, sum_h w_h=1, and direct substitution proves

\[
T(x)=\sum_h w_h M_h(x),\qquad M_h(1)=1.                \tag{1}
\]

Each M_h has a strictly positive constant and one strictly positive
finite pole term. Thus it is genuinely a positive two-column
diagonal for the SAME prescribed rho, by the constructive Stieltjes
converse. No zero-entry boundary kernel is being introduced.
All components share the same fixed point and the same value a0 at
zero. Repeated poles merely produce identical components and may
be combined.

## 3. Exact nonlinear transition comparison

For any such diagonal U, let its two-row transition at positive x,y be

\[
F_U(x,y)=\frac{U(x)^2+\rho x^2 U'(x)+\rho y[U(x)-xU'(x)]}
                  {U(x)-xU'(x)+y[U'(x)+\rho]}.
\]

The denominator is positive for T and every M_h. Write d for the
denominator of F_T and d_h for that of F_(M_h). Linearity of U and
U' gives d=sum_h w_h*d_h>0. In the numerator all terms except U²
are linear. Therefore the EXACT identity is

\[
\boxed{d F_T(x,y)
=\sum_h w_h d_h F_{M_h}(x,y)
  -\left[\sum_h w_h M_h(x)^2-T(x)^2\right].}            \tag{2}
\]

The bracket is the finite variance
sum_h w_h*(M_h(x)−T(x))²≥0. Consequently, with positive weights
theta_h=w_h*d_h/d of total one,

\[
F_T(x,y)=\sum_h\theta_h F_{M_h}(x,y)
          -\frac{\operatorname{Var}_w(M_h(x))}{d}
\le\max_h F_{M_h}(x,y).                               \tag{3}
\]

At x=1 the variance is zero, so the full map is exactly the indicated
positive average of its common-fixed-point Möbius-component maps.
When x!=1 and at least two poles differ, the variance is strictly
positive. Indeed differentiating M_t(x) with respect to t gives
(1-a0)*x*(x−1)/(x+t)², which has a fixed nonzero sign for this x.
Thus distinct poles give distinct M values and a positive variance.

The sign of the gap in (2) does not depend on whether x is above or
below the fixed point. It therefore cannot by itself be interpreted
as movement toward the fixed point. No lower bound by the minimum
component map or comparison between whole trajectories is asserted.

## 4. What a future proof must still establish

Each positive Möbius component lies in the exactly solvable two-column
class, but F_T is not a fixed convex combination of their dynamics:
the weights theta depend on x,y, and the additional variance term
is present. A common-energy, ordered-envelope or other argument must
control both facts before component convergence could be transferred.
Ordinary switching among individually convergent maps is not assumed
safe.

The component representation and gap are finite positive real algebra.
They assert no periodic exclusion, invariant Lyapunov function,
universal two-row convergence, solver SAT/UNSAT or original failure.
A future formalization must bind its own complete scope before use
as a new verified production statement.
