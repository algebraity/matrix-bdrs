import RationalNewton18
import OrbitModelBridge
import ModelRoot

namespace BDRS.RationalNewtonModel18
open BDRS.RationalRoot BDRS.RationalNewtonCertificate18 BDRS.RealRotatingSix BDRS.OrbitBlocksSix
open scoped BigOperators Fin.NatCast
noncomputable section
abbrev R := Rows periods
def p (i : R) : Six → ℝ := normalizeRow (blockRaw periods seedCenter (z qdata) i)
def cs : R → Six → Option Six := blockSeedControls periods seedControl
def b : R → ℝ := rowMass periods weightCenter
def cm (i : R) : Option Six := weightControl i.1
def F : (Six → ℝ) → Six → ℝ := model p cs b cm (target qdata)
def J : (Six → ℝ) → Six → Six → ℝ := modelPartial p cs b cm
def Jcenter : Six → Six → ℝ := modelCenterPartial p cs b cm

lemma p_nonnegative : ∀ i j, 0≤p i j :=
  fun i j => normalizeRow_nonneg (blockRaw_positive center_positive (z_pos q_positive) i) j
lemma p_sum : ∀ i, ∑ j, p i j=1 :=
  fun i => normalizeRow_sum (blockRaw_positive center_positive (z_pos q_positive) i)
lemma b_nonnegative : ∀ i, 0≤b i := fun i => le_of_lt (rowMass_pos weight_center_positive i)
lemma b_sum_le_two : ∑ i, b i≤2 := by
  unfold b
  rw [rowMass_sum]
  exact weight_center_sum_le_two

/-- Exact identification with the separately frozen compact rational model. -/
theorem model_eq_residual {t : Six → ℝ} (ht : ∀ h, 0<t h) (j : Six) : F t j=residual t j := by
  have hweights : ∀ l, weightCenter l*factor (weightControl l) t=weights t l := by
    intro l
    unfold weights factor
    cases weightControl l <;> rfl
  have hseeds : blockSeeds periods seedCenter seedControl t=seeds t := by
    funext l k
    unfold seeds blockSeeds factor
    cases seedControl l (k.val:Fin 6) <;> rfl
  unfold F p cs b cm
  rw [normalized_block_model_eq weightCenter weightControl (target qdata)
    center_positive (z_pos q_positive) ht j]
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
end BDRS.RationalNewtonModel18
