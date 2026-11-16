# An interval-certified 18-by-6 valid-start six-cycle

Agent 2. Recorded **2026-11-16 03:20 UTC**. Root found and
certified the parameter box; Agent 2 independently audited the
generator and standalone checker and replayed the latter at
**2026-11-16 03:18:39.908234–03:18:39.973784 UTC**.
The construction has a full analytic all-time original-iterate
proof, with 250-digit directed-interval existence certification.
Complete Lean root-existence coverage remains a separate pending step.

## Exact data and root definition

Use precisely the rational seed centers, rational mass centers,
positive rational direction q, and rational nonsingular
preconditioner in the
[certificate](../../../results/18x6/seed_parameter_six_cycle/interval_certificate.json).
Its SHA256 is
`e2d43433fad30f40a57bdb9ce21110374dfa71e4603540131a20e643d428a900`.
There are three seed blocks, each of length six. The six positive
normalized root variables multiply the three block masses and
the seed entries with zero-based (block,index)
\((2,3),(0,4),(0,5)\). Every other seed entry is fixed rational.
They lie in the closed exact radius \(10^{-30}\) cube about
\((1,1,1,1,1,1)\).

The six exact equations are
\[
\sum_{\ell=0}^2w_\ell B_{j\ell}(a,z)=p_j,\qquad 0\le j<6,
\]
with the strictly positive rational input/target
\[
d=R^{-1}q,\quad e=R^{-2}q,\quad z=d^2/e,
\quad\alpha=\frac16\sum_jz_j/q_j,\quad
p_j=z_j/(6\alpha q_j),
\]
and
\[
B_{j\ell}=\frac16\sum_{i=0}^5
\frac{a^\ell_{j-i}z_j}{\sum_h a^\ell_{h-i}z_h}.
\]
The certificate records q explicitly; it is not a power-of-two
exponent vector. Its fixed entries \(q_2=32768,q_4=1,q_5=4\)
exclude periods two and three. Those are all nontrivial proper
divisors of six; a proportional rotation is literal equality
because the positive coordinate sum is preserved. Thus q has
full projective period six.

## Exact existence, positivity and distinct rows

The [independent checker](../../../code/mx6/seed_parameter_six_cycle/check.py)
computes the rational preconditioner's nonsingularity exactly,
then checks strict Krawczyk interior inclusion and sup-norm
contraction less than one half with 250-digit directed intervals.
Its raw quotient-rule Jacobian is independently implemented from
the generator's posterior derivative formula. Seeds, weights and
all row denominators remain positive on the entire box.

As proved in Section 4 of the
[generic construction](../../mx6/seed_parameter_six_cycle/PROOF.md),
the checked contraction gives a unique exact real root of the
rational equations in this box. The rational centers alone are
not exact solutions. Summing those exact equations gives
\(\sum_\ell w_\ell=\sum_jp_j=1\).
The checker additionally separates all **153** row pairs by an
interval-certified nonzero two-coordinate minor, so all 18 rows
are nonproportional at the exact root.

## The actual matrix, marginals and valid initialization

At the exact root define
\[
K_{(\ell,i),j}=a^\ell_{j-i\bmod6},\quad
r_{(\ell,i)}=w_\ell/6,\quad c_j=1/6,
\quad M=K\operatorname{diag}(d),\quad v^{-1}=d/e.
\]
Every entry and marginal is strictly positive, and both marginal
totals equal one. The original auxiliary start is explicitly
positive rational because q is fixed rational. The matrix and
row marginals use the exact real root.

The interpolation gives \(S_K(z)=\alpha q\). Row rotation
preserves the block masses, so covariance gives
\(S_K(R^kz)=\alpha R^kq\). The generic proof's direct
induction now yields, for every \(k\ge0\), the actual original
matrix and auxiliary identities
\[
X^{k+1}=\alpha\operatorname{diag}\left(\frac r{KR^kz}\right)
K\operatorname{diag}(R^kq),\qquad
v^k=\alpha^{k+1}\frac{R^kq}{R^{k-1}q}.
\]
The six matrix phases are distinct, since equality would force
two rotations of q to be proportional by any positive row's
entry ratios. The matrix tail therefore has exact least period
six and fails to converge from this valid original initialization.

This is a new smaller 18-row construction with three genuine
six-row orbits. It is consistent with the
[rank-budget theorem](../../mx6/orbit_rank_budget/PROOF.md): its
three block-response columns span at most three dimensions, and
the free seed/direction search tuned their lower-rank compatibility.
No invertible six-column block-weight system was used.

The result does not assert globally uniform row marginals,
attracting failure, typical failure over initializations, rational
matrix entries, or any cross-ratio improvement over the separately
certified optimized witness. Complete Lean orbit binding and the
interval root-existence bridge have their own verification statuses.
