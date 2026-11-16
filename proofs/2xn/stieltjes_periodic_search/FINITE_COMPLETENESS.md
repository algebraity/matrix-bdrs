# Finite-period completeness at N=p

Agent4, 2026-11-16 UTC. Short analytic companion before use. The
existing search proof and production source are unchanged. The
reductions cited here are complete elementary analytic proofs;
their combined specialized Lean binding remains pending.

Fix an integer p>=2. Suppose any positive finite-column two-row
kernel, with positive equal-total marginals, has a nonconstant
positive scalar word x_0,...,x_(p-1) satisfying all p cyclic actual
transitions. The word need not have p distinct entries or least
period p. Write rho=r1/r2. Then the unbounded Stieltjes query with
exactly N=p positive terms can represent a nonconstant p-word.

1. **Compress the physical columns.** The complete
   [column-compression proof](../column_compression/PROOF.md)
   preserves every x_i, rho and the total mass while retaining at
   most p+1 original positive column ratios. Its equations are
   sum_j c_j E_i(k_j)=0, where
   E_i(k)=(1+k*x_(i-1))*(k*x_(i+1)-rho)/(1+k*x_i)^2.
   Augment each response column by1. If more than p+1 positive
   masses remain, a null vector of these augmented columns has
   both signs because its coefficients sum to zero. Subtract the
   smallest positive c_j/h_j multiple to remove a mass without
   changing any equation; discard zero masses and repeat. Every
   remaining column has strictly positive mass. Dividing all
   masses by their common positive total normalizes them to one
   and leaves the scalar map unchanged. One common column ratio
   would give the constant map rho/k, so the retained nonconstant
   word has at least two distinct ratios.

2. **Count the Stieltjes terms and pad them.** Combine repeated
   retained column ratios and call their number d. Thus
   2<=d<=p+1. Section3 of the complete
   [diagonal structure proof](../stieltjes_diagonal_structure/PROOF.md)
   gives exactly d-1 simple negative poles and the representation

       T(x)=a+sum_(h=1)^m b_h*x/(x+t_h),
       m=d-1 in[1,p], a,b_h,t_h>0.

   This follows from the d-1 strictly interlacing zeros of
   Q(x)=sum_j c_j/(x+1/k_j); it is an exact degree count.
   If m<p, replace one positive term b*x/(x+t) by
   p-m+1 copies with coefficient b/(p-m+1) and the SAME pole t.
   The number of terms is now exactly p. Every parameter is still
   positive, and both T and T' are unchanged. The search permits
   repeated poles. The full actual map is determined by T,T' and
   the SAME rho, so all original scalar transitions remain true.

3. **Apply only the documented gauges.** Rotate a minimum phase
   to index zero and divide all phases by that minimum m0>0.
   Replace T(u) by T(m0*u)/m0; this divides a,b_h,t_h by m0 and
   leaves rho fixed. The complete [search proof](PROOF.md) checks
   this positive scaling directly. Sort the poles, allowing
   equality. The result has x_0=1, every x_i>=1, the same
   nonconstant cyclic word up to scaling/rotation, and exactly
   the positive polynomial transitions encoded by the query.

Consequently p=6,N=6 covers ALL finite-column positive two-row
nonconstant six-words, with no column-count box, mass floor or
additional phase ordering. It is not merely a test of one selected
seven-column template. The separate smaller-term queries retain
their own restricted scope; this argument does not make N<p
complete for all p-words.

This statement concerns coverage of a mathematical constraint
family. An unchecked solver UNSAT remains unverified, and a SAT
model still needs independent positive physical-kernel, root and
valid-original-start certification. The constructive converse in
the diagonal structure proof supplies the analytic realization
route, not an automatic certificate for arbitrary solver output.
No global two-row convergence, exclusion of other periods,
asymptotic regularity or implication for nonperiodic failures is
asserted here. No query, production source or frozen artifact was
modified, and no extra search was launched.
