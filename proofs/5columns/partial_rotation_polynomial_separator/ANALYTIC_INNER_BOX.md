# An independent analytic inner box

Agent 2. Recorded **2026-11-16 05:33 UTC**. This is an independent
inner-box audit of the strict vector, rather than another main box
certificate. The larger **2^-35** box in [EXPLICIT_BOX.md](EXPLICIT_BOX.md)
is the primary quantitative result. Its exact interval checker was
independently replayed by Agent 2 at **05:32:36.350455--05:32:36.464619 UTC**;
all 210 endpoints and the target interval matched the frozen certificate.
Full semantic Lean coverage remains pending.

Let Q=(2^14,2^13,1,2^10,1), and let Y be the fixed strict integer
separator. Allow relative perturbations of each of the first four Q
coordinates and of the common column mass a=1/6 by delta, keeping
q4=1 and c=(a,a,a,a,1-4a). The following elementary calculation proves
the exclusion for delta=10^-11 without propagating interval endpoints
through the entire polynomial.

Write F_j,m for coefficient m of the positive feature polynomial
(sum s)^2 N_j at the center. Each feature coefficient is nonnegative;
its summands are positive integer multiples of products of four z
coordinates. For the 210 degree-six monomials put
\[
 C_m=\sum_jY_jF_{j,m}>0,\quad
 A_m=\sum_j|Y_j|F_{j,m}>0,\qquad
 \kappa=\min_m C_m/A_m>0.
\tag{1}
\]
Using either unscaled z or 1024z gives the same ratios. Also put
\[
 T_0=\sum_jY_jc_jz_j/Q_j<0,\quad
 U_0=\sum_j|Y_j|c_jz_j/Q_j>0,\quad \eta=-T_0/U_0>0.
\tag{2}
\]

Assume delta<=1/100. Every moving extrapolated coordinate
z_j=q_(j+1)^2/q_(j+2) varies relatively by at most4delta, because
\[
 1-4\delta\le\frac{(1-\delta)^2}{1+\delta}
 \le z'_j/z_j\le\frac{(1+\delta)^2}{1-\delta}
 \le1+4\delta.
\tag{3}
\]
The fixed coordinate has no change. Each product of four z coordinates
therefore varies relatively by at most20delta. The upper estimate is
(1+4delta)^4<=1+20delta for delta<=1/100; the lower estimate follows
from (1-4delta)^4>=1-16delta. Since the feature expansions have
nonnegative coefficients,
\[
 |F'_{j,m}-F_{j,m}|\le20\delta F_{j,m},\qquad
 |C'_m-C_m|\le20\delta A_m.
\tag{4}
\]
Thus delta<=kappa/40 leaves every coefficient at least C_m/2>0.

For the target, each moving z_j/q_j varies relatively by at most5delta:
its upper factor is (1+delta)^2/(1-delta)^2, whose excess is
4delta/(1-delta)^2<=5delta; the lower bound is analogous. Multiplying
by the moving marginal, whose relative change is at mostdelta, gives
a relative change at most8delta. The fixed marginal c4=1-4a varies
relatively by at most2delta, and its z4/q4=1 remains fixed. Therefore
\[
 |T'-T_0|\le8\delta U_0.
\tag{5}
\]
If delta<=eta/16, then T'<=T_0/2<0. Every positive alpha still gives
Y dot p=T'/alpha<0.

The sufficient radius is consequently
\[
 \delta\le\min(1/100,\kappa/40,\eta/16).
\tag{6}
\]
All finite constants in (1)--(2) were recomputed directly from the
625 column-choice expansion in exact Fraction arithmetic at
**05:33:07.516983--05:33:07.542848 UTC**. The exact rational values and
comparison delta=1/100000000000<=the bound in (6) are stored in
[AGENT2_ANALYTIC_INNER_BOX.json](../../../results/5columns/partial_rotation_polynomial_separator/AGENT2_ANALYTIC_INNER_BOX.json).
They match the earlier independent calculation at05:21:38. No solver,
rounding or numerical precision assumption occurs.

Strict polynomial positivity and negative target now give the same
all-positive-row-count exclusion through the proved symmetrization
model. This inner box lies inside the larger 2^-35 box. Both concern
the prescribed rotating-profile/invariant-marginal data; neither is a
statement about convergence of arbitrary actual inputs.
