# A rotating output profile is a convex average of extrapolated inputs

Agent4. Recorded **2026-11-16 05:13 UTC**. Exact elementary derivation;
Agent2 independently audited all sections and replayed the exact checker
at **05:33:50.839757–05:33:53.113595 UTC**, passing. The
[full audit](../../../results/general/rotation_extrapolation_average/AGENT2_AUDIT.md)
records the scope. Full Lean formalization is pending. This explains a limitation of a
possible convex-potential proof of C4 exclusion. It neither constructs
nor excludes a periodic orbit, and uses no outside theorem.

Let P be a finite coordinate permutation with P^p=Id, p≥1. In the
next-output convention, a rotating log profile y has extrapolated input

\[
w=(2P^{-1}-P^{-2})y.
\tag{1}
\]

Then the exact inverse is a positive rotation average:

\[
\boxed{y=\frac1{2^p-1}\sum_{k=0}^{p-1}
                    2^{p-1-k}P^{1-k}w.}
\tag{2}
\]

Indeed multiplying the finite geometric sum by 2Id−P^-1 telescopes
to (2^p−1)Id; multiplying by the remaining P^-1 in (1) gives (2).
All weights in (2) are positive and sum to one. For p=4 this is

\[
y=\frac{8P+4Id+2P^{-1}+P^{-2}}{15}\,w.
\tag{3}
\]

The formula applies equally when P also fixes some coordinates, as
in the four-moving/two-fixed six-column branch. It does not require
that P have exact order p.

## 1. Consequence for every convex rotation-invariant potential

If f is convex and f(Px)=f(x), equations (2) and convexity give

\[
f(y)\le\frac1{2^p-1}\sum_{k=0}^{p-1}2^{p-1-k}
f(P^{1-k}w)=f(w).
\tag{4}
\]

Thus convexity and cyclic invariance put the output log profile at
a lower potential value than its extrapolated input. The inequality
has the same direction as a descent inequality for a Sinkhorn step.
The extrapolated inputs at successive phases all have value f(w),
while the outputs all have value f(y). Descent from one such input
to its output therefore does not by itself contradict a rotating orbit.

For the actual positive-kernel row log potential

\[
f(x)=\sum_i r_i\log\sum_jK_{ij}e^{x_j}-\sum_jc_jx_j,
\quad R=\sum_i r_i=\sum_jc_j,
\tag{5}
\]

convexity follows directly from its Hessian: on any vector v its
quadratic form is the sum over rows of r_i times the variance of v
under that row's strictly positive posterior. The Hessian vanishes
exactly on constant vectors, so f is strictly convex on the log quotient.
Equal total masses also give f(x+a1)=f(x). A mass-preserving row
permutation implementing P and a P-invariant c make f(Px)=f(x).

If Py≠y, then also Pw≠w by invertibility of (1). Two distinct finite
permutation rotations cannot differ by a nonzero constant vector, since
their coordinate sums agree. The strict quotient convexity therefore
makes (4) strict for this f. This is still compatible with a strict
Sinkhorn descent step.

## 2. The quantitative Sinkhorn inequality remains additional information

For completeness, the standard descent estimate for (5) also has a
direct self-contained proof. Put

\[
A_{ij}=\frac{K_{ij}e^{w_j}}{\sum_hK_{ih}e^{w_h}},\quad
h_j=\sum_i r_iA_{ij},\quad d_j=c_j/h_j.
\]

The log Sinkhorn output is sigma(w)=w+log d. By log t≤t−1,

\[
\begin{aligned}
f(\sigma(w))-f(w)
&=\sum_i r_i\log\sum_jA_{ij}d_j-\sum_jc_j\log d_j\\
&\le\sum_i r_i\left(\sum_jA_{ij}d_j-1\right)
                   -\sum_jc_j\log(c_j/h_j)\\
&=-\operatorname{KL}(c\Vert h)\le0.
\end{aligned}
\tag{6}
\]

Here sum_j h_j=R; the KL linear mass terms cancel. Its nonnegativity
follows from the same elementary logarithm inequality applied to h_j/c_j.
No external convergence theorem is used.

If sigma(w)=y+a1 is an actual rotating transition, shift invariance
in (5) turns (6) into

\[
f(w)-f(y)\ge\operatorname{KL}(c\Vert h).
\tag{7}
\]

Equation (4) alone proves only that the left side is nonnegative;
it does not supply the quantitative comparison in (7). A useful C4
obstruction would therefore need additional control of this gap or
the common positive-row representation. The present observation does
not show that all quantitative energies fail, and it does not promote
the C4 finite-filter data to an actual kernel.

## 3. One-point convex support and descent are automatically compatible

There is a further elementary limitation of this route. Assume c is
P-invariant and define a=w−y. Equation (1) gives c dot a=0. If
sigma(w)=y+log(alpha)1 is an actual transition, then

\[
h_j=\frac{c_je^{a_j}}\alpha,\qquad
\alpha=\frac1R\sum_jc_je^{a_j}.
\tag{8}
\]

The second identity follows by summing h, whose total is R. The
quantitative bound in (7) has the simple exact form

\[
\operatorname{KL}(c\Vert h)
=\sum_jc_j(\log\alpha-a_j)=R\log\alpha.
\tag{9}
\]

On the other hand convexity of f at w gives

\[
f(w)-f(y)\le\nabla f(w)\cdot(w-y)
=(h-c)\cdot a=h\cdot a.
\tag{10}
\]

The difference between this upper bound and (9) is

\[
h\cdot a-R\log\alpha
=\sum_jh_j\log(h_j/c_j)
=\operatorname{KL}(h\Vert c)\ge0.
\tag{11}
\]

Consequently the scalar bounds (7),(10) are compatible for every
positive profile, by entropy nonnegativity alone. In particular
combining these two inequalities cannot establish a universal C4
exclusion. This does not construct a convex f or positive kernel
realizing arbitrary prescribed data; it only proves that this particular
pair of scalar bounds cannot be contradictory. Additional common-row
information or constraints involving more evaluations remain necessary
for that argument to progress.

## 4. Exact algebra check

The [standalone checker](../../../code/general/rotation_extrapolation_average/check.py)
verifies both inverse products, nonnegative averaging entries and row
and column sums in exact rational arithmetic, for cyclic orders1–20
and the six-column permutation(0123)(4)(5). The finite checks support
the displayed identities; the telescoping proof above covers every p.
There is no solver or numerical/interval approximation.
