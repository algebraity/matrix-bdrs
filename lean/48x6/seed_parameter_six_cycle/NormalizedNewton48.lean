import RationalNewton48
import PaddedOrbitModel
import ModelRoot

namespace BDRS.CompactModel48
open BDRS.RationalRoot BDRS.RationalNewtonCertificate48 BDRS.RealRotatingSix BDRS.OrbitBlocksSix
open scoped BigOperators Fin.NatCast
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 1000000
abbrev I := Fin 8 × Fin 6
abbrev R := Rows periods
def p : I → Six → ℝ := paddedP periods seedCenter (z qdata)
def cs : I → Six → Option Six := paddedCs periods seedControl
def b : I → ℝ := paddedB periods weightCenter
def cm (i : I) : Option Six := weightControl i.1
def F : (Six → ℝ) → Six → ℝ := model p cs b cm (target qdata)
def Jcenter : Six → Six → ℝ := modelCenterPartial p cs b cm
lemma p_nonnegative : ∀ i j, 0≤p i j := paddedP_nonnegative center_positive (z_pos q_positive)
lemma p_sum : ∀ i, ∑ j, p i j=1 := paddedP_sum center_positive (z_pos q_positive)
lemma b_nonnegative : ∀ i, 0≤b i := paddedB_nonnegative (fun l => (weight_center_positive l).le)
lemma b_sum_le_two : ∑ i, b i≤2 := by
  unfold b
  rw [paddedB_sum]
  exact weight_center_sum_le_two
theorem model_eq_residual {t : Six → ℝ} (ht : ∀ h, 0<t h) (j : Six) : F t j=BDRS.RationalNewtonCertificate48.residual t j := by
  have hweights : ∀ l, weightCenter l*factor (weightControl l) t=weights t l := by
    intro l; unfold weights factor; cases weightControl l <;> rfl
  have hseeds : blockSeeds periods seedCenter seedControl t=seeds t := by
    funext l k; unfold seeds blockSeeds factor; cases seedControl l (k.val:Fin 6) <;> rfl
  unfold F p cs b cm
  rw [padded_model_eq weightCenter weightControl (target qdata) center_positive (z_pos q_positive) ht j]
  rw [hseeds]
  simp_rw [hweights]
  rfl
theorem model_box_root_implies_counterexample (t : Six → ℝ)
    (ht : ∀ h, |t h-1|≤radius) (hF : ∀ j, F t j=0) :
    CertifiedKernel qdata (kernel periods (seeds t)) (rowMass periods (weights t)) := by
  apply root_in_box_implies_counterexample t ht
  intro j
  rw [←model_eq_residual (box_positive ht) j]
  exact hF j
#print axioms model_eq_residual
end
end BDRS.CompactModel48
