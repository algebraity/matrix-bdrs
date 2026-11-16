import MinorCertificate48
import RowMinorBounds

namespace BDRS.CompactModel48
open BDRS.RationalRoot BDRS.RationalNewtonCertificate48 BDRS.RealRotatingSix BDRS.OrbitBlocksSix
open scoped BigOperators Fin.NatCast
noncomputable section
def rowControls : R → Six → Option Six := blockSeedControls periods seedControl

lemma kernel_factor (t : Six → ℝ) (i : R) (j : Six) :
    kernel periods (seeds t) i j=centerKernel i j*factor (rowControls i j) t := by
  unfold kernel seeds centerKernel rowControls blockSeedControls factor
  cases seedControl i.1 ((((j.val:Fin (periodLength (periods i.1)))-i.2).val):Fin 6) <;> rfl

/-- Every real point of the compact model's declared cube has 48 distinct positive row directions. -/
theorem kernel_rows_nonproportional {t : Six → ℝ} (ht : ∀ h, |t h-1|≤radius) :
    ∀ i k : R, i≠k → ∃ j : Six,
      kernel periods (seeds t) i j*kernel periods (seeds t) k 0-
      kernel periods (seeds t) i 0*kernel periods (seeds t) k j≠0 := by
  intro i k hne
  let j := minorColumn (rowId i) (rowId k)
  have hr : 0≤radius := by norm_num [radius]
  have hr1 : radius≤1 := by norm_num [radius]
  have hf (a : R) (h : Six) : |factor (rowControls a h) t-1|≤radius := factor_variation ht hr _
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
end BDRS.CompactModel48
