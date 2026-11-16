import Root18
import DistinctRows18

namespace BDRS.RationalNewtonModel18
open BDRS.RationalRoot BDRS.RationalNewtonCertificate18 BDRS.RealRotatingSix BDRS.OrbitBlocksSix
noncomputable section

/-- The compact rational certificate proves an actual positive 18×6 failure with 18 row directions. -/
theorem exists_distinct_eighteen_row_counterexample :
    Fintype.card R=18 ∧ ∃ t : Six → ℝ,
      (∀ h, |t h-1|≤radius) ∧
      CertifiedKernel qdata (kernel periods (seeds t)) (rowMass periods (weights t)) ∧
      (∀ i k : R, i≠k → ∃ j : Six,
        input qdata (kernel periods (seeds t)) i j*input qdata (kernel periods (seeds t)) k 0-
        input qdata (kernel periods (seeds t)) i 0*input qdata (kernel periods (seeds t)) k j≠0) := by
  obtain ⟨t,ht,hF⟩ := exists_model_root
  exact ⟨row_count,t,ht,model_box_root_implies_counterexample t ht hF,actual_input_rows_nonproportional ht⟩

#print axioms exists_distinct_eighteen_row_counterexample
end
end BDRS.RationalNewtonModel18
