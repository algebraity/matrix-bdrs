import CenterMatch18
import CenterBounds18

namespace BDRS.RationalNewtonModel18
open BDRS.RationalRoot BDRS.RationalNewtonCertificate18 BDRS.RationalNewtonCenter18
open BDRS.RealRotatingSix BDRS.OrbitBlocksSix
open scoped BigOperators
noncomputable section

/-- Existence is obtained by exact rational center checks and the fully formal affine model bound. -/
theorem exists_model_root : ∃ t : Six → ℝ, (∀ h, |t h-1|≤radius) ∧ (∀ j, F t j=0) := by
  have hJ : modelCenterPartial p cs b cm=J₀ := by
    funext j h
    exact center_jacobian_matches j h
  have hF : model p cs b cm (target qdata) (fun _ => 1)=F₀ := by
    funext j
    exact center_residual_matches j
  apply model_root_of_finite_bounds p cs b cm (target qdata) C D
    ((2:ℝ)^25) ((1:ℝ)/10^30) radius ((1:ℝ)/10^30)
    p_nonnegative p_sum b_nonnegative b_sum_le_two
    (by positivity) (by positivity) (by norm_num [radius]) (by norm_num [radius])
    preconditioner_bound preconditioner_inverse
  · intro i
    rw [hJ]
    exact center_defect_bound i
  · intro i
    rw [hF]
    exact center_displacement_bound i
  · norm_num [radius]
  · norm_num [radius]

/-- A positive actual original-algorithm 18-row, six-column failure, with six distinct phases.
No root, numerical, interval, contraction or derivative premise remains. -/
theorem exists_eighteen_row_counterexample :
    Fintype.card R=18 ∧ ∃ t : Six → ℝ,
      (∀ h, |t h-1|≤radius) ∧
      CertifiedKernel qdata (kernel periods (seeds t)) (rowMass periods (weights t)) := by
  obtain ⟨t,ht,hF⟩ := exists_model_root
  exact ⟨row_count,t,ht,model_box_root_implies_counterexample t ht hF⟩

#print axioms exists_model_root
#print axioms exists_eighteen_row_counterexample
end
end BDRS.RationalNewtonModel18
