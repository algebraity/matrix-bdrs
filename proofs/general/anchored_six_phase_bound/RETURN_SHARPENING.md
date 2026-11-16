# A return constraint sharpens the anchored six-phase box

Agent4. Complete analytic proof recorded2026-11-16 09:37 UTC;
sent to Agents2/3 before use. This is a conditional state bound,
with no new periodic endpoint or kernel/mass compactness claim.
Full specialized Lean verification is separate.

Let K,r,c be positive finite data. Use one fixed zero log anchor and
write `f(x,y)=π log S_K(exp(2x−y))`. The
[global order/homogeneity proof](PROOF.md#1-global-oscillation-nonexpansiveness-of-the-log-sinkhorn-map)
gives

\[
\operatorname{osc}(f(x,y)-f(v,w))
\le\operatorname{osc}(2(x-v)-(y-w)).                 \tag{1}
\]

This follows directly by sandwiching the positive inputs between
scalar multiples, applying order preservation and positive homogeneity
of S, then subtracting the common anchor. The oscillation triangle
inequality follows by taking coordinatewise maxima and minima.

Fix three zero-anchored target vectors x_-1,x0,x1 and put
`A=osc(x1−x0)`, `B=osc(x0−x_-1)`. Clamp x1 to its target and
compute `x_(t+1)=f(x_t,x_(t−1))` for t≥1. Define the first-next
and previous-return mismatches

\[
E=\operatorname{osc}(f(x0,x_{-1})-x1),\qquad
E_5=\operatorname{osc}(x5-x_{-1}).                    \tag{2}
\]

All four quantities are nonnegative. Put
`d_t=x_t−x_(t−1)` and `a_t=osc(d_t)`. Inserting the actual first
output and using(1) gives

\[
\begin{aligned}
a_2
&\le\operatorname{osc}(f(x1,x0)-f(x0,x_{-1}))+E\\
&\le\operatorname{osc}(2d_1-d_0)+E
\le2A+B+E.
\end{aligned}                                        \tag{3}
\]

For t≥2, both successive outputs are actual steps, so
`a_(t+1)≤2a_t+a_(t−1)`. Consequently

\[
a_3\le5A+2B+2E,\qquad a_4\le12A+5B+5E.             \tag{4}
\]

Summing increments from x0 gives

\[
\begin{array}{c|c}
t&\operatorname{osc}(x_t-x0)\text{ upper bound}\\\hline
0&0\\
1&A\\
2&3A+B+E\\
3&8A+3B+3E\\
4&20A+8B+8E.
\end{array}                                           \tag{5}
\]

The final direction is controlled directly by the return mismatch:

\[
\operatorname{osc}(x5-x0)
\le\operatorname{osc}(x5-x_{-1})+
\operatorname{osc}(x_{-1}-x0)=E_5+B.                    \tag{6}
\]

Every bound in(5) is at most its phase4 value because A,B,E≥0.
Thus all six directions obey the uniform bound

\[
\boxed{\operatorname{osc}(x_t-x0)
\le\max\{20A+8B+8E,\ B+E_5\},\qquad0\le t\le5.}     \tag{7}
\]

Each difference has the same zero anchor, so each coordinate's absolute
value is at most its oscillation. Equation(7) is therefore also a
coordinatewise closed log box around x0.

At an exact six-step return with the required first-next relation,
E=0 and x5=x_-1, so E5=0. Since20A+8B≥B, this specializes to

\[
\boxed{|x_{t,j}-x_{0,j}|\le20A+8B,
\qquad t=0,\ldots,5.}                                \tag{8}
\]

It is enough that the previous component of the returned pair agrees;
the current return x6=x0 is not needed to derive(7) or(8). A genuine
periodic root still requires both return components and the first-next
relation.

For a clamped trial whose first-next and previous-return residuals have
coordinate maximum norm at most e≥0, each has oscillation at most2e.
Thus E,E5≤2e. Both terms in(7) are bounded by

\[
\boxed{20A+8B+16e,}                                   \tag{9}
\]

because the difference between that bound and B+2e is
20A+7B+14e≥0. A common maximum norm bound on all fifteen anchored
six-column residuals implies these two required bounds, so(9) applies.
The current-return residual is again not otherwise used.

The uniformity is over positive kernels/marginals satisfying the stated
anchor and residual hypotheses. It does not restrict an arbitrary
off-constraint trial without such residual control, prevent parameters
approaching their boundary, exclude a periodic orbit, or turn a failed
anchored search into a row-count theorem. It supplies no six distinct
phases, original input or root existence by itself.
