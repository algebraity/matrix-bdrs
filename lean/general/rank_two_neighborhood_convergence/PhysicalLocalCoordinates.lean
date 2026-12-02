import WeightedDerivativeConjugacy
import RankTwoGlobalAttraction

namespace BDRS.RankTwoNeighborhood
open BDRS.Cycle BDRS.ProjectiveReduction Set Filter
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 200000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- Universal physical local stability at a positive balanced fixed direction.
The balanced matrix, self-adjoint channel, spectral gap and contracting frame
are DERIVED; no rank, invertibility or supplied local-norm premise is retained. -/
theorem positive_fixed_column_has_contracting_pair_frame
    {K : I → J → ℝ} {r : I → ℝ} {c b : J → ℝ} (j0 : J)
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hb : ∀ j,0<b j) (hb0 : b j0=1) (hfix : ∀ j,sinkhorn K r c b j=b j) :
    let N := Module.finrank ℝ (columnMeanZero c)
    ∃ C : PairState J j0 ≃L[ℝ] EuclideanSpace ℝ (Fin N ⊕ Fin N),
      ∃ q : ℝ,0≤q ∧ q<1 ∧
        ∀ v,‖C (fderiv ℝ (logPairMap K r c j0) (anchoredLog j0 b,anchoredLog j0 b) v)‖≤q*‖C v‖ := by
  classical
  dsimp only
  let a : I → ℝ := fun i => r i/rowDen K b i
  let P : I → J → ℝ := scaledOutput K r c b
  have ha : ∀ i,0<a i := fun i => div_pos (hr i) (rowDen_pos hK hb i)
  have hrep : ∀ i j,P i j=a i*K i j*b j := by
    intro i j
    dsimp [P,scaledOutput,a]
    rw [hfix]
    ring
  have hP : ∀ i j,0<P i j := by
    intro i j
    rw [hrep]
    exact mul_pos (mul_pos (ha i) (hK i j)) (hb j)
  have hmarg := fixed_output_marginals (fun i => ne_of_gt (rowDen_pos hK hb i))
    (fun j => ne_of_gt (colDen_pos hK hr hb j)) hfix
  have hrow : ∀ i,∑ j,P i j=r i := hmarg.1
  have hcol : ∀ j,∑ i,P i j=c j := hmarg.2
  obtain ⟨C,q,hq0,hq1,hC⟩ := balanced_anchored_pair_has_contraction_frame
    j0 hP hr hc hrow hcol
  have hD := pairDerivative_at_balanced_scaling j0 hK hr hc ha hb hb0 hrep hrow hcol
  refine ⟨C,q,hq0,hq1,?_⟩
  intro v
  rw [fderiv_logPairMap_eq j0 hK hr hc,hD]
  exact hC v

#print axioms positive_fixed_column_has_contracting_pair_frame
end
end BDRS.RankTwoNeighborhood
