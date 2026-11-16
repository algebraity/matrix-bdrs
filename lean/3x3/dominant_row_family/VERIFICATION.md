# Certified full-rank 3 by 3 convergence with unbounded cross-ratios

`BDRS.DominantRowFamily.family_converges` and its determinant/cross-ratio
lemmas are fully machine checked; first complete success was
2026-11-16 01:27:55 UTC. Run
`bash code/3x3/dominant_row_family/check_lean.sh` for the complete current
source dependency chain. Toolchain and trust details are in the linked
[global overlap verification](../../general/marginal_overlap_convergence/VERIFICATION.md).

For every real L≥5 the matrix

```
M_L = [[1,1,1],[L,1,1],[1,L,1]]
r_L = ((L²−2)/L²,1/L²,1/L²)
```

converges under original BDRS from every positive auxiliary initialization,
for every positive column marginal of total one. The theorem constructs
positive diagonal factors of the limiting scaling, proves Tendsto of the
actual original matrix iterates, and proves both prescribed marginals.

The source explicitly verifies all 81 row-pair cross-ratio bounding
inequalities using the positive spread table
`[[1,L,L],[L,1,L²],[L,L²,1]]`, all marginal and matrix positivity,
the exact total mass, and overlap>2/3. It then applies the complete
global overlap theorem; no contraction premise is left unproved.

The exact determinant is (L−1)², which is positive for L≥5. The
cross-ratio of rows 1,2 and columns 0,1 is exactly L². Thus these
matrices have full rank three, three distinct column directions, and
unbounded cross-ratios. This is a substantive three-column convergence
class beyond two proportional column directions and a uniform bounded
cross-ratio condition.

At L=5, the matrix entries are 1 and 5, and row marginal is (23,1,1)/25.
The relevant witnessed cross-ratio is 25. The formal theorem is global
in initialization for these specified row masses; it does not prove
universal convergence for all 3 by 3 matrices or all their row marginals.

All axiom reports use only propext/Classical.choice/Quot.sound; no added
axioms, `sorry`, native-decide, solver verdict, floating-point or interval
premise occurs. The top formal theorem states convergence and correct
scaling. The separate analytic proof's geometric matrix-entry rate is not
explicitly stated as a Lean conclusion.

Analytic proof:
[PROOF.md](../../../proofs/3x3/dominant_row_family/PROOF.md).
