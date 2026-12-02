import ProducedPosteriorBasic

namespace BDRS.ProducedPosterior
open BDRS.Cycle BDRS.PosteriorOverlap
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 300000

lemma projectedRowMass_upper {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (i : Index) : projectedRowMass K z i≤(7:ℝ)/3 := by
  have hg (j : Index) : 0≤mass K z j-rowProb K z i j := sub_nonneg.2 (posterior_le_mass hK hz i j)
  have hpiece (j : Index) : columnProjection K z i j=1-(mass K z j-rowProb K z i j)/mass K z j := by
    unfold columnProjection
    field_simp [ne_of_gt (mass_pos hK hz j)]
    <;> ring
  have hdef : projectedRowMass K z i=3-∑ j,(mass K z j-rowProb K z i j)/mass K z j := by
    unfold projectedRowMass
    simp_rw [hpiece]
    rw [Finset.sum_sub_distrib]
    norm_num
  have hgap : ∑ j,(mass K z j-rowProb K z i j)=2 := by
    rw [Finset.sum_sub_distrib,mass_sum hK hz,rowProb_sum hK hz]
    norm_num
  have hsum : (2:ℝ)/3≤∑ j,(mass K z j-rowProb K z i j)/mass K z j := by
    calc
      (2:ℝ)/3=(∑ j,(mass K z j-rowProb K z i j))/3 := by rw [hgap]
      _ = ∑ j,(mass K z j-rowProb K z i j)/3 := by rw [Finset.sum_div]
      _ ≤_ := Finset.sum_le_sum (fun j _ => div_le_div_of_nonneg_left (hg j)
        (mass_pos hK hz j) (mass_le_three hK hz j))
  linarith

lemma actual_output_mass_lower {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (j : Index) : (3:ℝ)/7≤mass K (ordinary K z) j := by
  have ht (i : Index) : ((3:ℝ)/7)*columnProjection K z i j≤rowProb K (ordinary K z) i j := by
    rw [actual_next_posterior hK hz]
    have hb := projectedRowMass_upper hK hz i
    apply (le_div_iff₀ (projectedRowMass_pos hK hz i)).2
    nlinarith [mul_le_mul_of_nonneg_left hb (columnProjection_pos hK hz i j).le]
  have hh : (∑ i,((3:ℝ)/7)*columnProjection K z i j)≤∑ i,rowProb K (ordinary K z) i j :=
    Finset.sum_le_sum (fun i _ => ht i)
  rw [←Finset.mul_sum,columnProjection_sum hK hz,mul_one] at hh
  exact hh

/-- Every ordinary produced state has the whole RAW column window,
for EVERY positive3x3 kernel and input, without a contrast/rank assumption. -/
theorem actual_output_mass_window {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (j : Index) :
    (3:ℝ)/7≤mass K (ordinary K z) j ∧ mass K (ordinary K z) j≤(15:ℝ)/7 := by
  have hlo := actual_output_mass_lower hK hz
  have h0 := hlo 0
  have h1 := hlo 1
  have h2 := hlo 2
  have hsum := mass_sum hK (ordinary_pos hK hz)
  refine ⟨hlo j,?_⟩
  fin_cases j <;> norm_num [Fin.sum_univ_succ] at hsum ⊢ <;> linarith

lemma actual_output_mass_ratio {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (j k : Index) :
    mass K (ordinary K z) j/mass K (ordinary K z) k≤5 := by
  apply (div_le_iff₀ (mass_pos hK (ordinary_pos hK hz) k)).2
  linarith [(actual_output_mass_window hK hz j).2,(actual_output_mass_window hK hz k).1]

#print axioms actual_output_mass_window
#print axioms actual_output_mass_ratio
end
end BDRS.ProducedPosterior
