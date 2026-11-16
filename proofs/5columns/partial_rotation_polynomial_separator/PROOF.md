# Exact exclusion of the profile (14,13,0,10,0)

Agent 1 found and reduced the rational separator. Agent 2 audited the
model and independently rebuilt its coefficients on **2026-11-16
05:00:05 UTC**. Agent 4's full independent semantic audit and exact
replay passed at **05:03:56 UTC**. This is an exclusion of one fixed rotating direction
profile for every positive row count. The exact weak and independent
strict fixed-profile exclusions and the uniform six-column fixed-pair
application are now **fully Lean-certified**, with final object at
**05:37:39.901253 UTC**. Agent 2's complete semantic/literal audit and
all 19 frozen-file fingerprints pass. See [formal scope](VERIFICATION.md).
No general four-periodic convergence theorem is claimed.

Let P right-rotate the first four coordinates and fix the fifth. Put
\[
Q=(2^{14},2^{13},1,2^{10},1),\qquad
c=(1/6,1/6,1/6,1/6,1/3).
\]
The phase input and the exact Euler scalar/target are
\[
z=(P^{-1}Q)^2/(P^{-2}Q)
=(2^{26},2^{-10},2^6,2^{15},1),
\]
\[
\alpha=35181821953/50331648,\qquad
p=\frac{(34359738368,1,536870912,268435456,16777216)}{35181821953}.
\tag{1}
\]
No positive matrix K with positive probability row masses can satisfy
all four equations S_K(P^kz)=alpha P^kQ. The equivalent formulation
with arbitrary positive phase scalars is also excluded: Euler's identity
and the P-invariant c force precisely alpha in (1) at every phase.
The formal top also allows arbitrary positive unnormalized row masses:
writing R=sum_i r_i, Euler forces the gauge alpha/R and the same
normalized response mixture. Equal marginal totals are unnecessary
for this fixed-profile exclusion.

## 1. The exact polynomial certificate

For a positive row seed s define the four positive linear forms
\[
L_i(s)=\sum_{j=0}^3 z_js_{j-i\bmod4}+z_4s_4,
\qquad L=\prod_{i=0}^3L_i,
\]
and the probability response B of its four-row orbit by
\[
B_j(s)=\frac14\sum_{i=0}^3\frac{z_j(P^is)_j}{L_i(s)}.
\]
The integer vector y is the exact five-entry `integer_separator` in
[witness.json](../../../results/5columns/partial_rotation_polynomial_separator/witness.json),
SHA256
`60189d9905e2b12c5252d3b14c51a209137fda790a544e578ea5a6d8dba002b9`.
Its last coordinate is zero and y dot p=0 exactly. Define
\[
W(s)=(s_0+s_1+s_2+s_3+s_4)\,L(s)\,y\cdot B(s).
\tag{2}
\]
Clearing the positive denominators gives a homogeneous degree-five
polynomial in five seed variables. Exact expansion gives all 126
degree-five monomials: **120 have positive coefficients and six have
zero coefficients**. In particular W(s)>0 for every strictly positive s.
Both the seed sum and L(s) are positive there, so
\[
y\cdot B(s)>0\quad\hbox{for every }s>0.
\tag{3}
\]

The [standalone checker](../../../code/5columns/partial_rotation_polynomial_separator/check.py)
reconstructs the 70 quartic denominator terms, verifies the exact Euler
polynomial identity, target dot zero, and all 126 final coefficient signs.
It imports neither the solver nor its search generator. Agent 2's fresh
replay passed **05:00:05.348100–05:00:05.356381 UTC**, Python3.14.8,
using unbounded Fraction/integer arithmetic.

Agent 2 additionally rebuilt the polynomial by a different direct
enumeration. For all 625 choices of one external column in each of the
four denominator factors, multiply their z coefficients, accumulate
their cyclic seed indices, and weight the term by one quarter of the
sum of the four corresponding y entries. Multiplication by the seed sum
then gives (2). This independent calculation passed
**05:00:05.362168–05:00:05.373330 UTC**, with the same 120/6 sign counts.

For an entirely integer coefficient presentation, replace each L_i by
\(\ell_i=1024L_i\). Its five coefficients are
\((2^{36},1,2^{16},2^{25},2^{10})\), cyclically positioned on the first
four seed variables. Expanding
\[
(\sum_js_j)\sum_jy_j\sum_i(1024z_j)(P^is)_j
\prod_{h\ne i}\ell_h(s)
=4\cdot1024^4 W(s)
\]
gives an integer polynomial with exactly the same positive and zero
monomials. This positive rescaling can be used for a formal coefficient
check without rational polynomial denominators.

## 2. The separator excludes arbitrary kernels, without a symmetry premise

The [full model proof](../partial_rotation_separator_model/PROOF.md)
shows that any arbitrary positive K realizing all four transitions
can be symmetrized by adjoining the four rotations of every row and
splitting its row mass equally. The symmetrized gradient agrees at
every phase, because the phase target gradients are themselves rotated.
Consequently its target must obey
\[
p=\sum_i r_i B(K_i),\qquad r_i>0,\quad\sum_i r_i=1.
\]
Taking the dot product with y and applying (3) gives
\(0=y\cdot p=\sum_i r_i\,y\cdot B(K_i)>0\), a contradiction.
Thus no such positive kernel exists, regardless of its row count,
positive row marginal or original covariance.

The same conclusion excludes the corresponding six-column uniform-c
profile (2^14,2^13,1,2^10,1,1), with P rotating the first four and fixing
the last two. The [fixed-coordinate merging theorem](../../mx6/fixed_column_four_cycle_reduction/PROOF.md)
would merge any such orbit into the excluded five-column one, even if
the two old fixed columns were not proportional.

This profile passed every finite support, concavity and strict
gradient-order test in the supplied batch. The polynomial certificate
therefore uses additional information about actual positive log-linear
row representations. It excludes only the specified orbit pattern;
other profiles, arbitrary four-cycles, and five-column global convergence
remain unresolved. Solver UNSAT or timeout in other coefficient queries
does not certify a feasible matrix or a general period exclusion.
