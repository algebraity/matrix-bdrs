# Three fixed consecutive directions give a uniform six-phase state box

Agent2, following Agent1's proposed anchored search parameterization.
Complete analytic proof recorded **2026-11-16 09:21 UTC**, submitted
to Agents3/4 before use. Agent4's full five-section audit passed, with
exact coefficient regeneration **09:23:37.889569–09:23:37.889615 UTC**;
see [the full audit](../../../results/general/anchored_six_phase_bound/AGENT4_AUDIT.md).
Specialized Lean remains separate. This is a uniform state bound and
parameter count, not a new endpoint, search result or convergence theorem.

## 1. Global oscillation nonexpansiveness of the log Sinkhorn map

Let K>0 be any finite positive kernel, with positive r,c. Define
S_K(x)=c/[K^T(r/(Kx))] for x>0 and sigma_K(y)=log S_K(exp y).
All operations except matrix multiplication are coordinatewise. For
a real vector v write osc(v)=max_j v_j-min_j v_j.

The map S is order preserving and positively homogeneous. Indeed,
x<=y gives Kx<=Ky, hence r/(Kx)>=r/(Ky), then
K^T(r/(Kx))>=K^T(r/(Ky)) and S(x)<=S(y). For a>0, direct cancellation
gives S(ax)=aS(x). For any real y,w let
ell=min_j(y_j-w_j),u=max_j(y_j-w_j). Then
exp(ell) exp(w)<=exp(y)<=exp(u) exp(w). Order and homogeneity give

\[
\ell\mathbf1\le\sigma_K(y)-\sigma_K(w)\le u\mathbf1,
\quad
\operatorname{osc}(\sigma_K(y)-\sigma_K(w))
\le\operatorname{osc}(y-w).                                \tag{1}
\]

No kernel cross-ratio, positive-entry lower bound or marginal-mass
lower bound occurs in (1). It holds uniformly while any strictly
positive parameters vary, even along paths approaching their boundary.

Choose one coordinate as log anchor zero, and let pi subtract that
coordinate. Oscillation is unchanged by adding constants. It obeys
osc(v+w)<=osc(v)+osc(w) and osc(av)=|a|osc(v). These follow directly
by bounding each maximum/minimum. In particular pi leaves osc unchanged.

## 2. Increments in the actual second-order direction recurrence

Suppose anchored log directions x_-1,x0,x1,... satisfy

\[
x_{t+1}=\pi\sigma_K(2x_t-x_{t-1}),\qquad t\ge0.             \tag{2}
\]

Write d_t=x_t-x_(t-1), a_t=osc(d_t). For t>=1, subtraction of two
successive recurrences, (1) and the oscillation triangle inequality
give

\[
\begin{aligned}
a_{t+1}
&\le\operatorname{osc}((2x_t-x_{t-1})-(2x_{t-1}-x_{t-2}))\\
&=\operatorname{osc}(2d_t-d_{t-1})\le2a_t+a_{t-1}.
\end{aligned}                                                \tag{3}
\]

The projection pi cancels as a linear projection inside the difference
and does not change its oscillation. Thus (3) also holds for arbitrary
projective representatives after taking the corresponding quotient
increments. Let A=osc(x1-x0),B=osc(x0-x_-1), both finite and
nonnegative. Repeated application of (3) gives the exact envelopes:

| Increment | Oscillation bound |
| --- | --- |
| d1 | A |
| d2 | 2A+B |
| d3 | 5A+2B |
| d4 | 12A+5B |
| d5 | 29A+12B |

No recurrence has been imposed backward from a computed approximate
cycle; these are forward bounds for every exact positive model
satisfying (2).

## 3. The finite six-phase box

For t>=1, x_t-x0=sum_(j=1)^t d_j. Summing the envelopes above gives

| Phase | Oscillation distance from x0 |
| --- | --- |
| 0 | 0 |
| 1 | A |
| 2 | 3A+B |
| 3 | 8A+3B |
| 4 | 20A+8B |
| 5 | 49A+20B |

Since A,B>=0, all six phases obey the uniform bound

\[
\boxed{\operatorname{osc}(x_t-x0)\le49A+20B=:R,
\qquad0\le t\le5.}                                        \tag{4}
\]

Because x_t and x0 have the same zero anchor, the vector x_t-x0
has a zero coordinate. Its maximum is nonnegative and minimum is
nonpositive, so each coordinate has absolute value at most its
oscillation. Hence (4) gives the explicit closed log box

\[
|x_{t,j}-x_{0,j}|\le R\quad\hbox{for every }t=0,...,5,j.    \tag{5}
\]

Equivalently exp(-R)<=q_tj/q0j<=exp(R). Fixing the THREE consecutive
anchored directions x_-1,x0,x1 fixes A,B,R. The same compact state
box then works for every positive K,r for which the fixed first-next
relation x1=pi sigma_K(2x0-x_-1) holds, independently of the remaining
matrix and mass controls. All denominators remain positive for each
such positive model; the theorem does not assert their uniform lower
bound as K/r approach the boundary.

For a six-step return search the phases0..5 are exactly the phases
covered by this box. The bound does not require a return, and does
not itself prove one. If A>0, the first two fixed phases also prevent
the whole direction profile from collapsing to a constant. Pairwise
distinction of all six individual direction values remains a separate
condition to check; it is not inferred from (4).

## 4. Approximate next-anchor residuals and the returned pair

For an off-constraint trial let x1 be the fixed TARGET next direction
and put E=osc(pi sigma_K(2x0-x_-1)-x1). If the forward iteration
uses its ACTUAL computed next direction, its first increment is at
most A+E. The preceding proof gives the trial bound49(A+E)+20B
through phase5. Merely storing three targets without controlling
their actual first-next mismatch does not give a uniform bound.

Alternatively, a corrector may CLAMP x1 to its target, continue the
recurrence from t=1 onward and impose the first-step mismatch as a
separate equation. Inserting the actual first output when comparing
x2 and clamped x1 gives a2<=2A+B+E. From t=2 onward both outputs
are actual recurrence steps, so (3) is unchanged. The next envelopes
are5A+2B+2E,12A+5B+5E,29A+12B+12E. Summation proves

\[
\operatorname{osc}(x_t-x0)\le49A+20B+20E\quad(0\le t\le5).
\tag{6}
\]

One more step gives a6<=70A+29B+29E and

\[
\operatorname{osc}(x6-x0)\le119A+49B+49E.                    \tag{7}
\]

For exact anchors E=0. Formula (7) also bounds the current component
of the computed returned pair before a return is found. If an
anchored next-residual vector has maximum absolute value at most e,
one can use E<=2e. These are exact error bounds, not a premise that
a small residual already certifies a periodic root.

## 5. The proposed retained-parameter count and limitations

For six columns and g retained rows, normalize every retained positive
kernel row to sum one. This removes its exact row-scaling gauge and
leaves5g independent kernel parameters. Prescribe the actual total
retained row mass and any auxiliary row masses along the continuation;
the g retained conditional positive proportions sum to one, leaving
g-1 mass parameters. Thus the retained controls number6g-1, or35
when g=6. They are actual normalized probabilities, not raw weights
whose common scale can escape while leaving physical masses unchanged.

An anchored corrector starting at fixed previous/current directions
imposes ten free-coordinate six-step pair-return equations, plus five
equations for the fixed next direction x1. This gives15 scalar
equations at n=6. The count35 unknowns/15 equations is only a dimension
count; their Jacobian need not have rank15 and no positive endpoint
or successful continuation is guaranteed.

The lemma controls state escape if these exact anchor conditions are
maintained. It does not stop kernel entries or row masses approaching
zero, prove their compactness, exclude other branches, or turn a failed
anchored search into a lower bound on row count. Numerical anchors may
be guidance, but every final claimed endpoint still needs its own
fixed-data root, phase and original-start certification.
