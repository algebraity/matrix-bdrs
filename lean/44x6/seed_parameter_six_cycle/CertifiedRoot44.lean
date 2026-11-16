import CenterIdentity44

namespace BDRS.CompactModel44
open BDRS.RationalRoot BDRS.RationalNewtonCertificate44 BDRS.CompactCenter44 BDRS.RealRotatingSix BDRS.OrbitBlocksSix
open scoped BigOperators Fin.NatCast
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 1000000
theorem exists_model_root : ∃ t : Six → ℝ, (∀ h, |t h-1|≤radius) ∧ (∀ j, F t j=0) := by
  have hJ : modelCenterPartial p cs b cm=J₀ := by funext j h; exact center_jacobian_matches j h
  have hF : model p cs b cm (target qdata) (fun _ => 1)=F₀ := by funext j; exact center_residual_matches j
  apply model_root_of_finite_bounds p cs b cm (target qdata) C D
    ((2:ℝ)^25) ((1:ℝ)/10^30) radius ((1:ℝ)/10^30)
    p_nonnegative p_sum b_nonnegative b_sum_le_two
    (by positivity) (by positivity) (by norm_num [radius]) (by norm_num [radius])
    preconditioner_bound preconditioner_inverse
  · intro i; rw [hJ]; exact center_defect_bound i
  · intro i; rw [hF]; exact center_displacement_bound i
  · norm_num [radius]
  · norm_num [radius]
theorem exists_44_row_counterexample :
    Fintype.card R=44 ∧ ∃ t : Six → ℝ, (∀ h, |t h-1|≤radius) ∧
      CertifiedKernel qdata (kernel periods (seeds t)) (rowMass periods (weights t)) := by
  obtain ⟨t,ht,hF⟩ := exists_model_root
  exact ⟨row_count,t,ht,model_box_root_implies_counterexample t ht hF⟩
#print axioms exists_model_root
#print axioms exists_44_row_counterexample
end
end BDRS.CompactModel44
