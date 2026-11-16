# Combined row and column marginal overlap: full BDRS convergence

The full top theorem `BDRS.ColumnOverlap.combined_overlap_bdrs_converges`
compiled successfully **2026-11-16 01:42:27 UTC**, standard Lean axioms only.
Reproduce from source with
`bash code/general/column_overlap_convergence/check_lean.sh`.
Toolchain: Lean 4.35.0, commit
eb6cafb7290e8bd5f2937522d8d804f58f02bafc, using read-only mathlib as
documented in the generic checker. One worker per module; new build
artifacts remain under `.work/lean`.

## Exact formal condition

For any finite positive K,r,c and positive original auxiliary start, with
equal arbitrary marginal totals, supply positive bounds B_li, γ_jh, Γ_jh
such that all row-pair cross inequalities and column-ratio inequalities hold:

```
K_lj K_ih ≤ B_li K_ij K_lh
γ_jh K_ih ≤ K_ij ≤ Γ_jh K_ih
```

Set θ_i=r_i/(Σ_l r_l B_li), t_h=c_h/(Σ_j c_j(Γ_jh/γ_jh)²), and
κ=(1−Σθ_i)(1−Σt_h). If κ<1/3, the theorem returns strictly positive
diagonal factors a,b, convergence of the actual original BDRS matrix
iteration to diag(a)Kdiag(b), and both prescribed limiting marginals.
No derivative, image-box, fixed-point, reachability or contraction premise
is assumed.

The supplied bounds are a certificate form of the analytic criterion.
Taking the exact row spreads and column-ratio extrema gives precisely
the quantities in the written proof. Any valid conservative bounds are
also accepted by the formal theorem.

## Complete checked chain

The inherited row-overlap modules establish actual log-Sinkhorn path
derivatives, exact posterior factorization and scalar inertial error decay.
`DoubleOverlap.lean` proves the product of the two common-mixture
oscillation factors, directly by successive coordinate interval bounds,
including overlap equal to one without division by a vanishing residual.

`InputBoxes.lean` derives all pairwise image log bounds from the actual
positive matrix and marginals. It proves the image box is closed/convex,
contained in the expanded input box, and that 2Q−Q lies in that input box.

`ColumnWeights.lean` exponentiates the input-box bounds and derives the
uniform row-probability lower bounds t_h. It proves their total is at most
one. Exact finite-sum and positive-denominator arguments connect the
explicit γ,Γ data to the probabilities; no box probability bound is assumed.

`CombinedLogPath.lean` restricts the derivative estimate to segments
inside the convex input box and applies the mean value inequality there.
The contraction is not asserted on arbitrary vectors outside that box.

`LocalizedOscillation.lean` constructs a fixed point using Banach on the
complete closed input set, then proves convergence of every inertial
orbit after its unrestricted finite prefix. The map sends all inputs into
Q, and two image states suffice to put every subsequent extrapolation
into B. The fixed-point proof uses sup-norm factor 2κ<1; the inertial
proof uses the sharper oscillation factor κ<1/3. Both norms and the
initial prefix are handled explicitly.

`CombinedConvergence.lean` proves every required box and rate hypothesis,
instantiates the exact original log recurrence, and uses the formal R1
reconstruction for the actual BDRS iteration. It explicitly gives positive
limiting diagonal factors and both marginal identities, for every positive
original auxiliary initialization.

## Scope

This fully certifies all-start global convergence under the stated combined
condition. The final Lean conclusion is Tendsto and correct positive scaling.
The scalar/projective geometric-decay primitive is proved; an explicit
geometric matrix-entry rate is not separately stated/formalized.

The condition depends on the specified marginals and does not prove
universal three-column convergence or an improved threshold over every
possible marginal choice. It can hold even when both individual overlap
sums are below 2/3; the exact three-by-three example is separately checked.

All final axiom reports contain only propext/Classical.choice/Quot.sound.
No `sorry`, custom axioms, native-decide, SMT verdict, interval or floating
point premise is used. Analytic proof:
[PROOF.md](../../../proofs/general/column_overlap_convergence/PROOF.md).
