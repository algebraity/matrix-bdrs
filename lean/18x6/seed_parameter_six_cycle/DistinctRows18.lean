import Normalized18
import RowMinorBounds

namespace BDRS.RationalNewtonModel18
open BDRS.RationalRoot BDRS.RationalNewtonCertificate18 BDRS.RealRotatingSix BDRS.OrbitBlocksSix
open scoped BigOperators Fin.NatCast
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 1000000

def rowId (i : R) : Fin 18 := ⟨6*i.1.val+i.2.val,by
  rcases i with ⟨l,s⟩
  change 6*l.val+s.val<18
  have hl := l.isLt
  have hlen : periodLength (periods l)=6 := by fin_cases l <;> rfl
  have hs : s.val<6 := by rw [←hlen]; exact s.isLt
  omega⟩
def centerKernel (i : R) (j : Fin 6) : ℝ :=
  seedCenter i.1 ((((j.val:Fin (periodLength (periods i.1)))-i.2).val):Fin 6)
def minorColumn : Fin 18 → Fin 18 → Fin 6 := ![![0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1],![1,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1],![1,1,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1],![1,1,1,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1],![1,1,1,1,0,1,1,1,1,1,1,1,1,1,1,1,1,1],![1,1,1,1,1,0,1,1,1,1,1,1,1,1,1,1,1,1],![1,1,1,1,1,1,0,1,1,1,1,1,1,1,1,1,1,1],![1,1,1,1,1,1,1,0,1,1,1,1,1,1,1,1,1,1],![1,1,1,1,1,1,1,1,0,1,1,1,1,1,1,1,1,1],![1,1,1,1,1,1,1,1,1,0,1,1,1,1,1,1,1,1],![1,1,1,1,1,1,1,1,1,1,0,1,1,1,1,1,1,1],![1,1,1,1,1,1,1,1,1,1,1,0,1,1,1,1,1,1],![1,1,1,1,1,1,1,1,1,1,1,1,0,1,1,1,1,1],![1,1,1,1,1,1,1,1,1,1,1,1,1,0,1,1,1,1],![1,1,1,1,1,1,1,1,1,1,1,1,1,1,0,1,1,1],![1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,0,1,1],![1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,0,1],![1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,0]]

lemma center_minor_gap (i k : R) (hne : i≠k) :
    let j := minorColumn (rowId i) (rowId k)
    centerKernel i j*centerKernel k 0*(1+radius)^2<centerKernel i 0*centerKernel k j*(1-radius)^2 ∨
    centerKernel i 0*centerKernel k j*(1+radius)^2<centerKernel i j*centerKernel k 0*(1-radius)^2 := by
  rcases i with ⟨l,s⟩
  rcases k with ⟨m,u⟩
  fin_cases l <;> fin_cases s <;> fin_cases m <;> fin_cases u
  all_goals first
  | exact False.elim (hne rfl)
  | norm_num [minorColumn,rowId,centerKernel,periods,periodLength,seedCenter,radius,Fin.sub_def,Fin.neg_def]

lemma kernel_factor (t : Six → ℝ) (i : R) (j : Six) :
    kernel periods (seeds t) i j=centerKernel i j*factor (cs i j) t := by
  unfold kernel seeds centerKernel cs blockSeedControls factor
  cases seedControl i.1 ((((j.val:Fin (periodLength (periods i.1)))-i.2).val):Fin 6) <;> rfl

/-- Every real point of the compact model's declared cube has 18 distinct positive row directions. -/
theorem kernel_rows_nonproportional {t : Six → ℝ} (ht : ∀ h, |t h-1|≤radius) :
    ∀ i k : R, i≠k → ∃ j : Six,
      kernel periods (seeds t) i j*kernel periods (seeds t) k 0-
      kernel periods (seeds t) i 0*kernel periods (seeds t) k j≠0 := by
  intro i k hne
  let j := minorColumn (rowId i) (rowId k)
  have hr : 0≤radius := by norm_num [radius]
  have hr1 : radius≤1 := by norm_num [radius]
  have hf (a : R) (h : Six) : |factor (cs a h) t-1|≤radius := factor_variation ht hr _
  have hc (a : R) (h : Six) : 0≤centerKernel a h := le_of_lt (center_positive _ _)
  refine ⟨j,?_⟩
  simp only [kernel_factor]
  rcases center_minor_gap i k hne with hlt|hlt
  · have hh := strict_product_of_relative_gap (hc i j) (hc k 0) (hc i 0) (hc k j)
      hr hr1 (hf i j) (hf k 0) (hf i 0) (hf k j) hlt
    exact ne_of_lt (sub_neg.mpr hh)
  · have hh := strict_product_of_relative_gap (hc i 0) (hc k j) (hc i j) (hc k 0)
      hr hr1 (hf i 0) (hf k j) (hf i j) (hf k 0) hlt
    exact ne_of_gt (sub_pos.mpr hh)

theorem actual_input_rows_nonproportional {t : Six → ℝ} (ht : ∀ h, |t h-1|≤radius) :
    ∀ i k : R, i≠k → ∃ j : Six,
      input qdata (kernel periods (seeds t)) i j*input qdata (kernel periods (seeds t)) k 0-
      input qdata (kernel periods (seeds t)) i 0*input qdata (kernel periods (seeds t)) k j≠0 :=
  input_row_separation q_positive (kernel_rows_nonproportional ht)

#print axioms actual_input_rows_nonproportional
end
end BDRS.RationalNewtonModel18
