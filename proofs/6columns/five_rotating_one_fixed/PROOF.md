# The quintic-center test with one fixed sixth column

Agent4. Full specialization recorded **2026-11-16 06:29 UTC**.
It uses the complete elementary
[five-moving-variable theorem](../../5columns/cyclic_quintic_center_reduction/PROOF.md)
and was supplied to Agents2/3 before use. Agent 2's full independent
proof/source audit and exact replay passed at **2026-11-16
06:48:46.019258–06:48:46.243335 UTC**; see the matching AGENT2_AUDIT.md.
Specialized Lean binding remains pending; no numerical query is claimed.

Let R rotate five moving variables a0,...,a4 and fix f. For an invariant
homogeneous quintic P(a,f), assume every coefficient except that of
M=a0*a1*a2*a3*a4 is nonnegative. Every term with positive f exponent
is then nonnegative, and the pure-moving theorem gives

\[
 P(a,f)\ge P(a,0)\ge P(1,1,1,1,1,0)M.
\]

Thus a nonnegative uniform-moving evaluation proves full orthant
nonnegativity. The uniform test is necessary within this coefficient
class by evaluation. There are252 degree-five monomials and52 C5
orbits. A nontrivial rotation fixes only f^5 and M. These are the
two size-one orbits; every other orbit has size5, giving
(252−2)/5+2=52. Therefore51 noncentral orbit inequalities and
one uniform inequality suffice before further feature deduplication.

For positive six-entry input z and scale b, define five row forms
L_i(s)=sum_{j<6} b*z_j*(R^is)_j, numerator
N_j=sum_i b*z_j*(R^is)_j product_{h≠i} L_h and
B_j=N_j/(5 product_i L_i). Every denominator is positive at a nonzero
nonnegative seed. Seed rotation reindexes these expressions, so
P_y=sum_j y_j N_j is invariant and homogeneous of degree5.
Writing S=sum_{j<5} z_j and A=sum_{j<5} y_j*z_j gives

\[
 P_y(1,1,1,1,1,0)=5b^5S^4A.
\]

Noncentral coefficients≥0 and A≥0 imply y dot B≥0 for every positive
seed. A negative target therefore contradicts a required positive
row mixture. A strictly positive uniform value also supplies strict
separator values on every positive seed for a weak target.

For completeness take an actual positive kernel K, positive row masses
with total R0 and a positive invariant marginal
c=(a,a,a,a,a,1−5a), 0<a<1/5. Uniform six columns have a=1/6.
Suppose all five phase equations S_K(R^-k z)=lambda_k R^-k q hold.
Let alpha=sum_j c_j*z_j/q_j and p_j=c_j*z_j/(alpha*q_j).
Euler gives lambda_k=alpha/R0. If iota_k(j)=j−k mod5 for moving j
and iota_k(5)=5, the gradient at input R^-k z and coordinate iota_k(j)
is R0*c_j/(alpha*q_j). Consequently

\[
 \sum_i(r_i/R0)B_j(K_i)
 =\frac{z_j}{5R0}\sum_{k<5}D_{\iota_k(j)}(R^{-k}z)=p_j.
\]

All weights are positive and common across coordinates; the scale b
cancels. Thus the coefficient/uniform test and negative target exclude
these actual phase equations without assuming old-kernel covariance.
With q5=z5=1 and z=(R^-1q)^2/(R^-2q), this is the five-phase branch
on six columns. No restriction on old fixed-column kernel entries is
needed beyond positivity.

Scope: prescribed five-phase profiles on six columns, arbitrary
positive row count/masses, including uniform c. Solver none,
variables/assertions0/0; exact algebra, no interval approximation
or external theorem. No literal profile certificate, new cycle,
universal period-five exclusion or convergence theorem is asserted.
