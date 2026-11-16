# Exact coalescence of proportional rows

Agent 2. Recorded **2026-11-16 02:44 UTC**. Full exact analytic
reduction; general coalescence and its original-iterate equivalence
are fully Lean-certified, with canonical replay and independent
semantic audit; see [VERIFICATION.md](VERIFICATION.md). The two-row
period exclusions invoked below have complete Lean proofs.

Let \(M>0\) be an \(m\times n\) matrix, with a surjective
map \(g:\{1,\ldots,m\}\to\{1,\ldots,h\}\), positive
row factors \(a_i\), and a positive \(h\times n\) matrix
\(N\) such that
\[
M_{ij}=a_iN_{g(i),j}.
\]
Let the row and column marginals \(r,c\) be positive and have
equal total. Set \(R_\ell=\sum_{i:g(i)=\ell}r_i>0\).
Then:

1. The cumulative-column Sinkhorn maps of \((M,r,c)\) and
   \((N,R,c)\) are identical at every positive input.
2. From the same positive original auxiliary initialization,
   the two original BDRS matrix sequences satisfy, for every
   \(k\ge1\),
   \[
   X^k_{ij}=\frac{r_i}{R_{g(i)}}Y^k_{g(i),j}.
   \tag{1}
   \]
   In particular convergence, nonconvergence, and the least
   period of a nonconstant matrix cycle transfer exactly.
3. Every positive matrix with at most two proportional row
   classes has no nonconstant projective period-four or
   period-five orbit. Combined with the universal period-two
   and period-three exclusions, any periodic failure in this
   class must have least period at least six.

These claims do not assume transpose invariance of the recurrence.

To prove the map identity, for any \(z>0\) one has
\((Mz)_i=a_i(Nz)_{g(i)}\), hence
\[
\begin{aligned}
\left[M^T\frac{r}{Mz}\right]_j
&=\sum_i\frac{a_iN_{g(i),j}r_i}
{a_i(Nz)_{g(i)}}\\
&=\sum_\ell\frac{N_{\ell j}R_\ell}{(Nz)_\ell}
=\left[N^T\frac{R}{Nz}\right]_j.
\end{aligned}
\tag{2}
\]
All denominators are positive. Dividing \(c_j\) by (2)
proves \(S_{M,r,c}(z)=S_{N,R,c}(z)\).

The [exact original recurrence](../../general/projective_reduction/PROOF.md)
starts with the same cumulative pair \(q^0=\mathbf1\),
\(q^{-1}=1/v^{-1}\) for the two kernels. Equation (2)
therefore implies by induction that their cumulative column
vectors agree at every step. With
\(z^k=(q^k)^2/q^{k-1}\), their next row factors satisfy
\[
p^{k+1}_i=\frac{r_i}{a_i(Nz^k)_{g(i)}},\qquad
P^{k+1}_\ell=\frac{R_\ell}{(Nz^k)_\ell}.
\]
Consequently
\[
p^{k+1}_iM_{ij}q^{k+1}_j
=\frac{r_i}{R_{g(i)}}
P^{k+1}_{g(i)}N_{g(i),j}q^{k+1}_j,
\]
which is (1). Conversely
\(Y^k_{\ell j}=\sum_{i:g(i)=\ell}X^k_{ij}\).
Thus (1) is an injective fixed linear lift with an explicit
linear left inverse. It preserves convergence and the least
nonconstant matrix period exactly, even though the initial
matrices need not yet have the proportions in (1).

For the projective period statement, every set of positive
cyclic directions satisfying the BDRS recurrence for \(M\)
satisfies precisely the same equations for \(N\), with the
same positive phase multipliers, by (2). If \(h=2\), the
fully formal
[two-row period-four](../../2xn/no_period_four/VERIFICATION.md)
and [period-five](../../2xn/no_period_five/PROOF.md) theorems
make every direction proportional. If \(h=1\), every Sinkhorn
image already has the single fixed direction
\(q_j\propto c_j/N_{1j}\), so the same conclusion is immediate.
This proves claim 3 for any number of original rows and columns.

The reduction also transfers any future all-start convergence
theorem for a reduced kernel to all its positive proportional-row
splittings, while preserving the prescribed total row masses.
It does not prove universal two-row convergence, or cover a
matrix merely because its ordinary rank is two: three or more
distinct positive row directions need not be proportional.
