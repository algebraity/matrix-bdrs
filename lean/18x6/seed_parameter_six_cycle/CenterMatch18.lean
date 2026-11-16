import CenterRows18
import CenterValues18

namespace BDRS.RationalNewtonModel18
open BDRS.RationalRoot BDRS.RationalNewtonCertificate18 BDRS.OrbitBlocksSix BDRS.RealRotatingSix
open scoped BigOperators Fin.NatCast
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 1000000
lemma period_length_six (l : Fin 3) : periodLength (periods l)=6 := by
  fin_cases l <;> rfl
def rowAt (l : Fin 3) (s : Fin 6) : R := ⟨l,Fin.cast (period_length_six l).symm s⟩
lemma rowAt_fst (l : Fin 3) (s : Fin 6) : (rowAt l s).1=l := rfl
lemma rowAt_val (l : Fin 3) (s : Fin 6) : (rowAt l s).2.val=s.val := rfl
lemma cs_rowAt (l : Fin 3) (s j : Fin 6) : cs (rowAt l s) j=seedControl l (j-s) := by
  fin_cases l <;> fin_cases s <;> fin_cases j <;> decide
lemma cm_rowAt (l : Fin 3) (s : Fin 6) : cm (rowAt l s)=weightControl l := rfl
lemma row_sum (f : R → ℝ) : (∑ i, f i)=∑ l : Fin 3, ∑ s : Fin 6, f (rowAt l s) := by
  rw [Fintype.sum_sigma]
  apply Finset.sum_congr rfl
  intro l _
  exact (Equiv.sum_comp (finCongr (period_length_six l).symm) (fun s => f ⟨l,s⟩)).symm
lemma center_residual_matches (j : Six) : F (fun _ => 1) j=BDRS.RationalNewtonCenter18.F₀ j := by
  simp only [F,model,factor_one,posterior_one (p_sum _),mul_one]
  simp_rw [p_matches_table]
  rw [target_matches]
  rw [row_sum]
  simp only [b,rowMass,rowAt_fst,rowAt_val,period_length_six,Fin.cast_val_eq_self]
  fin_cases j <;> norm_num [weightCenter,centerPTable,
    savedTarget,BDRS.RationalNewtonCenter18.F₀,Fin.sum_univ_succ]
lemma center_jacobian_matches (j h : Six) : Jcenter j h=BDRS.RationalNewtonCenter18.J₀ j h := by
  simp only [Jcenter,modelCenterPartial,centerPartial,denominatorPartial]
  simp_rw [p_matches_table]
  rw [row_sum]
  simp only [b,rowMass,rowAt_fst,rowAt_val,cs_rowAt,cm_rowAt,period_length_six,Fin.cast_val_eq_self]
  fin_cases j <;> fin_cases h <;> norm_num [selector,
    weightCenter,weightControl,seedControl,centerPTable,
    BDRS.RationalNewtonCenter18.J₀,Fin.sub_def,Fin.neg_def,Fin.sum_univ_succ]
#print axioms center_residual_matches
#print axioms center_jacobian_matches
end
end BDRS.RationalNewtonModel18
