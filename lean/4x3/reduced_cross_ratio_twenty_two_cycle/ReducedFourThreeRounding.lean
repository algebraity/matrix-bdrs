import ReducedFourThreeProbabilities
import PosteriorIntervalBounds

namespace BDRS.ReducedFourThree
open BDRS.Shooting
open scoped BigOperators
noncomputable section
set_option maxRecDepth 100000

def eps : ℝ := 1/4951760157141521099596496896
def Phat (t : Times) (i : Rows) (j : Cols) : ℝ := (p96 t i j : ℝ)/L96
def What (t : Times) (j : Cols) (i : Rows) : ℝ := (w96 t i j : ℝ)/L96

lemma L96_pos : (0:ℝ) < L96 := by norm_num [L96]
lemma L1152_pos : (0:ℝ) < L1152 := by norm_num [L1152]
lemma massDen_real_pos : (0:ℝ) < massDen := by exact_mod_cast massDen_pos
lemma eps_nonneg : 0 ≤ eps := by norm_num [eps]
lemma slack_ratio : (slack96 : ℝ)/L96 = eps := by norm_num [slack96, L96, eps]

lemma P1152_enclosure (t : Times) (i : Rows) (j : Cols) :
    ((p1152 t i j : ℝ)-1)/L1152 ≤ P t i j ∧
      P t i j ≤ ((p1152 t i j : ℝ)+1)/L1152 := by
  apply rounded_ratio_enclosure (by exact_mod_cast probDen_pos t i) L1152_pos
  exact_mod_cast p1152_round t i j

lemma Hmass_enclosure (t : Times) (j : Cols) :
    ((Hhat t j : ℝ)-massDen)/((massDen : ℝ)*L1152) ≤ Hmass t j ∧
      Hmass t j ≤ ((Hhat t j : ℝ)+massDen)/((massDen : ℝ)*L1152) := by
  have hs : (∑ i, (massNum i : ℝ)) = (massDen : ℝ) := by exact_mod_cast mass_sum
  have hH : (∑ i, (massNum i : ℝ)*(p1152 t i j : ℝ)) = (Hhat t j : ℝ) := by
    exact_mod_cast (Hhat_sum t j).symm
  exact mass_column_enclosure (fun i => (massNum i : ℝ)) (fun i => (p1152 t i j : ℝ)) (P t · j)
    massDen_real_pos L1152_pos (fun i => by positivity) hs hH (fun i => P1152_enclosure t i j)

lemma P_rounding (t : Times) (i : Rows) (j : Cols) : |P t i j-Phat t i j| ≤ eps := by
  have hb := P1152_enclosure t i j
  have hl : ((p96 t i j : ℝ)-slack96)/L96 ≤ ((p1152 t i j : ℝ)-1)/L1152 := by
    apply (div_le_div_iff₀ L96_pos L1152_pos).2
    have hh : (L96 : ℝ)*((p1152 t i j : ℝ)-1) ≥
        (L1152 : ℝ)*((p96 t i j : ℝ)-slack96) := by exact_mod_cast p96_lower t i j
    nlinarith
  have hu : ((p1152 t i j : ℝ)+1)/L1152 ≤ ((p96 t i j : ℝ)+slack96)/L96 := by
    apply (div_le_div_iff₀ L1152_pos L96_pos).2
    have hh : (L96 : ℝ)*((p1152 t i j : ℝ)+1) ≤
        (L1152 : ℝ)*((p96 t i j : ℝ)+slack96) := by exact_mod_cast p96_upper t i j
    nlinarith
  have hh := centered_interval_abs L96_pos (hl.trans hb.1) (hb.2.trans hu)
  simpa only [Phat, slack_ratio] using hh

lemma W_rounding (t : Times) (j : Cols) (i : Rows) : |W t j i-What t j i| ≤ eps := by
  have hh := column_weight_rounding_bound
    (n := (massNum i : ℝ)) (R := (massDen : ℝ)) (L := (L1152 : ℝ))
    (S := (Hhat t j : ℝ)) (k := (p1152 t i j : ℝ)) (p := P t i j) (H := Hmass t j)
    (q := (w96 t i j : ℝ)) (Q := (L96 : ℝ)) (slack := (slack96 : ℝ))
    (by positivity) massDen_real_pos L1152_pos (by exact_mod_cast Hhat_pos t j)
    (by exact_mod_cast p1152_pos t i j) L96_pos (P1152_enclosure t i j) (Hmass_enclosure t j)
    (by exact_mod_cast w96_lower t i j) (by exact_mod_cast w96_upper t i j)
  simpa only [W, r, What, slack_ratio] using hh

lemma Phat_bounds (t : Times) (i : Rows) (j : Cols) : 0 ≤ Phat t i j ∧ Phat t i j ≤ 1 := by
  refine ⟨div_nonneg (by positivity) L96_pos.le, ?_⟩
  apply (div_le_iff₀ L96_pos).2
  simpa only [one_mul] using (show (p96 t i j : ℝ) ≤ L96 by exact_mod_cast p96_le t i j)

lemma What_bounds (t : Times) (j : Cols) (i : Rows) : 0 ≤ What t j i ∧ What t j i ≤ 1 := by
  refine ⟨div_nonneg (by positivity) L96_pos.le, ?_⟩
  apply (div_le_iff₀ L96_pos).2
  simpa only [one_mul] using (show (w96 t i j : ℝ) ≤ L96 by exact_mod_cast w96_le t i j)

lemma A_rounding (t : Times) (j : Fin 2) : |A t j-1| ≤ 1/(decimal : ℝ) := by
  have hh := calibration_rounding_bound
    (a := Hmass t 2) (b := Hmass t ⟨j.val, by omega⟩)
    (Sa := (Hhat t 2 : ℝ)) (Sb := (Hhat t ⟨j.val, by omega⟩ : ℝ))
    (R := (massDen : ℝ)) (B := (massDen : ℝ)*L1152)
    (Tn := (prefactorNum t j : ℝ)) (Td := (prefactorDen t j : ℝ))
    (decimal := (decimal : ℝ)) massDen_real_pos (mul_pos massDen_real_pos L1152_pos)
    (by exact_mod_cast Hhat_pos t 2) (by exact_mod_cast Hhat_pos t ⟨j.val, by omega⟩)
    (by exact_mod_cast prefactorNum_pos t j) (by exact_mod_cast prefactorDen_pos t j)
    (by norm_num [decimal]) (Hmass_enclosure t 2) (Hmass_enclosure t ⟨j.val, by omega⟩)
    (by exact_mod_cast A_lower t j) (by exact_mod_cast A_upper t j)
  simpa only [A, prefactor] using hh

lemma A_le_two (t : Times) (j : Fin 2) : A t j ≤ 2 := by
  have hh := (abs_le.mp (A_rounding t j)).2
  have hd : (1:ℝ)/decimal ≤ 1 := by norm_num [decimal]
  linarith

#print axioms P_rounding
#print axioms W_rounding
#print axioms A_rounding
end
end BDRS.ReducedFourThree
