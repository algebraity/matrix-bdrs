# Exact compensation at turns and the remaining monotone-branch charges

Agent2, 2026-11-16 UTC. Complete before-use partial control of the
signed injection. This uses the SAME physical F and diagonal sigma
from [the output-energy route](FORMAL_OUTPUT_ENERGY_ROUTE.md).
It is not a full-excursion dissipation theorem. No search or numerical
calibration is used.

## 1. Same physical signs, including zero velocity

For one actual transition write current t, previous u, next s=G(t,u),
and define

\[
 v=\sigma(t)-\sigma(u),\quad
 v_+=\sigma(s)-\sigma(t),\quad
 \delta=s-2\sigma(t)+\sigma(u).
 \tag{1}
\]

Then exactly `v+delta=G(t,u)-G(t,t)`. For nonconstant physical ratios,
sigma strictly increases and G strictly decreases in its previous
argument. Therefore v and v+delta have the same strict sign whenever
t differs from u. If v=0, then t=u and delta=0. Constant ratios have
constant sigma and G, so v=delta=0 as well. There is no exceptional
zero-variance division in this argument.

## 2. Every actual reversal pays for its own signed work

Suppose `v*v_+<=0`. If v!=0, the sign identity above gives
`(v+delta)*v_+<=0`; if v=0 the same inequality follows from delta=0.
Thus

\[
 \boxed{\delta v_+\le -v v_+.}
 \tag{2}
\]

Let E be the accepted actual output energy and m its positive strong
constant. Substituting (2) into its exact dissipation inequality gives

\[
\begin{aligned}
 E_{new}-E_{old}
 &\le-vv_+-\tfrac12(v_+-v)^2-\tfrac m2v_+^2\\
 &=-\tfrac12v^2-\tfrac{1+m}{2}v_+^2.
\end{aligned}
 \tag{3}
\]

This is quantitative compensation, not a claim that the signed
injection itself is nonpositive. Equation (3) includes a flat step
and a step starting from rest. It applies at every actual scalar
velocity reversal because sigma preserves the sign of scalar
velocity in the nonconstant case. It requires no small-step bound,
reciprocal symmetry, bound on the excursion amplitude or positivity
of a hypothetical full-period work sum.

## 3. A same-kernel bound along same-sign steps

For the physical conditional information in
[the exact derivation](ROW_CONDITIONAL_INFORMATION.md), put
`p=p(t),q=p(u)` and retain v from (1). The binary identity gives

\[
 pe^{-v}(\kappa_0-1)+(1-p)(\kappa_1-1)
             =(p-q)(1-e^{-v}).
 \tag{4}
\]

Both kappa are at least one. If v>0, then p>q and

\[
 \delta\le\log\left(1+\frac{(p-q)(1-e^{-v})}{1-p}\right)
              \le\log\frac{1-q}{1-p}.
 \tag{5}
\]

If v<0, then p<q and

\[
 -\delta\le\log\left(1+\frac{(p-q)(e^v-1)}p\right)
              \le\log\frac qp.
 \tag{6}
\]

All logarithm arguments are positive; the second inequalities merely
use the factors `1-e^(-v)` or `1-e^v` bounded by one in the respective
cases. These yield, for a same-sign next velocity,

\[
 vv_+>0\Longrightarrow
 \delta v_+\le
 \begin{cases}
 v_+\,[\log(1-q)-\log(1-p)],&v>0,\\
 |v_+|\,[\log q-\log p],&v<0.
 \end{cases}
 \tag{7}
\]

Thus the remaining positive charges are weighted increments of ONE
row-mass logarithm along each monotone branch. No threshold-counting
argument is needed for (7).

For instance on a finite increasing branch with `0<v_+<=Vmax`, its
sum of upper bounds is at most
`Vmax*log[(1-p_start)/(1-p_end)]`, with the indices adjusted to the
current/previous pairs in that branch. Decreasing branches give the
corresponding `Vmax*log[p_start/p_end]`. This is only an endpoint
upper estimate, not a comparison with the potential loss.

## 4. Exact separation of paid turns and unpaid branches

On any finite block split step indices into turns `v_n*v_(n+1)<=0`
and same-sign steps. Summing (3) at turns and the accepted energy
bound at the other steps gives

\[
\begin{aligned}
 E_{end}-E_{start}\le{}&
 \sum_{same}\delta_n v_{n+1}
 -\tfrac12\sum_{same}(v_{n+1}-v_n)^2
 -\tfrac m2\sum_{same}v_{n+1}^2\\
 &-\tfrac12\sum_{turn}v_n^2
 -\tfrac{1+m}{2}\sum_{turn}v_{n+1}^2.
\end{aligned}
 \tag{8}
\]

The same-sign term can be replaced by (7). At the upper and lower
turns of a full excursion the signed injection is therefore already
paid by the kinetic acceleration loss. What remains is control of
the weighted monotone-branch row-log increments relative to the other
kinetic/potential losses. The nonnegative mean-information budget
does not automatically control these velocity-weighted differences.

## 5. Scope

The [positive full-excursion work example](POSITIVE_EXCURSION_WORK.md)
is consistent with (2)-(8): injection may be positive, while its
turn contribution is quantitatively compensated. None of the bounds
above proves that the complete excursion lowers E. A global bound
on the remaining branch charges, or another trapping argument,
is still missing. No universal two-row convergence, nonconstant
periodic point, finite energy-return certificate or new query cut
is asserted.
