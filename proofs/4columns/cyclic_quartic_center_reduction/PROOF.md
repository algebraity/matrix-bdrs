# The central-quartic separator for four moving columns

Agent4. Full corollary recorded **2026-11-16 06:10 UTC**. The
elementary inequality and orbit averaging are proved in
[the five-variable theorem](../../5columns/cyclic_quartic_center_reduction/PROOF.md),
whose complete analytic proof has an independent Agent2 audit.
This actual four-column specialization was supplied to Agents2/3
before query use. Agent2's full independent
[audit](../../../results/4columns/cyclic_quartic_center_reduction/AGENT2_AUDIT.md)
passed at **06:20 UTC**; its specialized Lean binding is pending.

Let R be right cyclic rotation on four coordinates, z>0 and b>0.
For a seed s≥0, s≠0, define

\[
 L_t(s)=\sum_j bz_j(R^t s)_j,\quad
 N_j(s)=\sum_{t=0}^3bz_j(R^t s)_j\prod_{h\ne t}L_h(s),
\]
\[
 B_j(s)=N_j(s)/(4\prod_tL_t(s)),\qquad P_y(s)=\sum_jy_jN_j(s).
\]

Rotating the seed reindexes the summands, so P_y is an invariant
homogeneous quartic. Suppose every coefficient except that of
s0*s1*s2*s3 is nonnegative and A=sum_j y_j z_j≥0. Write S=sum_j z_j.
At the uniform seed,

\[
 P_y(1,1,1,1)=4b^4S^3A\ge0.
\]

The pure-moving part of the central-quartic theorem gives

\[
 P_y(s)\ge4b^4S^3A\,s_0s_1s_2s_3\ge0.
\]

Thus y dot B(s)≥0 for every positive seed, even if its central
coefficient is negative. There are35 quartic monomials in10 C4
orbits; the certificate requires nine noncentral orbit coefficients
and A≥0, before further exact feature deduplication. All these
conditions are linear in y at fixed rational z.

For completeness, the actual-profile interface does not require a
covariant old kernel. Let K>0 have positive row masses r_i, R0=sum_i r_i,
and uniform column marginal c_j=1/4. Suppose all four actual equations
S_K(R^-t z)=lambda_t R^-t q hold with lambda_t>0. Put
alpha=sum_j c_j*z_j/q_j and p_j=c_j*z_j/(alpha*q_j).
Euler's finite identity forces lambda_t=alpha/R0 for every t.
The actual gradient at coordinate j−t is then R0*c_j/(alpha*q_j).
Each old row seed K_i has L_t/b=K_i dot R^-t z. Averaging its four
posterior responses and interchanging the finite sums gives

\[
 \sum_i(r_i/R0)B_j(K_i)
 =\frac{z_j}{4R0}\sum_{t=0}^3
       D_{j-t}(R^{-t}z)
 =p_j.
\]

Here D_{j-t} denotes coordinate j−t of the gradient; the positive
scale b cancels from every response. Hence y dot p<0 contradicts
the required positive mixture. When z=(R^-1q)^2/(R^-2q), these are
exactly the prescribed rotating four-cycle equations, with inverse
phase labels. No reachability or kernel symmetry premise enters.

This proves a sufficient certificate family, not existence of a
separator for every nonconstant profile. No query, new excluded point,
periodic matrix or four-column convergence theorem is asserted.
Solver/version none, variables/assertions0/0; exact finite algebra,
no interval approximation or external theorem. Full new Lean pending.
