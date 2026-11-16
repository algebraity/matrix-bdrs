# Three row classes exclude mass-preserving nonnegative periodic advances

Agent2. Full analytic extension recorded **2026-11-16 08:31 UTC** and
submitted to Agents3/4 before use. Independent full audit and
specialized Lean initially pending. The invariant-mass condition below
is an explicit extra hypothesis; arbitrary nonnegative advances are
not silently covered.

## 1. Exact stationary stochastic statement

Let K>0 have at most three actual rows or proportional row classes,
with positive r,c. Suppose positive p-periodic representatives w^t
satisfy all actual projective BDRS equations and one fixed linear
advance:

\[
S_K((w^t)^2/w^{t-1})=\lambda_t w^{t+1},\quad\lambda_t>0,
\qquad w^{t+1}=Aw^t.                                       \tag{1}
\]

Assume A is nonnegative, each row sums to one, and c is stationary:

\[
\sum_j A_{ij}=1,\qquad \sum_i c_iA_{ij}=c_j.                 \tag{2}
\]

Then the projective profile is constant. The proof first reduces any
periodic orbit of (2), independently of K and its row count, to a
permutation of distinct temporal-coordinate profiles whose aggregated
column masses are invariant. The already proved
[three-row permutation theorem](PROOF.md) then applies.

## 2. Equality in weighted quadratic averaging copies whole temporal profiles

For any real column vector x, finite expansion and (2) give

\[
\sum_j c_jx_j^2-\sum_i c_i(Ax)_i^2
=\frac12\sum_i c_i\sum_{j,k}A_{ij}A_{ik}(x_j-x_k)^2\ge0.
                                                               \tag{3}
\]

Apply (3) to every w^t. Its left side is E_t-E_(t+1), where
E_t=sum_j c_j(w_j^t)^2. Summing one whole positive period gives zero,
so every summand is zero. Hence, for each row i and any two positive
entries A_ij,A_ik, one has w_j^t=w_k^t at every phase t. Each row of
A has at least one positive entry. Its average in (1) therefore yields

\[
A_{ij}>0\quad\Longrightarrow\quad w_j^t=w_i^{t+1}
\quad\hbox{for every phase }t.                              \tag{4}
\]

This is equality of entire temporal profiles, not just one sampled
coordinate or one phase.

Let v_j=(w_j^0,...,w_j^{p-1}) and partition the columns by equality of
these finite vectors. Call the finite nonempty set of distinct classes
C. Cyclic forward time shift rho(v)_t=v_(t+1) maps every v_i to
some v_j by (4), so rho maps C into C. Since rho^p is identity,
it permutes C. Write tau for that permutation: A_ij>0 implies
class(j)=tau(class(i)).

Let x^t_alpha be the common coordinate value w_j^t in class alpha.
Define the column permutation P by (Px)_alpha=x_(tau(alpha)). Then

\[
x^{t+1}=Px^t.                                               \tag{5}
\]

For the positive aggregated masses cbar_alpha=sum_(j in alpha)c_j,
stationarity gives

\[
\begin{aligned}
\bar c_\beta
&=\sum_i c_i\sum_{j\in\beta}A_{ij}\\
&=\sum_{i:\tau(\operatorname{class}(i))=\beta}c_i
=\bar c_{\tau^{-1}(\beta)}.
\end{aligned}                                                \tag{6}
\]

Indeed each indicated inner row sum is either one or zero by (4).
Thus P cbar=cbar. No equality of the individual masses inside a class
or between unrelated classes has been assumed.

## 3. Exact orbit-only column merging gives a positive BDRS model

Define a positive merged kernel by

\[
\bar K_{i\alpha}=\sum_{j\in\alpha}K_{ij}.
\]

Put xi^t_alpha=(x^t_alpha)^2/x^(t-1)_alpha and lift it to the old
coordinates. Every old column in alpha has this same input value, so
the row denominators agree exactly:

\[
(\bar K\xi^t)_i=(K((w^t)^2/w^{t-1}))_i.
\]

The merged gradient is the sum of the old gradients in that class.
The actual phase equations (1), rather than any proportional-column
assumption, therefore imply

\[
\begin{aligned}
D_{\bar K}(\xi^t)_\alpha
&=\sum_{j\in\alpha}D_K((w^t)^2/w^{t-1})_j\\
&=\sum_{j\in\alpha}\frac{c_j}{\lambda_t w_j^{t+1}}
=\frac{\bar c_\alpha}{\lambda_t x_\alpha^{t+1}}.
\end{aligned}
\]

Consequently S_(Kbar,r,cbar)(xi^t)=lambda_t x^(t+1). Column summation
preserves positivity and cannot increase the number of proportional
row classes. Equations (5),(6) are now precisely a permutation-generated
actual profile with invariant positive column masses. The three-row
permutation theorem makes x^t constant; lifting back makes w^t constant.

No all-input merging conjugacy for arbitrary old states is asserted.
The inputs coincide inside these classes at every phase of this orbit,
which is exactly what the calculation requires.

## 4. General nonnegative projective advances and their precise extra condition

Suppose one fixed nonnegative T advances the positive phase rays of a
p-periodic actual BDRS profile. Starting at q>0, its positive iterates
satisfy T^p q=gamma q, gamma>0. Choose mu>0 with mu^p=gamma and put
U=T/mu. Then q^t=U^t q is an exactly p-periodic positive choice of
representatives, and

\[
b=\sum_{t=0}^{p-1}U^tq>0,\qquad Ub=b.
\]

Set

\[
A=\operatorname{diag}(b)^{-1}U\operatorname{diag}(b),\quad
w^t=q^t/b,\quad K'=K\operatorname{diag}(b).                  \tag{7}
\]

Then A is nonnegative and row-stochastic, w^(t+1)=Aw^t, and the
actual phase relations survive with positive gauges because
S_K'(z/b)=S_K(z)/b. Individual positive changes of phase representatives
also only change their positive gauges by homogeneity.

If, in addition, the original positive column masses satisfy

\[
c^TA=c^T,                                                    \tag{8}
\]

Sections 1--3 applied to K' exclude the nonconstant profile for at most
three row classes. Condition (8) is substantive and must be checked in
this explicit orbit-sum gauge. It is not inferred from mere existence
of a positive periodic orbit of T.

For a positive weighted permutation T, (7) is its underlying pure
permutation: its one positive coefficient per row must be one because
A fixes the all-ones vector. Thus the extension includes every such
weighted-permutation profile whose underlying permutation preserves c.
It also covers genuinely averaging A satisfying (2).

This does not prove global convergence for three rows, rule out
unrestricted non-permutation cycles, or extend the arbitrary-c rank-two
nonnegative-advance theorem to arbitrary c at three rows. No numerical
search, solver, interval precision or actual counterexample is used.
