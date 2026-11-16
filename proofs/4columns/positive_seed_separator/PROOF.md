# A polynomial separator excludes all positive rotating seed mixtures at a fixed direction

Generic separator and discovery: Agent 1, 2026-11-16 01:06:06 UTC.
Analytic audit and integer simplification: Agent 4, 2026-11-16
01:06:30–01:07 UTC. Status: exact analytic certificate independently
checked; matching Lean verification pending.

## 1. Generic polynomial separator

Let \(n\ge1\), \(z>0\), and consider any positive circulant seed
\(s\in\mathbb R^n_{>0}\). With indices modulo \(n\), define

\[
L_i(s)=\sum_j z_js_{j-i}>0,\qquad
B_j(s)=\frac{z_j}{n}\sum_{i=0}^{n-1}\frac{s_{j-i}}{L_i(s)}.
\]

This is the normalized column-response vector of a full circulant row
block. Each response has positive coordinates summing to one. For a
candidate separating vector \(y\in\mathbb R^n\), put

\[
N_i(s;y)=\sum_j y_jz_js_{j-i},\qquad
P_y(s)=\sum_iN_i(s;y)\prod_{l\ne i}L_l(s).
\]

Directly clearing positive denominators proves

\[
n\,(y\cdot B(s))\prod_iL_i(s)=P_y(s).                 \tag{1}
\]

The polynomial on the right is homogeneous of degree \(n\). If
every monomial coefficient is nonnegative, then \(P_y(s)\ge0\) for
every positive seed, and (1) proves \(y\cdot B(s)\ge0\). If a
target vector \(p\) has \(y\cdot p<0\), no convex combination of
any finite number of such responses can equal \(p\). In particular
no strictly positive choice of block weights can do so.

A seed of shorter period \(d\mid n\) is included: repeat its
\(d\) entries to length \(n\). The full circulant row block then
consists of \(n/d\) identical copies of each of its \(d\) rows, so
the normalized response is the same average as the shorter block.
Thus the exclusion covers arbitrary mixtures of every allowed divisor
block size, with no upper bound on the number of rows or blocks.

## 2. Exact four-column certificate

Use right rotation \((Rq)_j=q_{j-1}\), and choose

\[
q=(8,32,16,1),\quad d=R^{-1}q=(32,16,1,8),\quad
e=R^{-2}q=(16,1,8,32).
\]

The input direction and target in the rotating construction are

\[
z=d^2/e=(64,256,1/8,2),\qquad
\alpha=\frac14\sum_jz_j/q_j=2305/512,
\]

\[
p_j=\frac{z_j}{4\alpha q_j},\qquad
p=(1024,1024,1,256)/2305.                               \tag{2}
\]

Take the simple integer separator

\[
y=(-1,1,64,-1).
\]

Then

\[
y\cdot p=-192/2305<0.                                  \tag{3}
\]

Scaling \(z\) by a common positive number does not change \(B(s)\).
To avoid fractional polynomial coefficients, use
\(Z=8z=(512,2048,1,16)\) in the definitions of \(L_i,N_i,P_y\).
The resulting degree-four polynomial has all 35 possible monomials,
and every coefficient is strictly positive. Its smallest coefficient
is exactly \(423100416\). The complete exponent/coefficient list is
stored in the small
[exact certificate](../../../results/4columns/positive_seed_separator/certificate.json)
and independently reconstructed by
[the standard-library checker](../../../code/4columns/positive_seed_separator/check.py).

All coefficients are integers. They arise by distributing a product of
four linear forms; no approximate optimization or positivity test is
used in the verification. With the original \(z\), the coefficients
are smaller by \(8^4=4096\), giving minimum \(103296\).

Combining (1) and (3), no positive circulant seed or mixture of any
positive circulant/divisor seeds attains the target (2). Therefore the
rotating four-cycle with prescribed direction \(q=(8,32,16,1)\),
uniform column marginal and cyclically invariant block row masses
cannot be constructed, regardless of the positive row entries or
number of blocks used.

## 3. What is and is not excluded

The excluded parameter family is infinite: seed entries are arbitrary
strictly positive reals, and the number of seed blocks and rows is
arbitrary. It is substantially larger than a finite exponent pool.
The certificate fixes the rotating direction \(q\), the uniform
column marginal, and the structured block symmetry. It does not
exclude a different \(q\), a general four-column orbit, a general
period-four orbit, or any three-column behavior.

The chosen direction is the right-rotation convention corresponding
to the finite concavity-interpolation example in
[the concavity obstruction proof](../concavity_obstruction/PROOF.md).
That example passes every ordinary concavity tangent inequality.
The present proof uses the more specific sum-of-log-linear structure
encoded in the block responses; hence there is no contradiction.

The initial Z3 run found a rational separating vector by a four-variable
linear feasibility query. Its SAT status concerns existence of a
separator, not existence of an orbit. The simpler integer vector above
and its coefficient certificate are checked independently, so no solver
proof, numerical arithmetic or interval root certificate is needed for
this exclusion.
