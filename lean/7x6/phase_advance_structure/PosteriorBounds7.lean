import CompactSevenPhysical
import EntropyCoordinate

namespace BDRS.SevenAuxiliaryGain
open BDRS.Cycle BDRS.CompactSeven BDRS.Shooting BDRS.AuxiliaryLogDrift
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def phaseMass (u : Controls → ℝ) (t : Times) (j : Cols) : ℝ :=
  auxiliaryMass K r (phaseInput u t) j

def actualPosterior (u : Controls → ℝ) (t : Times) (i : Rows) (j : Cols) : ℝ :=
  r i*K i j/(rowDen K (phaseInput u t) i*colDen K r (phaseInput u t) j)

def actualRowProb (u : Controls → ℝ) (t : Times) (i : Rows) (j : Cols) : ℝ :=
  K i j*phaseInput u t j/rowDen K (phaseInput u t) i

lemma phaseMass_pos {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius) (t : Times) (j : Cols) :
    0 < phaseMass u t j := auxiliaryMass_pos K_pos r_pos (phaseInput_pos hu t) j

lemma phaseMass_sum {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius) (t : Times) :
    (∑ j, phaseMass u t j) = 1 := by
  exact (auxiliaryMass_sum K_pos (phaseInput_pos hu t)).trans r_sum

lemma actualRowProb_le_one {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius)
    (t : Times) (i : Rows) (j : Cols) : actualRowProb u t i j ≤ 1 := by
  unfold actualRowProb
  apply (div_le_iff₀ (rowDen_pos K_pos (phaseInput_pos hu t) i)).2
  simpa only [one_mul,rowDen] using
    Finset.single_le_sum (fun k (_ : k ∈ (Finset.univ : Finset Cols)) =>
      (mul_pos (K_pos i k) (phaseInput_pos hu t k)).le) (Finset.mem_univ j)

lemma mass_posterior_identity {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius)
    (t : Times) (i : Rows) (j : Cols) :
    phaseMass u t j*actualPosterior u t i j = r i*actualRowProb u t i j := by
  unfold phaseMass auxiliaryMass actualPosterior actualRowProb
  field_simp [ne_of_gt (rowDen_pos K_pos (phaseInput_pos hu t) i),
    ne_of_gt (colDen_pos K_pos r_pos (phaseInput_pos hu t) j)]
  <;> ring

lemma mass_posterior_le_row {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius)
    (t : Times) (i : Rows) (j : Cols) : phaseMass u t j*actualPosterior u t i j ≤ r i := by
  rw [mass_posterior_identity hu]
  simpa only [mul_one] using mul_le_mul_of_nonneg_left (actualRowProb_le_one hu t i j) (r_pos i).le

lemma center_posterior_formula (t : Times) (i : Rows) (j : Cols) :
    W t j i = r i*K i j/(rowDen K (centerInput t) i*colDen K r (centerInput t) j) := by
  unfold W
  rw [P_actual,colDen_center]
  field_simp [ne_of_gt (rowDen_pos K_pos (centerInput_pos t) i),
    ne_of_gt (Hmass_pos t j),ne_of_gt (centerInput_pos t j)]
  <;> ring

lemma actual_posterior_factor {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius)
    (t : Times) (i : Rows) (j : Cols) :
    actualPosterior u t i j = W t j i/
      (rowD (P t i) (cur t) (prev t) u*mix (P t) (W t j) (cur t) (prev t) u) := by
  unfold actualPosterior
  rw [rowDen_factor hu,colDen_factor hu,center_posterior_formula]
  field_simp [ne_of_gt (rowDen_pos K_pos (centerInput_pos t) i),
    ne_of_gt (colDen_pos K_pos r_pos (centerInput_pos t) j),
    ne_of_gt (rowD_control_pos hu t i),ne_of_gt (mix_control_pos hu t j)]
  <;> ring

lemma posterior_gt_half {u : Controls → ℝ} (hu : ∀ h, |u h-1| ≤ radius)
    (t : Times) (i : Rows) (j : Cols) (hcenter : 3/4 < W t j i) :
    1/2 < actualPosterior u t i j := by
  have hD := rowD_variation (fun k => (P_pos t i k).le) (P_sum t i) hu
    (by norm_num [radius]) (by norm_num [radius]) (cur t) (prev t)
  have hG := mix_variation (fun k l => (P_pos t k l).le) (P_sum t)
    (fun k => (W_pos t j k).le) (W_sum t j) hu
    (by norm_num [radius]) (by norm_num [radius]) (cur t) (prev t)
  have hDu : rowD (P t i) (cur t) (prev t) u ≤ 28/25 := by
    have hh := (abs_le.mp hD).2
    norm_num [radius] at hh
    linarith
  have hGu : mix (P t) (W t j) (cur t) (prev t) u ≤ 31/25 := by
    have hh := (abs_le.mp hG).2
    norm_num [radius] at hh
    linarith
  have hp : rowD (P t i) (cur t) (prev t) u*
      mix (P t) (W t j) (cur t) (prev t) u ≤ 868/625 := by
    have hh := mul_le_mul hDu hGu (mix_control_pos hu t j).le (by norm_num : (0:ℝ) ≤ 28/25)
    norm_num at hh
    exact hh
  rw [actual_posterior_factor hu]
  apply (lt_div_iff₀ (mul_pos (rowD_control_pos hu t i) (mix_control_pos hu t j))).2
  nlinarith

lemma center_majority_of_integer {t : Times} {i : Rows} {j : Cols}
    (h : 3*L64+4*slack64 < 4*w64 t i j) : 3/4 < W t j i := by
  have hn : (3:ℝ)*L64+4*slack64 < 4*w64 t i j := by exact_mod_cast h
  have hs : eps*(L64 : ℝ) = slack64 := (eq_div_iff (ne_of_gt L64_pos)).1 slack_ratio.symm
  have hhat : 3/4+eps < What t j i := by
    unfold What
    apply (lt_div_iff₀ L64_pos).2
    nlinarith
  have hh := (abs_le.mp (W_rounding t j i)).1
  linarith

lemma rare_center_majorities :
    3/4 < W 1 5 0 ∧ 3/4 < W 3 1 2 ∧ 3/4 < W 5 3 4 := by
  refine ⟨center_majority_of_integer (by decide +kernel),
    center_majority_of_integer (by decide +kernel),center_majority_of_integer (by decide +kernel)⟩

lemma mass_bound_of_integer {i : Rows} (e : ℕ) (h : massNum i*2^e < massDen) :
    r i*(2:ℝ)^e < 1 := by
  unfold r
  rw [div_mul_eq_mul_div]
  apply (div_lt_one massDen_real_pos).2
  exact_mod_cast h

lemma rare_mass_bounds : r 0*(2:ℝ)^50 < 1 ∧ r 2*(2:ℝ)^48 < 1 ∧ r 4*(2:ℝ)^53 < 1 := by
  exact ⟨mass_bound_of_integer 50 (by decide +kernel),mass_bound_of_integer 48 (by decide +kernel),
    mass_bound_of_integer 53 (by decide +kernel)⟩

#print axioms rare_center_majorities
#print axioms rare_mass_bounds
#print axioms posterior_gt_half
end
end BDRS.SevenAuxiliaryGain
