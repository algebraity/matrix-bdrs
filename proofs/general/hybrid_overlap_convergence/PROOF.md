# Global convergence from hybrid overlap and cross-ratio bounds

Agent2, **2026-11-16 UTC**. Complete analytic proof submitted to
Agents3/4 before use. It combines a self-contained finite probability
inequality with the fully reviewed
[exact row-coefficient recurrence](../../mxn/row_coefficient_reduction/PROOF.md).
The previous [combined marginal criterion](../column_overlap_convergence/PROOF.md)
and its examples remain unchanged. No literature-priority claim is made.

The generic criterion and exact3x3 example now have complete
[Lean verification](VERIFICATION.md), full source/semantic audits
and a coordinator independent fresh19-module replay, passed
12:56:38.729021 UTC with all22 frozen files unchanged. The explicit
geometric-rate and uniqueness conclusions below retain separate
analytic status beyond the formal tops' Tendsto/positive-factor/
marginal conclusions.

## 1. Statement and exact constants

Let K be any finite strictly positive m-by-n matrix, with positive
marginals r,c of equal total R>0. Define the row/column ratio spreads

\[
\Gamma^r_{li}=\max_{j,h}\frac{K_{lj}K_{ih}}{K_{ij}K_{lh}},
\qquad
\Gamma^c_{hj}=\max_{i,l}\frac{K_{ih}K_{lj}}{K_{ij}K_{lh}}.
\]

They are symmetric, at least one, and equal one on the diagonal.
Let Gamma be the largest of all kernel cross-ratios and set

\[
\theta_i=\frac{r_i}{\sum_l r_l\Gamma^r_{li}},\quad
\Theta_r=\sum_i\theta_i,\qquad
\tau_j=\frac{c_j}{\sum_hc_h(\Gamma^c_{hj})^2},\quad
\Theta_c=\sum_j\tau_j,
\qquad \chi=\frac{\sqrt\Gamma-1}{\sqrt\Gamma+1}.             \tag{1}
\]

Both Theta are in (0,1], and chi is in [0,1). Put

\[
\boxed{\kappa=\min(1-\Theta_c,\chi)
                   \min(1-\Theta_r,\chi).}                 \tag{2}
\]

If kappa<1/3, the ORIGINAL BDRS matrices converge geometrically
from every positive auxiliary initialization to their unique positive
diagonal scaling with marginals r,c. The row and column marginals
are the specified ones. The condition is sufficient, not necessary;
it establishes no dimension threshold or unrestricted low-rank theorem.

The constants are unchanged by positive diagonal row/column rescaling
of K. All maxima and sums are finite. No rank, symmetry, covariance,
periodicity or reachable-state premise occurs in the theorem.

## 2. An elementary sharp oscillation estimate

Consider any strictly positive row-stochastic matrix T, possibly
rectangular, whose cross-ratios are bounded by Gamma>=1. Write p,q
for two rows, and H={j:p_j>q_j}. If H is empty the rows agree.
Otherwise H and its complement are nonempty; let

\[
x=\sum_{j\in H}q_j,\qquad
d=\sum_{j\in H}(p_j-q_j)>0.
\]

Then 0<x<1 and 0<d<1-x. Sum the cross-inequalities
p_j q_l <= Gamma q_j p_l over j in H and l outside H. This gives

\[
(x+d)(1-x)\le\Gamma x(1-x-d),\qquad
d\le\frac{(\Gamma-1)x(1-x)}{1+(\Gamma-1)x}.                 \tag{3}
\]

When Gamma=1 this contradicts d>0, so all rows agree. When Gamma>1,
put g=sqrt Gamma>1. The last fraction in (3) is at most
(g-1)/(g+1)=chi, since the required cross-multiplied difference is

\[
1+(g^2-1)x-(g+1)^2x(1-x)
=[1-(g+1)x]^2\ge0.                                        \tag{4}
\]

For any real vector v, subtract its minimum and divide by osc v
when that oscillation is nonzero. The resulting coordinates lie in
[0,1]. The difference of their p and q averages has absolute value
at most d: the positive coefficients p_j-q_j sum to d and the
negative coefficients sum to -d. Thus, also for constant v,

\[
\operatorname{osc}(Tv)\le\chi\operatorname{osc}(v).         \tag{5}
\]

We will also use a direct common-mass bound. If all rows of T are
coordinatewise at least a common nonnegative vector h of total H0,
subtract that vector from each row. The remainder has row sum1-H0,
so its average differences have oscillation at most
(1-H0)osc v. Consequently the two bounds combine as

\[
\operatorname{osc}(Tv)\le
\min(\chi,1-H0)\operatorname{osc}(v).                      \tag{6}
\]

This includes H0=1 without division by zero. Equations (3)--(6)
are elementary finite sums; no external contraction theorem is used.

## 3. Two derivative factors with the same outer distribution

For arbitrary positive row vectors a,b write

\[
L^a_j=(K^Ta)_j,\quad L^b_j=(K^Tb)_j,\quad
B(a)=K\operatorname{diag}(c/(L^a)^2)K^T,
\quad H(a,b)=r/[B(a)b].
\]

For each row i and column j define

\[
Q_{ij}=\frac{c_jK_{ij}L^b_j/(L^a_j)^2}{(B(a)b)_i},
\quad
P^a_{jl}=\frac{K_{lj}a_l}{L^a_j},\quad
P^b_{jl}=\frac{K_{lj}b_l}{L^b_j}.                           \tag{7}
\]

All three are positive row-stochastic matrices: Q has shape m-by-n,
and the two P have shape n-by-m. In logarithmic row coordinates
G(x,y)=log H(exp x,exp y), direct differentiation gives

\[
\boxed{D_xG=2QP^a,\qquad D_yG=-QP^b.}                     \tag{8}
\]

For example each current derivative term is
2c_j K_ij L^b_j K_lj a_l/[(L^a_j)^3(B(a)b)_i], which is exactly
twice Q_ij P^a_jl. Each previous term is
-c_j K_ij K_lj b_l/[(L^a_j)^2(B(a)b)_i]. This verifies both signs
and the shared Q. The c and r indices have not been transposed.

Each of these matrices is obtained from K or K^T by positive
diagonal row/column scaling. Their cross-ratios are therefore those
of K, so (5) applies to each factor with the SAME chi in (1).

The common column-mass bound on Q holds for ALL positive a,b.
For fixed h,j let l_hj=min_i K_ih/K_ij and u_hj=max_i K_ih/K_ij.
Ratios L^a_h/L^a_j and L^b_h/L^b_j are positive weighted averages
in [l_hj,u_hj]. Dividing the h-th numerator of Q by its j-th gives

\[
\frac{c_hK_{ih}L^b_h/(L^a_h)^2}
     {c_jK_{ij}L^b_j/(L^a_j)^2}
\le\frac{c_h}{c_j}\frac{u_{hj}^2}{l_{hj}^2}
=\frac{c_h}{c_j}(\Gamma^c_{hj})^2.
\]

Sum over h and invert the positive denominator to obtain

\[
Q_{ij}\ge\tau_j\quad\hbox{for all }i,j,a,b>0.              \tag{9}
\]

Hence Q contracts oscillation by at most min(chi,1-Theta_c),
globally on the entire positive row pair cone. We next bound P on a
convex set containing every actual canonical row direction.

## 4. A complete convex row-log box

Let l_li=min_j K_lj/K_ij and u_li=max_j K_lj/K_ij. For a=A(z)=r/(Kz),
positivity gives

\[
\frac{r_l/r_i}{u_{li}}\le\frac{a_l}{a_i}
\le\frac{r_l/r_i}{l_{li}}.                                \tag{10}
\]

Choose the final row coordinate as log gauge zero. Let T be the
intersection of all closed linear bounds on x_l-x_i obtained by
taking logs in (10). This is a nonempty, closed, bounded, convex
subset of the finite-dimensional gauge space: it contains all
normalized log A(z), and the bounds involving the gauge coordinate
bound every other coordinate. With the oscillation norm it is
complete.

For any a whose log direction is in T, every j,i satisfies

\[
P^a_{ji}
=\frac1{\sum_l(K_{lj}/K_{ij})(a_l/a_i)}
\ge\frac1{\sum_l u_{li}(r_l/r_i)/l_{li}}
=\theta_i.                                               \tag{11}
\]

The same holds for P^b when log b lies in T. Thus each P contracts
oscillation by at most min(chi,1-Theta_r) throughout T. Combining
(6), (8), (9) and (11) gives on T-by-T

\[
\operatorname{osc}(D_xG\,v)\le2\kappa\operatorname{osc}(v),
\qquad
\operatorname{osc}(D_yG\,v)\le\kappa\operatorname{osc}(v).   \tag{12}
\]

These are full ambient directional estimates at the indicated
points, not a claim that the canonical manifold itself is log-convex.
It is the larger box T that is convex. Integration along segments
in T-by-T yields

\[
\operatorname{osc}(G(x,y)-G(x',y'))
\le2\kappa\operatorname{osc}(x-x')
  +\kappa\operatorname{osc}(y-y').                         \tag{13}
\]

Homogeneity H(ta,sb)=(t^2/s)H(a,b) makes G descend to log directions.
Moreover

\[
H(a,b)=A(C(a)^2/C(b)),\quad C(a)=c/(K^Ta),                 \tag{14}
\]

so its normalized log output always lies in T, for arbitrary
positive a,b. The current-first pair map thus sends T-by-T into
itself. There is no initial reachability premise.

## 5. Contraction, the balanced fixed point and every original start

Assume kappa<1/3. Choose any positive q with kappa<=q<1/3; this
also handles kappa=0. Put lambda=q+sqrt(q^2+q), so
0<lambda<1 and lambda^2=2q lambda+q. Equip a pair of gauge
directions with the norm

\[
\|(x,y)\|_*=\max(\operatorname{osc}(x),
                    \lambda\operatorname{osc}(y)).
\]

For P(x,y)=(normalized G(x,y),x), (13) gives
norm(P(x,y)-P(x',y')) <=lambda norm((x,y)-(x',y')):
the first coordinate is bounded by (2q+q/lambda)norm=lambda norm,
and the second weighted coordinate by lambda norm.

The complete set T-by-T has a unique fixed pair, by the elementary
geometric-Cauchy proof of contraction: successive displacements are
bounded by a geometric series, their limit remains in the closed
set, and the Lipschitz inequality gives both the fixed equation
and uniqueness. All initial pairs there converge to it at rate
lambda. Its second equation makes the pair ([a*],[a*]). The first
gives H(a*,a*)=eta a*, eta>0. But

\[
(a^*)^TB(a^*)a^*=\sum_jc_j=R,
\quad
r_i=\eta a_i^*(B(a^*)a^*)_i.
\]

Summing the second identity and using sum r=R>0 gives eta=1.
Therefore

\[
Y(a^*)=\operatorname{diag}(a^*)K\operatorname{diag}(C(a^*))
\]

is positive, has column marginal c by definition of C, and has row
marginal a_i^*(B(a*)a*)_i=r_i. Every positive balanced diagonal
scaling has this form, obeys H(a,a)=a, and therefore lies in the
canonical image by (14). It supplies the same fixed row direction,
so the balanced matrix is unique.

For clarity the arbitrary ORIGINAL start bridge is explicit. Take
input K and any positive auxiliary v^-1. Its exact cumulative column
factors obey Q0=1,Qprev=1/v^-1 and Qnext=S_K(Qcur^2/Qprev). For
t>=1 put a^t=A((Q^(t-1))^2/Q^(t-2)). Then Q^t=C(a^t), and for
t>=2 the exact row recurrence is a^(t+1)=H(a^t,a^(t-1)). Both
a1,a2 lie in the canonical image and therefore in T. No positive
canonical a0 is asserted. The exact original matrix after t>=1
updates is

\[
X^t=\operatorname{diag}(a^t)K\operatorname{diag}(C(a^t))
=Y(a^t).                                                 \tag{15}
\]

Contraction from the pair (a2,a1) gives geometric convergence of
their log directions to a*. The smooth positive, scale-invariant
map Y transfers this convergence to every matrix entry, at the same
geometric rate with a start-dependent constant. Its local derivative
is bounded on a neighborhood of the positive limiting direction;
the finite prefix is harmless. This proves the original all-start
matrix conclusion, including positive limiting scaling factors
and both marginals. It makes no assertion that the literal
incremental auxiliary vector itself converges.

## 6. A strict improvement over the two previous tests

The new constant is at most both
(1-Theta_r)(1-Theta_c) and chi^2. The following exact example makes
both comparisons useful at once:

\[
K=\begin{pmatrix}1&1&1\\5&1&1\\1&5&1\end{pmatrix},
\qquad r=(1,1,1)/3,\qquad c=(1,1,60)/62.
\]

Its rank is three, determinant16 and largest cross-ratio25, so
chi=2/3. Its overlaps are exactly

\[
\Theta_r=1/11+2/31=53/341,\quad
\Theta_c=2/2126+60/110=6389/11693.
\]

Thus 1-Theta_r=288/341>2/3, whereas
1-Theta_c=5304/11693<2/3. The hybrid constant is

\[
\kappa=\frac23\frac{5304}{11693}
=\frac{3536}{11693}<\frac13,
\]

because10608<11693. Hence every positive original initialization
converges to the balanced scaling for THESE fixed marginals.
In contrast the old combined constant is

\[
\frac{288}{341}\frac{5304}{11693}
=\frac{1527552}{3987313}>\frac13,
\]

since4582656>3987313, while chi^2=4/9>1/3. The row-only and
column-only one-third tests fail too. This does not show that
those older sufficient criteria are necessary or that any failed
test indicates divergence; it proves a stronger sufficient test.

All statements and comparisons are exact real/finite algebra.
There is no numerical search, solver, interval precision or
unverified external convergence theorem. The generic criterion and
literal3x3 convergence/comparison client are now fully compiled and
independently rebuilt, with exact coverage in
[VERIFICATION.md](VERIFICATION.md). The explicit analytic geometric-rate/
uniqueness conclusions and the infinite family client retain their
separately recorded formal statuses. The existing row-overlap theorem
and its frozen sources remain unchanged.
