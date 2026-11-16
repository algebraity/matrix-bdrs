# A permutation-generated six-cycle needs a genuine six-column orbit

Agent 2. Full analytic proof recorded **2026-11-16 05:03 UTC**.
Agents 2 and 4 independently identified the disjoint3+2 obstruction;
Agent 1 requested the general column-cycle consequence. Agent 3 supplied
the stronger arbitrary-phase-scalar calculation used below. Agent 4's
full independent analytic audit passed at **05:04 UTC**. The core
theorem under P^6=identity, its finite-column-count consequences, and
the explicit five-column specialization are now **fully Lean-certified**;
the final specialized source compiled at **05:22:17 UTC**. Agent 2's
independent complete semantic audit and all 12 frozen-file fingerprints
passed at **05:30 UTC**. See [formal scope and replay](VERIFICATION.md)
and [the semantic audit](../../../results/general/six_cycle_column_necessity/AGENT2_AUDIT.md).
The arbitrary-permutation/effective-pattern refinements in Section 4
remain analytic.

Let P be a finite column permutation whose cycle lengths belong to
{1,2,3}. Let K be any strictly positive matrix with positive equal-total
marginals r,c. Assume that c has equal values on each two-cycle of P;
its values on three-cycles need not be equal. There is **no nonconstant
six-periodic projective BDRS orbit** represented by x^k=P^kq.
No row-permutation symmetry or kernel covariance is assumed.

Consequently, for the usual permutation-covariant construction with
P-invariant c and P of order dividing six, a genuine rotating six-cycle
requires a length-six column cycle. At most five columns cannot support
this six-phase mechanism. On exactly six columns, only a full six-cycle
column permutation can do so. These conclusions concern this mechanism,
not arbitrary periodic trajectories or minimum failing dimensions.

## 1. An algebraic antimonotonicity identity

For z>0 define
\[
D_K(z)=K^T(r/(Kz)).
\]
For any positive z,w, direct finite algebra gives
\[
\begin{aligned}
\langle D_K(z)-D_K(w),z-w\rangle
&=\sum_i r_i\big((Kz)_i-(Kw)_i\big)
\left(\frac1{(Kz)_i}-\frac1{(Kw)_i}\right)\\
&=-\sum_i\frac{r_i\big((Kz)_i-(Kw)_i\big)^2}
{(Kz)_i(Kw)_i}\le0.
\end{aligned}
\tag{1}
\]
Every denominator is positive. This is the concave-gradient inequality
for the sum-log row potential, proved here without calculus.

## 2. Compare phases separated by three

Suppose the six proposed phase equations hold. After choosing the
representatives x^k=P^kq, they have positive, possibly different scalars
\[
z^k=(P^kq)^2/(P^{k-1}q),\qquad
S_K(z^k)=\lambda_kP^{k+1}q.
\tag{2}
\]
Put z=z^0 and w=z^3=P^3z, and write lambda=lambda_0,
mu=lambda_3. Every coordinate on a one-cycle or three-cycle has
z_j=w_j, and therefore contributes zero to (1), whether or not the
corresponding gradient entries agree.

For a two-cycle with current q entries u,v and equal column masses c0,
the two input pairs and inferred gradient pairs are
\[
z_{\rm pair}=(u^2/v,v^2/u),\quad
w_{\rm pair}=(v^2/u,u^2/v),
\]
\[
D_K(z)_{\rm pair}=(c0/(\lambda v),c0/(\lambda u)),
\quad
D_K(w)_{\rm pair}=(c0/(\mu u),c0/(\mu v)).
\]
Their contribution to the left side of (1) is exactly
\[
c0\left(\frac1\lambda+\frac1\mu\right)
\frac{(u-v)^2(u^2+uv+v^2)}{u^2v^2}\ge0.
\tag{3}
\]
To check (3), factor
u²/v−v²/u=(u−v)(u²+uv+v²)/(uv), and combine the four gradient terms.
All factors except the square are strictly positive. Hence this
contribution vanishes exactly when u=v.

The full dot product is the sum of (3) over the disjoint two-cycles,
with no other contributions. Equation (1) forces every term to vanish.
Thus q has equal coordinates on every two-cycle. In particular P³q=q.
This argument used only the two phase transitions in (2), with arbitrary
positive lambda and mu; Euler normalization and c-invariance on the
remaining coordinates are unnecessary.

## 3. The remaining period-three profile is constant

Once P³q=q, the entire proposed direction sequence and its extrapolated
inputs repeat after three phases. The first three equations in (2)
form a projective three-cycle for the same positive K,r,c. The universal
[no-period-three theorem](../no_period_three/PROOF.md), with arbitrary
positive phase scalars, makes all three directions equal. Thus Pq is
proportional to q. A positive vector proportional to its finite
permutation has factor one: compare the products of its coordinates,
or iterate the permutation to its finite order. Hence Pq=q and the
profile is constant.

## 4. Column-count and effective-cycle consequences

If P has order dividing six, every column cycle has length1,2,3 or6.
If none has length six, Sections1–3 exclude every nonconstant rotating
six-phase orbit under P-invariant marginals. Therefore at least one
six-column orbit is necessary for this construction.

There is a stronger effective version. Suppose a literal six-column
cycle of P carries q entries of proper cyclic period one, two or three.
Replace P on that cycle by fixed points, three separate two-cycles,
or two separate three-cycles, respectively, choosing their ordering
along the repeated q pattern. The new permutation produces exactly the
same P^kq for every k. P-invariance of c on the original six-cycle
ensures equal masses on any new two-cycle. If every literal six-cycle
carried a proper-period q pattern, performing these replacements would
produce a permutation with only1/2/3cycles and the same purported orbit,
already excluded. Thus at least one literal six-cycle must carry a
genuine period-six q pattern.

For at most five columns, a permutation capable of a six-phase vector
orbit must have order divisible by six. The only such cycle partition
available is3+2, so the obstruction above applies. On exactly six
columns the only partitions with order divisible by six are6 and
3+2+1; the latter is excluded. A full6column orbit is therefore the
only possibility at that size. The five-column action (012)(34) is
excluded for every positive profile and row count.

The effective-pattern argument also extends to an arbitrary finite
permutation P, if its proposed direction profile has minimal period six
and c is P-invariant. Positivity and finiteness turn P^6q proportional
to q into P^6q=q. The least q-pattern period on each literal column
cycle then divides both six and that cycle's length. If none had period
six, refining each literal cycle into repeated one-/two-/three-cycles
would preserve the whole q trajectory and the equal-mass requirement on
new two-cycles. Sections1–3 would exclude it. Hence some literal cycle
must have length a **multiple of six** and carry a genuine period-six
q pattern. For order dividing six, that literal length is exactly six.
This extension does not assume that an arbitrary permutation itself
has order six.

This does not rule out five-column period-four or period-five patterns,
six-phase patterns that are not generated by a fixed column permutation,
or nonperiodic failure. No universal convergence theorem below six
columns is inferred.
