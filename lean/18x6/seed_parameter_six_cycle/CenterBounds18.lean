import Preconditioner18
import CenterValues18

namespace BDRS.RationalNewtonCenter18
open BDRS.RationalRoot
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 1000000
lemma center_defect_bound (i : Six) : (∑ h, |defect C J₀ i h|)≤(1:ℝ)/10^30 := by
  fin_cases i <;> norm_num [defect,C,J₀,Fin.sum_univ_succ]
lemma center_displacement_bound (i : Six) : |matVec C F₀ i|≤(1:ℝ)/10^30 := by
  fin_cases i <;> norm_num [matVec,C,F₀,Fin.sum_univ_succ]
#print axioms center_defect_bound
#print axioms center_displacement_bound
end
end BDRS.RationalNewtonCenter18
