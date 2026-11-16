# An explicit forbidden box around the second boundary profile

Recorded **2026-11-16 05:59 UTC**. Exact rational interval arithmetic
and the audited [boundary-response theorem](../partial_rotation_boundary_reduction/PROOF.md)
prove this quantitative version of [STRICT.md](STRICT.md). The
specialized boundary and parameter-box Lean statements remain pending.

Let P rotate the first four coordinates and fix the fifth. Put

\[
Q=(8192,4096,1,512,1),\qquad \delta=2^{-17}=1/131072.
\]

Choose positive directions and probability column marginals satisfying

\[
q_j\in[Q_j(1-\delta),Q_j(1+\delta)]\ (j<4),\qquad q_4=1,
\]
\[
a\in[(1-\delta)/6,(1+\delta)/6],\qquad c=(a,a,a,a,1-4a).
\tag{1}
\]

For every positive row count and positive probability row marginal,
no positive kernel has the four actual projective BDRS phases generated
by P from these directions. No kernel rotation symmetry is assumed.
This is a forbidden region of prescribed phase directions and
marginals, not a convergence or failure neighborhood for arbitrary
actual input matrices.

## 1. The fixed vector and the response identity

Keep the integer vector Y from
[strict_witness.json](../../../results/5columns/boundary_profile_13_12_0_9/strict_witness.json)
fixed throughout (1). Its SHA256 is
`ccd9994b75da714f4472ba7a0c7f97ca6ecf25c1de41d69bb9e6628f70e30fd6`.
For each parameter value set

\[
z=(P^{-1}q)^2/(P^{-2}q),\quad
\alpha=\sum_j c_jz_j/q_j>0,\quad p_j=c_jz_j/(\alpha q_j).
\tag{2}
\]

Here z4=1. For a nonzero nonnegative row seed s, write
`ell_i(s)=sum_j(512z_j)(P^is)_j`. All these linear forms are positive.
Define

\[
N_j(s,z)=\sum_{i=0}^3(512z_j)(P^is)_j\prod_{h\ne i}\ell_h(s),
\quad G(s,z)=(\sum_js_j)\sum_jY_jN_j(s,z).
\tag{3}
\]

The averaged posterior response satisfies

\[
Y\cdot B(s,z)=\frac{G(s,z)}{4(\sum_js_j)\prod_i\ell_i(s)}.
\tag{4}
\]

Thus the signs agree. G has 126 degree-five monomials. The 125
monomials omitting at least one seed coordinate are retained; the
remaining monomial `(1,1,1,1,1)` is unconstrained.

## 2. Exact bounds throughout the box

The [certificate](../../../results/5columns/boundary_profile_13_12_0_9/box_certificate.json)
contains rational intervals for all 126 coefficients and for
`T=sum_j Y_j c_j z_j/q_j`. The
[checker](../../../code/5columns/partial_rotation_boundary_reduction/check_box.py)
independently propagates the box through (2)--(3). It uses the elementary
interval operations from a hash-pinned previously audited arithmetic
helper, not a solver or numerical rounding.

For intervals, addition uses endpoint sums, multiplication uses the
minimum and maximum of all four endpoint products, and division by a
positive interval multiplies by its reversed reciprocal endpoints.
Induction on an expression gives inclusion. Repeated q or a occurrences
are treated independently; this can enlarge a bound and cannot exclude
an actual correlated parameter value. The relation c4=1-4a is enclosed
by using its exact endpoint interval.

The polynomial is expanded directly from all 625 choices of one
column in each of four linear factors. A tuple `(j0,j1,j2,j3)` gives
the product `product_i(512z_{ji})`, seed exponent
`sum_i e_{P^i[ji]}`, and exact signed weight `sum_i Y_{ji}`.
Combining that common signed weight before interval multiplication
is an exact identity. Summing equal monomials and multiplying once
by the seed sum gives precisely (3).

The certificate verifies the following strict inequalities:

* Every one of the 125 retained coefficient lower endpoints is positive.
* The upper endpoint for T is negative.
* All q, c and alpha intervals are positive.

The interior coefficient has no sign requirement. At zero radius the
same calculation matches the exact strict target and minimum boundary
coefficient from the standalone strictification checker. The
certificate SHA256 is
`95bb785fa3f32f9498f2063a1417f78315702c59e565ed17b4f39f3645635bbc`;
[metadata](../../../results/5columns/boundary_profile_13_12_0_9/box_exact_check.json)
pins the checker and helper as well.

Consequently G is strictly positive on every nonzero boundary seed:
the fully supported term vanishes, and any positive seed coordinate
supplies a positive pure fifth-power term. Equation (4) makes the
boundary response separator positive. The affine two-endpoint
decomposition in the audited boundary theorem makes the separator
positive on every strictly positive seed. Meanwhile (2) gives
`Y dot p=T/alpha<0` throughout (1).

The [generic phase-averaging proof](../partial_rotation_separator_model/PROOF.md)
would express p as a positive probability mixture of those responses
for any positive kernel satisfying the proposed full phase equations.
Their separating signs contradict this. The argument is generic
analytic phase averaging; it does not identify this profile with the
separate first-profile Lean theorem.

## 3. Six-column application and verification scope

The same exclusion applies with six columns, q4=q5=1, first four
column masses a and any positive fixed masses summing to 1-4a.
Adding the two fixed kernel columns preserves every row denominator
and sums their gradients; the reduced fifth mass is their sum.
The five-column phase equations would follow, contradicting the result
above. The two old fixed columns need not be proportional.

Root generated the exact box at
**2026-11-16 05:53:04.915618--05:53:05.644157 UTC**. Python3.14.8
unbounded rational interval endpoints are used; there is no solver,
interval precision limit or floating-point inference. Coarser interval
failures are inconclusive bounds and make no existence claim.
Agent2 independently audited/replayed the checker at
**05:54:06.110742--05:54:06.195849 UTC**. Agent4's separate interval
implementation reproduced every coefficient, parameter and target
endpoint at **05:54:26.392798--05:54:26.427974 UTC**, without importing
the production helper. Their mathematical audits are separate records.

The general boundary and robustness theorems are fully analytically
audited. The new literal and box bindings are still pending Lean
formalization. No general C4 exclusion, convergence statement, positive
periodic matrix or smallest failing shape follows from this box.
