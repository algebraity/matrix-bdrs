# Stronger output-log supporting inequalities

All finite-sum supporting inequalities and the pure orbit-data interface
compiled successfully **2026-11-16 01:59:30 UTC**, using Lean 4.35.0
and standard axioms only. Reproduce from current source with
`bash code/general/output_log_convexity/check_lean.sh`.
The generic checker documents read-only mathlib paths and uses one worker
with new artifacts only under `.work/lean`.

For arbitrary finite positive K,r,c,z,w, `output_log_support` proves

`Σ_j (z_j D(z)_j)(log S(w)_j−log S(z)_j) ≤ F(w)−F(z)`

for the actual F(z)=Σr_i log((Kz)_i), D(z)=Kᵀ(r/(Kz)) and S=c/D.
The proof derives a finite weighted log-mean inequality from the scalar
log tangent bound, checks the exact posterior weights and weighted mean,
and sums over columns with the exact row probability identities.
No global inverse, full-rank or convex-potential existence premise is used.

`output_support_dominates_input` proves that this output-log lower support
is at least the usual input-log lower support. It establishes nonnegativity
of the same-total positive-vector log-ratio sum directly from the scalar
log tangent inequality and the proved Euler identity. No outside entropy
theorem is assumed.

`output_log_orbit_support` substitutes actual positive projective Sinkhorn
relations S(z)=λq and S(w)=ηu and proves the exact lower bound

`R log(η/λ)+Σ_j z_j D(z)_j log(u_j/q_j) ≤ F(w)−F(z)`.

Finally `output_log_data_support` removes every gradient and transition
scalar from the support constants. With C_z=Σc_j z_j/q_j and
C_w=Σc_j w_j/u_j, it proves

```
log(C_w/C_z) + Σ_j [(c_j z_j/q_j)/C_z] log(u_j/q_j)
  ≤ (F(w)−F(z))/R.
```

The identity C_z=λR is derived exactly, not postulated. Thus only the
potential values remain as unknowns in a finite-data support filter;
all support constants are determined by positive orbit data and c.
Both q and u denote target image directions at the two inputs.

The generic inequality covers every positive matrix shape, rank-deficient
matrices and arbitrary positive row/column totals. It is a necessary
finite-data condition, not a matrix realization theorem or a universal
cycle/convergence result. Numerical logarithm filtering needs rigorous
logarithm enclosures or a separate exact symbolic certificate.

All top axiom reports contain only propext/Classical.choice/Quot.sound.
No `sorry`, custom axioms, native-decide, solver, interval or floating point
premise is used. The explanatory global supremum-potential construction
in the analytic proof is not formalized or used as a solver premise.
Analytic proof:
[PROOF.md](../../../proofs/general/output_log_convexity/PROOF.md).
