# Exact quadratic-field failures with distinct rows at every m≥23

Agent 2. Full analytic construction recorded **2026-11-16 04:36 UTC**.
It combines the optimized rational24 response basis with the established
constant-row absorption formula. Agent 4's full independent analytic
audit passed at **04:40 UTC**. Lean formalization of this family remains
pending. No numerical root search is used.

For every integer m≥23 there is a positive m-by-6 matrix with all m row
directions distinct, rational positive probability marginals, the same
positive rational original auxiliary start, exact least matrix-tail
period six, and largest cross-ratio **exactly2^64**. Its entries lie in
a real extension of the rationals of degree at most two.

## 1. A fixed invertible positive rational response basis

Use the frozen
[optimized24 witness](../../../results/24x6/reduced_crossratio_six_cycle/witness.json).
Its six seed lengths are (3,6,2,6,6,1), and the period-three and
period-two seeds are respectively (1,64,128) and (1,128). Its q,z,p,
six-by-six response matrix B, and positive weight vector w are rational,
with Bw=p, sum w=1. B is invertible. The source largest cross-ratio is
exactly2^64, attained by full-six-orbit rows11 and13 and columns4 and0.

Write C=B^-1 and N=||C||_infinity. The exact source calculation verifies
\[
N\,10^{-1000}<\tfrac14\min_\ell w_\ell.
\tag{1}
\]
It also verifies that for every pair of distinct columns the source
row-ratio range contains [1/4,4]. These are finite rational statements;
the response matrix can be recomputed from the displayed seed formulas.

Let U0=sum_even z_j, U1=sum_odd z_j, s=U0+U1 and d=U0−U1. Define
\[
t_2=((128-1)/(128+1))^2,\qquad
\eta(t)=\frac{t(s^2-d^2)}{s^2-td^2}.
\]
For this source U0≠U1. The inverse function is
\(f(a)=a s^2/[s^2-(1-a)d^2]\). It is increasing from [0,1) onto
[0,1), as proved in the
[period-two merging theorem](../../6columns/short_orbit_merging/PROOF.md).
Fix the positive rational number
\[
\theta_0=\frac{w_2}{w_2+3w_5},\qquad
\tau=f(\theta_0\eta(t_2))\in(0,t_2).
\tag{2}
\]
All constants in (1)–(2) are fixed independently of m.

## 2. Add exactly m−23 proper-period rows

Put k=m−23. If k=0 append no rows and put E=0. For k>0 use:

- k=1: one constant seed (1).
- k=2a≥2: the a distinct period-two seeds
  \((1,b_i)\), where \(b_i=1+\tau/(i+2)\), i=0,...,a−1.
- k=3+2a≥3: one period-three seed (1,2,4) and those a period-two seeds.

The selected list has exactly k rows. Divide the fixed total block mass
W=10^-1000 equally among its nonempty block list. Each unit-mass response
at z is a positive rational probability vector. Their weighted sum E
therefore has sum E=W and ||E||_infinity≤W. In the k=0 case its sum
and norm are zero instead.

Retain all six OLD seeds temporarily and solve the old basis exactly:
\[
w'=w-CE,\qquad Bw'=p-E.
\tag{3}
\]
Equation (1) gives |w'_ell−w_ell|<min w/4 whenever E≠0. Thus in every
case all six adjusted old weights are rational and positive, and
\[
\tfrac12w_\ell\le w'_\ell\le\tfrac32w_\ell.
\tag{4}
\]
The old and appended blocks together satisfy the exact interpolation
equation, and their total mass is one: sum the six coordinates, using
that every response column of B has mass one. No approximation of the
new weights or a nonlinear parameter solve occurs.

## 3. Absorb the old constant row after adjusting the weights

The old period-two block still has contrast t2; its adjusted weight is
w'_2. The old constant row has adjusted weight w'_5. Define
\[
\eta_* =\frac{w'_2}{w'_2+w'_5}\eta(t_2),\qquad
t_* =f(\eta_*),\qquad T=w'_2+w'_5.
\tag{5}
\]
Both weights are positive, so 0<t_*<t2<1. Replace precisely these three
old rows by the two cyclic rows with seed
\((1-\sqrt{t_*},1+\sqrt{t_*})\), each of mass T/2. The absorption
theorem proves their summed gradient is exactly the old period-two plus
constant gradient at z, and hence at every rotation of z. This removes
one row. The final row count is 24+k−1=m.

All updated weights, new proper seeds and t_* are rational. The only
possible new irrationality is the positive square root of t_*. Thus all
kernel and actual input entries belong to Q(sqrt(t_*)). This assertion
allows t_* to be a rational square; no nonsquare assumption is needed.

## 4. Every final row direction is distinct

The retained old period-three and full-six-orbit rows are unchanged
positive vectors and were already pairwise nonproportional. The new
absorbed two-orbit has genuine period two because t_*>0. It cannot be
proportional to a row of least cyclic period three or six.

It is also separated uniformly from every appended two-orbit. By (4),
\[
\frac{w'_2}{w'_2+w'_5}\ge\frac{w_2}{w_2+3w_5}=\theta_0.
\]
Monotonicity in (2)–(5) gives t_*≥tau. Therefore its larger coordinate
ratio obeys
\[
\frac{1+\sqrt{t_*}}{1-\sqrt{t_*}}
>1+2\sqrt{t_*}\ge1+2\tau
>1+\tau/2\ge b_i.
\tag{6}
\]
Each b_i>1 is distinct, and none can equal a reciprocal b_h^-1<1.
Thus every appended two-orbit direction differs from every other and
from the absorbed old two-orbit. A new three-orbit has max-entry/min-entry
ratio4, while the retained old three-orbit has ratio128; this invariant
under positive row scaling excludes proportionality. Different least
cyclic periods exclude all other comparisons. The old constant row was
removed, and a new constant row is added only when k=1. Hence all m
row directions are pairwise distinct.

## 5. Exact cross-ratio 2^64 and the actual original cycle

The appended rows have every coordinate ratio in [1/4,4]: for new
two-orbits, 1<b_i≤1+tau/2<3/2; the three-orbit uses 1,2,4. The source
row-ratio ranges already contain this interval. These rows do not enlarge
any source column-pair range.

Since t_*<t2, the absorbed two rows are positive convex combinations
of the two old normalized period-two rows. Explicitly normalize the old
seed to (1−sqrt(t2),1+sqrt(t2)) and use mixing coefficient
\((1+\sqrt{t_*/t2})/2\in(0,1)\), with the reverse coefficient on its
shift. A positive conic combination has its coordinate ratios between
the corresponding source row ratios. Thus replacing these rows and
removing the old constant cannot enlarge any source range either.
The final largest cross-ratio is at most2^64.

The source attaining full-six-orbit rows11 and13 remain unchanged and
positive, so their contrast at columns4 and0 is still2^64. The maximum
is therefore exactly2^64, independently of m.

All retained and added block lengths divide six and all within-orbit
row masses are equal. The new balance at z is the exact source balance
p. Therefore the
[generic original-algorithm construction](../seed_parameter_six_cycle/PROOF.md)
uses the SAME q,d=R^-1q,e=R^-2q and original start v^-1=d/e, actual input
M=K_new diag(d), and positive probability row masses specified above.
It gives for every n≥0
\[
X^{n+1}=\alpha\operatorname{diag}(r/(K_{\rm new}R^nz))
K_{\rm new}\operatorname{diag}(R^nq).
\]
The source q has six distinct rotational directions. Thus the actual
matrix tail has exact least period six and does not converge. Positive
column scaling preserves all row distinctions and the exact cross-ratio.

This is an exact structured extension of the certified six-cycle
mechanism, not a claim of attracting or uniform-row failure. The m=23
case is the existing optimized constant absorption. The construction
does not lower the smallest known failing row count18. Full family Lean
certification and nonlinear robustness at these centers are separate.


A simpler construction for every m≥24 is now available in the
[rational two-moment family](../rational_two_moment_extensions/PROOF.md).
It avoids both the basis inverse and the square root and supplies
explicit integer inputs at the same exact cross-ratio. The present
alternative proof remains valid, with Agent 4's full analytic audit
passing at 04:40 UTC; its planned concrete implementation is superseded
by that simpler family. The existing m=23 square-root endpoint remains
separate.
