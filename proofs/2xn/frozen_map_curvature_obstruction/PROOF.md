# A positive-Schwarzian diagonal does not give the needed frozen-map signs

Agent 4. Exact analytic calculation recorded 2026-11-16 02:52:07 UTC.
This is an applicability obstruction for one literature route, not
a failure of BDRS or of any source theorem.

Consider the positive kernel

\[
K=\begin{pmatrix}1&16\\1&1\end{pmatrix},\qquad
r=c=(1/2,1/2).
\]

Its exact row-ratio map has rho=1 and k=(1,16). Since a common
scaling of c cancels, its diagonal is

\[
T(x)=F(x,x)=\frac{2+17x}{17+32x}.
\]

It is increasing and concave, is bounded, and its Schwarzian is
identically zero because it is a nonconstant Möbius function.
Every scalar row update lies in (1/16,1).

Freeze the previous state at y=1/2. The weights
c_j(1+k_jy) are proportional to (3/2,9). Clearing their two
positive squared denominators gives the current-state map

\[
G(x):=F(x,1/2)
=\frac{262x^2+44x+7}{352x^2+224x+97}.
\]

At the interior current value x=1/8, direct exact differentiation gives

\[
G(1/8)=59/464,\qquad
G'(1/8)=450/841,\qquad
G''(1/8)=18800/24389>0,
\]

and

\[
\mathcal SG(1/8)
=\frac{G'''(1/8)}{G'(1/8)}
-\frac32\left(\frac{G''(1/8)}{G'(1/8)}\right)^2
=-800/27<0.
\]

Both the current state 1/8 and previous state 1/2 are inside the
positive attainable row-ratio interval. Thus this sign obstruction
does not rely on testing zero or a value outside the eventual state
interval. By continuity the strict signs hold on an open neighborhood
of that current state.

Consequently the current-state family G is not globally concave
increasing and does not have nonnegative Schwarzian, despite those
properties of T. A theorem requiring those properties of the actual
one-variable maps in a prescribed composition cannot be applied to
this family simply by checking the diagonal. The
[Sacker semigroup source](../../../references/2xn/sacker_2010_semigroups/metadata.md)
is an example of such a distinct framework; the
[2026 extension](../../../references/2xn/ryals_2026_sacker_revisited/metadata.md)
does not supply a proved BDRS conjugacy here.

For fixed current x, the map y ->F(x,y) is instead a positive
decreasing Möbius map. Treating x_k as prescribed periodic coefficients
would make the stride-two update a composition of such maps, but in
BDRS the same x_k are the unknown evolving states. Establishing a
stable response to externally fixed coefficients does not establish
stability of this coupled recurrence.

The kernel above has two columns and therefore converges by the
already certified theorem. The result only shows that this particular
shortcut from diagonal curvature to a one-dimensional composition
theorem is invalid. It does not contradict that theorem, rule out
other absolute-stability arguments, or settle arbitrary-column
two-row convergence.

The accompanying exact checker reconstructs G from the row moments
and differentiates a rational Taylor jet through order three using
only fractions. No symbolic-package assumption, floating point,
numerical differentiation or solver verdict is needed for the
certificate. The general applicability discussion remains analytic;
no full Lean check of this note is claimed.
