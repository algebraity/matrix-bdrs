import CompactSevenFiveRoot
import PositiveStateOrbit

namespace BDRS.CompactSevenFive
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.RationalRoot BDRS.Shooting
open scoped BigOperators
noncomputable section
set_option maxRecDepth 100000

def radius : ℝ := 1/100000000000000000000
def phaseVector (u : Controls → ℝ) (t : Times) (j : Cols) : ℝ :=
  center t j*factor (cur t j) u
def phaseInput (u : Controls → ℝ) (t : Times) (j : Cols) : ℝ :=
  (phaseVector u t j)^2/phaseVector u (t-1) j

@[simp] lemma phase_slot (t : Times) (j : Fin 4) : phase (slot t j) = t := by
  apply Fin.ext
  dsimp [phase, slot]
  omega
@[simp] lemma column_slot (t : Times) (j : Fin 4) : column (slot t j) = j := by
  apply Fin.ext
  dsimp [column, slot]
  omega
lemma cur_free (t : Times) (j : Fin 4) : cur t ⟨j.val, by omega⟩ = some (slot t j) := by
  simp [cur, j.isLt]
lemma next_slot (t : Times) (j : Fin 4) : next (slot t j) = some (slot (t+1) j) := by
  simp only [next, phase_slot, column_slot]

lemma phaseVector_last (u : Controls → ℝ) (t : Times) : phaseVector u t 4 = 1 := by
  simp [phaseVector, cur, factor, center_last]

lemma factor_pos {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius) (s : Option Controls) :
    0 < factor s u := by
  have hh := (denominator_bounds (by norm_num [radius]) (by norm_num [radius])
    (factor_variation hu (by norm_num [radius]) s)).1
  linarith

lemma phaseVector_pos {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius) (t : Times) (j : Cols) :
    0 < phaseVector u t j := mul_pos (center_pos t j) (factor_pos hu _)

lemma phaseInput_pos {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius) (t : Times) (j : Cols) :
    0 < phaseInput u t j := div_pos (sq_pos_of_pos (phaseVector_pos hu t j)) (phaseVector_pos hu (t-1) j)

lemma input_factor (u : Controls → ℝ) (t : Times) (j : Cols) :
    phaseInput u t j = centerInput t j*raw (cur t j) (prev t j) u := by
  unfold phaseInput phaseVector raw prev
  rw [center_input_relation, mul_pow, div_mul_div_comm]

lemma rowD_control_pos {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius) (t : Times) (i : Rows) :
    0 < rowD (P t i) (cur t) (prev t) u :=
  rowD_pos (fun j => (P_pos t i j).le) (P_sum t i) hu
    (by norm_num [radius]) (by norm_num [radius]) _ _

lemma mix_control_pos {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius) (t : Times) (j : Cols) :
    0 < mix (P t) (W t j) (cur t) (prev t) u :=
  mix_pos (fun i j => (P_pos t i j).le) (P_sum t) (fun i => (W_pos t j i).le) (W_sum t j)
    hu (by norm_num [radius]) (by norm_num [radius]) _ _

lemma rowDen_factor {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius) (t : Times) (i : Rows) :
    rowDen K (phaseInput u t) i = rowDen K (centerInput t) i*rowD (P t i) (cur t) (prev t) u := by
  change (∑ j, K i j*phaseInput u t j) =
    rowDen K (centerInput t) i*(∑ j, P t i j*raw (cur t j) (prev t j) u)
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [input_factor, P_actual]
  field_simp [ne_of_gt (rowDen_pos K_pos (centerInput_pos t) i)]
  <;> ring

lemma colDen_factor {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius) (t : Times) (j : Cols) :
    colDen K r (phaseInput u t) j =
      colDen K r (centerInput t) j*mix (P t) (W t j) (cur t) (prev t) u := by
  rw [colDen_center]
  unfold colDen mix
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [rowDen_factor hu, W, P_actual]
  field_simp [ne_of_gt (rowDen_pos K_pos (centerInput_pos t) i),
    ne_of_gt (rowD_control_pos hu t i), ne_of_gt (Hmass_pos t j), ne_of_gt (centerInput_pos t j)]
  <;> ring

lemma normalized_sinkhorn_coordinate {z : Cols → ℝ} (hz : ∀ j, 0 < z j) (j : Cols) :
    normalize 4 (sinkhorn K r c z) j = (c j/c 4)*(colDen K r z 4/colDen K r z j) := by
  unfold ProjectiveReduction.normalize sinkhorn
  field_simp [ne_of_gt (c_pos 4), ne_of_gt (colDen_pos K_pos r_pos hz 4),
    ne_of_gt (colDen_pos K_pos r_pos hz j)]

lemma normalized_output_factor {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius)
    (t : Times) (j : Fin 4) :
    normalize 4 (sinkhorn K r c (phaseInput u t)) ⟨j.val, by omega⟩ /
      center (t+1) ⟨j.val, by omega⟩ =
      A t j*(mix (P t) (W t 4) (cur t) (prev t) u /
        mix (P t) (W t ⟨j.val, by omega⟩) (cur t) (prev t) u) := by
  rw [normalized_sinkhorn_coordinate (phaseInput_pos hu t), colDen_factor hu, colDen_factor hu]
  rw [colDen_center, colDen_center]
  unfold A
  rw [prefactor_actual]
  field_simp [ne_of_gt (Hmass_pos t 4), ne_of_gt (Hmass_pos t ⟨j.val, by omega⟩),
    ne_of_gt (c_pos 4),
    ne_of_gt (centerInput_pos t 4), ne_of_gt (centerInput_pos t ⟨j.val, by omega⟩),
    ne_of_gt (center_pos (t+1) ⟨j.val, by omega⟩),
    ne_of_gt (mix_control_pos hu t ⟨j.val, by omega⟩)]
  <;> ring

/-- A zero of the exact shooting system satisfies all six ACTUAL normalized phase equations. -/
theorem shooting_root_phase_equations {u : Controls → ℝ}
    (hu : ∀ h, |u h-1| ≤ radius) (hF : ∀ o, model.F u o = 0) (t : Times) :
    normalize 4 (sinkhorn K r c (phaseInput u t)) = phaseVector u (t+1) := by
  funext j
  by_cases hj : j.val < 4
  · let jj : Fin 4 := ⟨j.val, hj⟩
    have hf := hF (slot t jj)
    have hf' : A t jj*(mix (P t) (W t 4) (cur t) (prev t) u /
        mix (P t) (W t ⟨jj.val, by omega⟩) (cur t) (prev t) u)-
        factor (some (slot (t+1) jj)) u = 0 := by
      simpa only [Data.F, model, equation, next, phase_slot, column_slot] using hf
    have hn := normalized_output_factor hu t jj
    have hh := (div_eq_iff (ne_of_gt (center_pos (t+1) ⟨jj.val, by omega⟩))).1
      (hn.trans (sub_eq_zero.mp hf'))
    change normalize 4 (sinkhorn K r c (phaseInput u t)) j = _ at hh
    change normalize 4 (sinkhorn K r c (phaseInput u t)) j = center (t+1) j*factor (cur (t+1) j) u
    rw [cur_free (t+1) jj]
    exact hh.trans (mul_comm _ _)
  · have hlast : j=4 := by apply Fin.ext; omega
    subst j
    rw [phaseVector_last]
    exact div_self (ne_of_gt (div_pos (c_pos 4) (colDen_pos K_pos r_pos (phaseInput_pos hu t) 4)))

#print axioms shooting_root_phase_equations
end
end BDRS.CompactSevenFive
