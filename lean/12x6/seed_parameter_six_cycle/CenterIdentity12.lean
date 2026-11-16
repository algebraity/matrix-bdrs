import PosteriorTable12
import CenterPacket12

namespace BDRS.CompactModel12
open BDRS.RationalRoot BDRS.RationalNewtonCertificate12 BDRS.OrbitBlocksSix BDRS.RealRotatingSix
open scoped BigOperators Fin.NatCast
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 1000000
lemma center_residual_matches (j : Six) : F (fun _ => 1) j=BDRS.CompactCenter12.F₀ j := by
  simp only [F,model,factor_one,posterior_one (p_sum _),mul_one]
  simp_rw [p_matches_table]
  rw [target_matches]
  fin_cases j <;> norm_num [b,paddedB,periods,periodLength,weightCenter,centerPTable,savedTarget,
    BDRS.CompactCenter12.F₀,Fintype.sum_prod_type,Fin.sum_univ_succ]
lemma center_jacobian_matches (j h : Six) : Jcenter j h=BDRS.CompactCenter12.J₀ j h := by
  simp only [Jcenter,modelCenterPartial,centerPartial,denominatorPartial]
  simp_rw [p_matches_table]
  fin_cases j <;> fin_cases h <;> norm_num [b,cm,cs,paddedB,paddedCs,paddedIndex_value,selector,
    periods,periodLength,weightCenter,weightControl,seedControl,centerPTable,
    BDRS.CompactCenter12.J₀,BDRS.CompactCenter12.J₀,
    Fin.sub_def,Fin.neg_def,Fintype.sum_prod_type,Fin.sum_univ_succ]
#print axioms center_residual_matches
#print axioms center_jacobian_matches
end
end BDRS.CompactModel12
