# Certified one-parameter rectangular four-state exclusion

The complete original Sinkhorn orbit exclusion
`BDRS.Rectangle.no_rectangular_cycle` compiled successfully at
2026-11-16 01:33:21 UTC with standard Lean axioms only.
Run `bash code/3columns/rectangular_four_state_exclusion/check_lean.sh`
for the complete source chain using Lean 4.35.0 and the generic checker.

For every real t>0 with t≠1, the source defines the four directions
(1,1,1), (t,1,1), (t,t,1), (1,t,1), their exact extrapolated inputs,
and uniform column marginal. For an arbitrary nonempty finite row type,
positive K,r and arbitrary positive transition scalars λ_k, it proves
that S_K(z_k)=λ_k q_{k+1} cannot hold at every phase. The statement
therefore excludes the projective orbit, with no raw-vector return
assumption and no restriction on matrix row count or positive entries.

The proof instantiates the full generic multiplicative orbit-data theorem
on the three input-state indices 1,2,3 with a cyclic permutation. Exact
finite-sum arithmetic gives product
t(t+2)(t²+2)/(t²+t+1)², and the checked polynomial gap is (t−1)².
Positivity makes the product strictly less than one, contradicting the
generic necessary lower bound one. It is a triangle test of three
input/gradient pairs inside a proposed four-state orbit, not a proposed
period-three orbit.

This fully certifies the **one-parameter** exclusion in PROOF.md. The
later two-parameter extension RECTANGLES.md uses further polynomial
identities and symmetry reductions; it is not covered by this formal
file and remains separately pending. This result implies neither
universal three-column convergence nor a general period-four exclusion.

No `sorry`, custom axioms, native-decide, SMT oracle, interval or
floating-point premise is used. The top axiom report contains only
propext/Classical.choice/Quot.sound.
